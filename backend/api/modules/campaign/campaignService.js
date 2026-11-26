const prisma = require('../../../config/db');
const { sendMail } = require('../../../config/mailer');
const templateRenderer = require('../campaignTemplate/templateRenderer');
const { buildPaginationMeta } = require('../../utils/pagination');

// ─── Campaign CRUD ───

const createCampaign = async (data, userOrId) => {
  const createdById = typeof userOrId === 'object' && userOrId !== null
    ? (userOrId.accountId || userOrId.id)
    : userOrId;
  const userTeamIds = typeof userOrId === 'object' && Array.isArray(userOrId.teamIds)
    ? userOrId.teamIds
    : [];

  let effectiveTeamId = data.teamId;
  if (!effectiveTeamId) {
    if (userTeamIds.length > 0) {
      effectiveTeamId = userTeamIds[0];
    } else if (data.ownerId) {
      const owner = await prisma.account.findUnique({
        where: { id: Number(data.ownerId) },
        include: { teamMemberships: true }
      });
      effectiveTeamId = owner?.teamMemberships?.[0]?.teamId || null;
    }
  }

  return prisma.campaign.create({
    data: {
      name: data.name,
      description: data.description || null,
      status: data.status,
      notes: data.notes || null,
      ownerId: Number(data.ownerId),
      teamId: effectiveTeamId ? Number(effectiveTeamId) : null,
      startDate: new Date(data.startDate),
      endDate: data.endDate ? new Date(data.endDate) : null,
      createdById
    },
    include: {
      owner: { select: { id: true, fullName: true, email: true } },
      team: { select: { id: true, name: true } }
    }
  });
};

const updateCampaign = async (id, data) => {
  const updateData = { ...data, updatedAt: new Date() };
  if (data.startDate) updateData.startDate = new Date(data.startDate);
  if (data.endDate) updateData.endDate = new Date(data.endDate);
  if (data.teamId !== undefined) {
    updateData.teamId = data.teamId ? Number(data.teamId) : null;
  }

  return prisma.campaign.update({
    where: { id: Number(id) },
    data: updateData,
    include: {
      owner: { select: { id: true, fullName: true, email: true } },
      team: { select: { id: true, name: true } }
    }
  });
};

const getCampaignById = async (id) => {
  return prisma.campaign.findUnique({
    where: { id: Number(id) },
    include: {
      owner: { select: { id: true, fullName: true, email: true } },
      team: { select: { id: true, name: true } },
      activities: {
        orderBy: { createdAt: 'desc' },
        include: {
          recipients: true,
          template: true
        }
      }
    }
  });
};

const getAvailableOwners = async () => {
  return prisma.account.findMany({
    where: { isActive: true },
    select: {
      id: true,
      fullName: true,
      email: true,
      role: { select: { id: true, name: true } }
    },
    orderBy: { fullName: 'asc' }
  });
};

const listCampaigns = async (permissionScope = {}) => {
  return prisma.campaign.findMany({
    where: { ...permissionScope },
    orderBy: { createdAt: 'desc' },
    include: {
      owner: { select: { id: true, fullName: true, email: true } },
      team: { select: { id: true, name: true } },
      _count: { select: { activities: true } }
    }
  });
};

const deleteCampaign = async (id) => {
  return prisma.campaign.delete({
    where: { id: Number(id) }
  });
};

// ─── Activity CRUD ───

const createActivity = async (campaignId, data) => {
  return prisma.campaignActivity.create({
    data: {
      ...data,
      campaignId: Number(campaignId),
      ...(data.scheduledAt && { scheduledAt: new Date(data.scheduledAt) })
    }
  });
};

const updateActivity = async (activityId, data) => {
  const updateData = { ...data, updatedAt: new Date() };
  if (data.scheduledAt) updateData.scheduledAt = new Date(data.scheduledAt);

  return prisma.campaignActivity.update({
    where: { id: Number(activityId) },
    data: updateData
  });
};

const deleteActivity = async (activityId) => {
  return prisma.campaignActivity.delete({
    where: { id: Number(activityId) }
  });
};

// ─── Activity Recipients ───

const addRecipients = async (activityId, leadIds = []) => {
  const activity = await prisma.campaignActivity.findUnique({
    where: { id: Number(activityId) }
  });
  if (!activity) throw new Error('Activity not found');

  // Find existing recipients
  const existingRecipients = await prisma.campaignRecipient.findMany({
    where: { activityId: Number(activityId) }
  });

  const existingLeadIds = existingRecipients.map(r => r.leadId);
  
  // Determine which to remove and which to add
  const toRemoveLeadIds = existingLeadIds.filter(id => !leadIds.includes(id));
  const toAddLeadIds = leadIds.filter(id => !existingLeadIds.includes(id));

  // Remove unselected recipients
  if (toRemoveLeadIds.length > 0) {
    await prisma.campaignRecipient.deleteMany({
      where: {
        activityId: Number(activityId),
        leadId: { in: toRemoveLeadIds }
      }
    });
  }

  // Add new recipients
  if (toAddLeadIds.length > 0) {
    const leads = await prisma.lead.findMany({
      where: { id: { in: toAddLeadIds } },
      include: { student: true }
    });

    const validLeads = activity.type === 'EMAIL'
      ? leads.filter(lead => lead.student?.email?.trim())
      : leads;

    if (validLeads.length > 0) {
      const recipientsData = validLeads.map(lead => ({
        activityId: Number(activityId),
        leadId: lead.id,
        email: lead.student?.email || null,
        mobile: lead.student?.mobile || null,
        fullName: lead.student?.fullName || null,
        status: 'pending'
      }));

      await prisma.campaignRecipient.createMany({
        data: recipientsData
      });
    }
  }
  
  return { success: true };
};

// ─── Send Email Activity ───

const sendEmailActivity = async (activityId) => {
  try {
    const activity = await prisma.campaignActivity.findUnique({
      where: { id: Number(activityId) },
      include: { recipients: true }
    });

    if (!activity) throw new Error('Activity not found');
    if (activity.type !== 'EMAIL') throw new Error('Only EMAIL activities can be sent');
    if (!activity.content) throw new Error('Activity has no content to send');

    const emailRecipients = activity.recipients.filter(r => r.email);
    if (emailRecipients.length === 0) throw new Error('No recipients with email addresses');

    await prisma.campaignActivity.update({
      where: { id: Number(activityId) },
      data: { status: 'sending', updatedAt: new Date() }
    });

    let sentCount = 0;
    let failedCount = 0;

    for (const recipient of emailRecipients) {
      try {
        const dataObj = {
          fullName: recipient.fullName || '',
          email: recipient.email || '',
          mobile: recipient.mobile || ''
        };
        
        const html = templateRenderer.renderContent(activity.content, dataObj);

        await sendMail({
          to: recipient.email,
          subject: activity.subject || activity.name,
          html
        });
        sentCount++;

        try {
          await prisma.campaignRecipient.update({
            where: { id: recipient.id },
            data: { status: 'sent' }
          });
        } catch (dbErr) {
          console.error(`Failed to update recipient ${recipient.id} status to sent:`, dbErr.message);
        }
      } catch (err) {
        console.error(`Failed to send email to ${recipient.email}:`, err.message);
        failedCount++;
        try {
          await prisma.campaignRecipient.update({
            where: { id: recipient.id },
            data: { status: 'failed' }
          });
        } catch (dbErr) {
          console.error(`Failed to update recipient ${recipient.id} status to failed:`, dbErr.message);
        }
      }
    }

    // Update activity status
    const newStatus = sentCount > 0 ? 'sent' : 'failed';
    await prisma.campaignActivity.update({
      where: { id: Number(activityId) },
      data: { status: newStatus, updatedAt: new Date() }
    });

    return { sentCount, failedCount, total: emailRecipients.length };
  } catch (error) {
    console.error(`sendEmailActivity error for activity ${activityId}:`, error);
    await prisma.campaignActivity.update({
      where: { id: Number(activityId) },
      data: { status: 'failed', updatedAt: new Date() }
    }).catch(() => {});
    throw error;
  }
};

/**
 * Query eligible lead candidates for campaign activity recipients with backend search, filter, and pagination
 */
const getRecipientCandidates = async ({
  activityId,
  page = 1,
  limit = 10,
  skip = 0,
  search = '',
  statusId = null,
  sortField = 'createdAt',
  sortOrder = 'desc',
  permissionScope = {}
} = {}) => {
  // Check if email is required based on activity type (default to true)
  let requireEmail = true;
  if (activityId) {
    const activity = await prisma.campaignActivity.findUnique({
      where: { id: Number(activityId) }
    });
    if (activity && activity.type !== 'EMAIL') {
      requireEmail = false;
    }
  }

  const andClauses = [];

  if (permissionScope && Object.keys(permissionScope).length > 0) {
    andClauses.push(permissionScope);
  }

  const conditions = {
    student: requireEmail
      ? {
          email: {
            not: null,
            notIn: ['']
          }
        }
      : {
          isNot: null
        }
  };

  if (statusId) {
    conditions.statusDataId = Number(statusId);
  }

  if (search?.trim()) {
    const q = search.trim();
    andClauses.push({
      OR: [
        { student: { fullName: { contains: q, mode: 'insensitive' } } },
        { student: { email: { contains: q, mode: 'insensitive' } } },
        { student: { mobile: { contains: q, mode: 'insensitive' } } },
        { description: { contains: q, mode: 'insensitive' } }
      ]
    });
  }

  andClauses.push(conditions);
  const where = andClauses.length === 1 ? andClauses[0] : { AND: andClauses };

  const dir = sortOrder === 'asc' || sortOrder === 1 ? 'asc' : 'desc';
  let orderBy = { createdAt: 'desc' };
  if (sortField === 'student.fullName') orderBy = { student: { fullName: dir } };
  else if (sortField === 'student.email') orderBy = { student: { email: dir } };
  else if (sortField === 'student.mobile') orderBy = { student: { mobile: dir } };
  else if (sortField === 'statusData.label') orderBy = { statusData: { label: dir } };
  else if (sortField === 'createdAt') orderBy = { createdAt: dir };

  const [leads, totalCount, statusList] = await Promise.all([
    prisma.lead.findMany({
      where,
      skip,
      take: limit,
      orderBy,
      include: {
        student: {
          select: {
            id: true,
            fullName: true,
            email: true,
            mobile: true
          }
        },
        statusData: {
          select: {
            id: true,
            label: true,
            name: true
          }
        }
      }
    }),
    prisma.lead.count({ where }),
    prisma.statusData.findMany({
      where: { isActive: true },
      select: { id: true, label: true, name: true },
      orderBy: { sortOrder: 'asc' }
    })
  ]);

  return {
    leads,
    statuses: statusList,
    pagination: buildPaginationMeta(page, limit, totalCount)
  };
};

module.exports = {
  createCampaign,
  updateCampaign,
  getCampaignById,
  getAvailableOwners,
  listCampaigns,
  deleteCampaign,
  createActivity,
  updateActivity,
  deleteActivity,
  addRecipients,
  sendEmailActivity,
  getRecipientCandidates
};

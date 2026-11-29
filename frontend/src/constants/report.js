// ─── Dashboard and Report Constants

export const majorInterestOptions = [
  { label: 'Direct Major Interest', value: 'right_major_interest' },
  { label: 'Related Major Interest', value: 'related_major_interest' },
  { label: 'Different Major Interest', value: 'different_major_interest' }
]

export const ACCOUNT_STATUS_CONFIG = [
  { key: 'paymentCompletedNb', alias: 'NB', label: 'Payment Completed (NB)', color: '#10b981' },
  { key: 'applicationSubmitted', alias: 'AS', label: 'Application Submitted', color: '#3b82f6' },
  { key: 'considering', alias: 'CN', label: 'Considering', color: '#f59e0b' },
  { key: 'interested', alias: 'IN', label: 'Interested', color: '#6366f1' },
  { key: 'scheduledCallback', alias: 'SC', label: 'Scheduled Callback', color: '#8b5cf6' },
  { key: 'noAnswer', alias: 'NA', label: 'No Answer', color: '#ef4444' },
  { key: 'unreachable', alias: 'UR', label: 'Unreachable', color: '#f43f5e' },
  { key: 'notInterested', alias: 'NI', label: 'Not Interested', color: '#9ca3af' },
  { key: 'wrongNumber', alias: 'WN', label: 'Wrong Number', color: '#e7f709ff' }
]
export const ADVISOR_STATUS_CONFIG = ACCOUNT_STATUS_CONFIG

export const PERFORMANCE_METRIC_COLUMNS = [
  { field: 'totalProcessed', header: 'Total Processed' },
  { field: 'interacted', header: 'Interacted' },
  { field: 'interactionRate', header: '% Interacted / Total Processed', isRate: true },
  { field: 'nb', header: 'Payment Completed (NB)' },
  { field: 'nbRate', header: 'NB Rate / Interacted', isRate: true },
  { field: 'notInteracted', header: 'Not Interacted' },
  { field: 'notInteractedRate', header: '% Not Interacted / Total Processed', isRate: true },
  { field: 'wrongNumberRate', header: '% Wrong Number', isRate: true },
  { field: 'notInterestedRate', header: '% Not Interested', isRate: true },
  { field: 'unprocessed', header: 'Unprocessed' }
]

export const ACCOUNT_RATE_COLUMNS = [
  { field: 'accountName', header: 'Account', class: 'font-semibold' },
  { field: 'processed', header: 'Total Processed' },
  { field: 'interacted', header: 'Interacted' },
  { field: 'interactionRate', header: '% Interacted', isRate: true },
  { field: 'nb', header: 'Payment Completed (NB)' },
  { field: 'nbRate', header: 'NB Rate', isRate: true },
  { field: 'notInterestedRate', header: '% Not Interested', isRate: true },
  { field: 'wrongNumberRate', header: '% Wrong Number', isRate: true }
]
export const ADVISOR_RATE_COLUMNS = ACCOUNT_RATE_COLUMNS

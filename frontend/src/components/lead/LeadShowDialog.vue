<script setup>
import { ref, shallowRef, watch } from 'vue'
import Dialog from 'primevue/dialog'
import Button from 'primevue/button'
import { useLead } from '@/composables/useLead'
import { formatDate, formatDateTime } from '@/utils/dateUtils'
import {
  getStatusLevel,
  getSourceLevel,
  formatEventNames,
  getCompensationLabel
} from '@/utils/leadLabels'
import {
  getClassLabel,
  getGpaLabel,
  getGenderLabel
} from '@/utils/studentLabels'

const props = defineProps({
  visible: { type: Boolean, default: false },
  leadId: { type: [Number, String], default: null }
})

defineEmits(['update:visible'])

const { fetchLeadById } = useLead()

const leadData = ref(null)
const loading = shallowRef(false)

watch(
  () => props.visible,
  async (isVisible) => {
    if (isVisible && props.leadId) {
      loading.value = true
      try {
        leadData.value = await fetchLeadById(props.leadId)
      } catch {
        leadData.value = null
      } finally {
        loading.value = false
      }
    }
  }
)
</script>

<template>
  <Dialog
    :visible="visible"
    @update:visible="$emit('update:visible', $event)"
    header="Lead Details"
    modal
    :style="{ width: '65vw' }"
    maximizable
    :contentStyle="{ padding: '0' }"
  >
    <div v-if="loading" class="loading-state">
      <i class="pi pi-spin pi-spinner" style="font-size: 2rem"></i>
      <p>Loading lead data...</p>
    </div>

    <div v-else-if="!leadData" class="empty-state">
      <i class="pi pi-exclamation-triangle"></i>
      <h3 class="empty-title">Lead Not Found</h3>
    </div>

    <div v-else class="show-content">
      <!-- Status Information -->
      <div class="show-section">
        <h3 class="section-title"><i class="pi pi-chart-bar"></i> Status</h3>
        <div class="field-grid field-grid--three-col">
          <div class="field-item">
            <span class="field-label">Interaction Status</span>
            <span class="field-value">{{ getStatusLevel(leadData.statusData, 'interaction') }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">General Status</span>
            <span class="field-value">{{ getStatusLevel(leadData.statusData, 'general') }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Detail Status</span>
            <span class="field-value">{{ getStatusLevel(leadData.statusData, 'detail') }}</span>
          </div>
        </div>
      </div>

      <!-- Source Information -->
      <div class="show-section">
        <h3 class="section-title"><i class="pi pi-map-marker"></i> Source</h3>
        <div class="field-grid field-grid--three-col">
          <div class="field-item">
            <span class="field-label">Source</span>
            <span class="field-value">{{ getSourceLevel(leadData.sourceData, 'source') }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Source Detail</span>
            <span class="field-value">{{ getSourceLevel(leadData.sourceData, 'sourceDetail') }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Approach Method</span>
            <span class="field-value">{{ getSourceLevel(leadData.sourceData, 'approachMethod') }}</span>
          </div>
        </div>
        <div class="field-grid" style="margin-top: 1rem;">
          <div class="field-item">
            <span class="field-label">Data Received</span>
            <span class="field-value">{{ formatDate(leadData.dataReceived) }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Priority</span>
            <span class="field-value">{{ leadData.priority || '—' }}</span>
          </div>
        </div>
      </div>

      <!-- Description -->
      <div class="show-section">
        <h3 class="section-title"><i class="pi pi-align-left"></i> Description</h3>
        <p class="description-text">{{ leadData.description || '—' }}</p>
      </div>

      
      <!-- Interaction Information -->
      <div class="show-section">
        <h3 class="section-title"><i class="pi pi-comments"></i> Interaction Information</h3>
        <div class="field-grid">
          <div class="field-item">
            <span class="field-label">Created Date</span>
            <span class="field-value">{{ formatDate(leadData.createDate) }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Interaction Date</span>
            <span class="field-value">{{ formatDate(leadData.interactionAt) }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Call Count</span>
            <span class="field-value">{{ leadData.callCount != null ? `${leadData.callCount} time(s)` : '—' }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Event Names</span>
            <span class="field-value">{{ formatEventNames(leadData.eventNames) }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Compensation Status</span>
            <span class="field-value">{{ getCompensationLabel(leadData.compensationStatus) }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Call Recording File</span>
            <span class="field-value field-value--muted">{{ leadData.recordFile || '—' }}</span>
          </div>
        </div>
        <div v-if="leadData.callLog" class="field-item" style="margin-top: 1rem">
          <span class="field-label">Call Log</span>
          <p class="description-text">{{ leadData.callLog }}</p>
        </div>
      </div>
      <div class="show-section">
        <h3 class="section-title"><i class="pi pi-briefcase"></i> Assigned Account</h3>
        <div v-if="leadData.assignedTo" class="entity-info">
          <div class="entity-avatar"><i class="pi pi-id-card"></i></div>
          <div class="entity-details">
            <h4 class="entity-name">{{ leadData.assignedTo.fullName }}</h4>
            <p class="entity-meta">{{ leadData.assignedTo.email || 'No email' }}</p>
          </div>
        </div>
        <span v-else class="field-value field-value--muted">No account assigned</span>
      </div>

      <!-- Contact & Academic Information -->
      <div class="show-section">
        <h3 class="section-title"><i class="pi pi-user"></i> Contact & Academic Information</h3>
        <div v-if="leadData.fullName || leadData.mobile || leadData.student" class="student-details-block">
          <div class="entity-info" style="margin-bottom: 0.75rem;">
            <div class="entity-avatar"><i class="pi pi-user"></i></div>
            <div class="entity-details">
              <h4 class="entity-name">{{ leadData.fullName || leadData.student?.fullName || '—' }}</h4>
              <p class="entity-meta">{{ leadData.mobile || leadData.student?.mobile || 'No phone' }} | {{ leadData.email || leadData.student?.email || 'No email' }} | {{ getGenderLabel(leadData.gender || leadData.student?.gender) }}</p>
            </div>
          </div>
          <div class="field-grid field-grid--three-col">
            <div class="field-item">
              <span class="field-label">School</span>
              <span class="field-value">{{ leadData.school?.name || leadData.student?.education?.school?.name || leadData.student?.education?.schoolName || '—' }}</span>
            </div>
            <div class="field-item">
              <span class="field-label">Old Province</span>
              <span class="field-value">{{ leadData.oldProvince?.name || leadData.student?.education?.oldProvince?.name || '—' }}</span>
            </div>
            <div class="field-item">
              <span class="field-label">Class</span>
              <span class="field-value">{{ getClassLabel(leadData.class || leadData.student?.education?.class) }}</span>
            </div>
            <div class="field-item">
              <span class="field-label">Interested Major</span>
              <span class="field-value">{{ leadData.interestedMajor?.label || leadData.student?.specializedRegister?.interestedMajor?.label || '—' }}</span>
            </div>
            <div class="field-item">
              <span class="field-label">Specific Major</span>
              <span class="field-value">{{ leadData.specificMajor?.label || leadData.student?.specializedRegister?.specificMajor?.label || '—' }}</span>
            </div>
            <div class="field-item">
              <span class="field-label">GPA</span>
              <span class="field-value">{{ getGpaLabel(leadData.gpa || leadData.student?.specializedRegister?.gpa) }}</span>
            </div>
          </div>
        </div>
        <span v-else class="field-value field-value--muted">No contact information available</span>
      </div>

      

      <!-- Metadata -->
      <div class="show-section show-section--metadata">
        <div class="field-grid">
          <div class="field-item">
            <span class="field-label">Created</span>
            <span class="field-value field-value--muted">{{ formatDateTime(leadData.createdAt) }}</span>
          </div>
          <div class="field-item">
            <span class="field-label">Updated</span>
            <span class="field-value field-value--muted">{{ formatDateTime(leadData.updatedAt) }}</span>
          </div>
        </div>
      </div>
    </div>

    <template #footer>
      <div class="dialog-footer">
        <Button label="Close" severity="secondary" icon="pi pi-times" @click="$emit('update:visible', false)" />
      </div>
    </template>
  </Dialog>
</template>

<style scoped>
.loading-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 3rem 1rem;
  gap: 0.75rem;
  color: var(--p-text-muted-color);
}

.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 3rem 1rem;
  gap: 0.5rem;
  color: var(--p-text-muted-color);
}

.empty-state i {
  font-size: 3rem;
  color: var(--p-orange-400);
}

.empty-title {
  margin: 0;
  color: var(--p-text-color);
}

.show-content {
  padding: 1.5rem;
}

.show-section {
  margin-bottom: 1.5rem;
  padding-bottom: 1.25rem;
  border-bottom: 1px solid var(--p-surface-100);
}

.show-section:last-child {
  margin-bottom: 0;
  padding-bottom: 0;
  border-bottom: none;
}

.show-section--metadata {
  border-bottom: none;
  padding-top: 0.5rem;
}

.section-title {
  font-size: 1rem;
  font-weight: 600;
  color: var(--p-text-color);
  margin: 0 0 1rem 0;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.section-title i {
  color: var(--p-primary-color);
  font-size: 0.9rem;
}

.field-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1rem;
}

.field-grid--three-col {
  grid-template-columns: 1fr 1fr 1fr;
}

.field-item {
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.field-label {
  font-size: 0.78rem;
  font-weight: 600;
  color: var(--p-text-muted-color);
  text-transform: uppercase;
  letter-spacing: 0.04em;
}

.field-value {
  font-size: 0.95rem;
  color: var(--p-text-color);
  word-break: break-word;
}

.field-value--muted {
  color: var(--p-text-muted-color);
}

.description-text {
  margin: 0;
  font-size: 0.95rem;
  color: var(--p-text-color);
  line-height: 1.6;
  white-space: pre-wrap;
}

.entity-info {
  display: flex;
  align-items: center;
  gap: 1rem;
  background: var(--p-surface-50);
  border: 1px solid var(--p-surface-200);
  border-radius: 8px;
  padding: 1rem;
}

.entity-avatar {
  width: 44px;
  height: 44px;
  border-radius: 50%;
  background: var(--p-primary-100);
  color: var(--p-primary-700);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.15rem;
  flex-shrink: 0;
}

.entity-details {
  flex: 1;
}

.entity-name {
  margin: 0 0 0.2rem 0;
  font-size: 1rem;
  color: var(--p-text-color);
}

.entity-meta {
  margin: 0;
  color: var(--p-text-muted-color);
  font-size: 0.88rem;
}

.dialog-footer {
  display: flex;
  justify-content: flex-end;
  gap: 0.5rem;
}

@media (max-width: 640px) {
  .field-grid {
    grid-template-columns: 1fr;
  }

  .field-grid--three-col {
    grid-template-columns: 1fr;
  }
}
</style>

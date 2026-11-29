<template>
  <div class="chart-container bg-white dark:bg-gray-800 border rounded shadow-sm p-4 col-span-1 md:col-span-2">
    <h3 class="text-lg font-semibold mb-4">Lead Status by Source</h3>
    <DataTable :value="bySource" v-model:expandedRows="expandedRows" dataKey="sourceKey" responsiveLayout="scroll">
      <Column expander style="width: 3rem" />
      <Column field="sourceLabel" header="Source" class="font-semibold"></Column>
      <Column field="paymentCompletedNb">
        <template #header>
          <span v-tooltip.top="'NB - Payment Completed (NB)'">NB</span>
        </template>
      </Column>
      <Column field="applicationSubmitted">
        <template #header>
          <span v-tooltip.top="'AS - Application Submitted'">AS</span>
        </template>
      </Column>
      <Column field="considering">
        <template #header>
          <span v-tooltip.top="'CN - Considering'">CN</span>
        </template>
      </Column>
      <Column field="interested">
        <template #header>
          <span v-tooltip.top="'IN - Interested'">IN</span>
        </template>
      </Column>
      <Column field="scheduledCallback">
        <template #header>
          <span v-tooltip.top="'SC - Scheduled Callback'">SC</span>
        </template>
      </Column>
      <Column field="noAnswer">
        <template #header>
          <span v-tooltip.top="'NA - No Answer'">NA</span>
        </template>
      </Column>
      <Column field="unreachable">
        <template #header>
          <span v-tooltip.top="'UR - Unreachable'">UR</span>
        </template>
      </Column>
      <Column field="notInterested">
        <template #header>
          <span v-tooltip.top="'NI - Not Interested'">NI</span>
        </template>
      </Column>
      <Column field="wrongNumber">
        <template #header>
          <span v-tooltip.top="'WN - Wrong Number'">WN</span>
        </template>
      </Column>
      <Column field="totalProcessed" header="Total Processed" class="font-bold"></Column>

      <!-- Expandable Source Details -->
      <template #expansion="slotProps">
        <div class="p-3 bg-gray-50 dark:bg-gray-900 rounded my-2 ml-10 border border-gray-100 dark:border-gray-700">
          <DataTable :value="slotProps.data.details" dataKey="sourceDetailKey">
            <Column field="sourceDetailLabel" header="Source Detail" class="font-semibold text-gray-600"></Column>
            <Column field="paymentCompletedNb">
              <template #header>
                <span v-tooltip.top="'NB - Payment Completed (NB)'">NB</span>
              </template>
            </Column>
            <Column field="applicationSubmitted">
              <template #header>
                <span v-tooltip.top="'AS - Application Submitted'">AS</span>
              </template>
            </Column>
            <Column field="considering">
              <template #header>
                <span v-tooltip.top="'CN - Considering'">CN</span>
              </template>
            </Column>
            <Column field="interested">
              <template #header>
                <span v-tooltip.top="'IN - Interested'">IN</span>
              </template>
            </Column>
            <Column field="scheduledCallback">
              <template #header>
                <span v-tooltip.top="'SC - Scheduled Callback'">SC</span>
              </template>
            </Column>
            <Column field="noAnswer">
              <template #header>
                <span v-tooltip.top="'NA - No Answer'">NA</span>
              </template>
            </Column>
            <Column field="unreachable">
              <template #header>
                <span v-tooltip.top="'UR - Unreachable'">UR</span>
              </template>
            </Column>
            <Column field="notInterested">
              <template #header>
                <span v-tooltip.top="'NI - Not Interested'">NI</span>
              </template>
            </Column>
            <Column field="wrongNumber">
              <template #header>
                <span v-tooltip.top="'WN - Wrong Number'">WN</span>
              </template>
            </Column>
            <Column field="totalProcessed" header="Total Processed" class="font-bold text-gray-700"></Column>
          </DataTable>
        </div>
      </template>

      <!-- Footer Total row -->
      <ColumnGroup type="footer">
        <Row>
          <Column footer="Total" frozen :colspan="2" class="font-bold" footerStyle="font-weight: bold" />
          <Column :footer="totals.paymentCompletedNb" />
          <Column :footer="totals.applicationSubmitted" />
          <Column :footer="totals.considering" />
          <Column :footer="totals.interested" />
          <Column :footer="totals.scheduledCallback" />
          <Column :footer="totals.noAnswer" />
          <Column :footer="totals.unreachable" />
          <Column :footer="totals.notInterested" />
          <Column :footer="totals.wrongNumber" />
          <Column :footer="totals.totalProcessed" footerStyle="font-weight: bold" />
        </Row>
      </ColumnGroup>
    </DataTable>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import DataTable from 'primevue/datatable'
import Column from 'primevue/column'
import ColumnGroup from 'primevue/columngroup'
import Row from 'primevue/row'
import { ACCOUNT_STATUS_CONFIG } from '@/constants/report'

const props = defineProps({
  bySource: {
    type: Array,
    default: () => []
  }
})

const expandedRows = ref([])

const STATUS_FIELDS = ['totalProcessed', ...ACCOUNT_STATUS_CONFIG.map(s => s.key)]

const totals = computed(() => {
  const seed = Object.fromEntries(STATUS_FIELDS.map(f => [f, 0]))
  return props.bySource.reduce((acc, sourceGroup) => {
    for (const f of STATUS_FIELDS) {
      acc[f] += sourceGroup[f] ?? 0
    }
    return acc
  }, seed)
})
</script>

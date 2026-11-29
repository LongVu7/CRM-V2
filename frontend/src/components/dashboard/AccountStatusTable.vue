<template>
  <div class="chart-container bg-white dark:bg-gray-800 border rounded shadow-sm p-4 col-span-1 md:col-span-2">
    <h3 class="text-lg font-semibold mb-4">Lead Processing Status Table</h3>
    <DataTable :value="accountList" dataKey="accountId" responsiveLayout="scroll" :paginator="true" :rows="10" scrollable scrollHeight="400px">
      <Column field="accountName" header="Account" frozen class="font-semibold"></Column>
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
      <Column field="processed" header="Total Processed" class="font-semibold">
        <template #body="{ data }">
          <span class="font-bold">{{ data.processed ?? 0 }}</span>
        </template>
      </Column>

      <!-- Footer total row -->
      <ColumnGroup type="footer">
        <Row>
          <Column footer="Total" frozen :colspan="1" class="font-bold" footerStyle="font-weight: bold" />
          <Column :footer="totals.paymentCompletedNb" />
          <Column :footer="totals.applicationSubmitted" />
          <Column :footer="totals.considering" />
          <Column :footer="totals.interested" />
          <Column :footer="totals.scheduledCallback" />
          <Column :footer="totals.noAnswer" />
          <Column :footer="totals.unreachable" />
          <Column :footer="totals.notInterested" />
          <Column :footer="totals.wrongNumber" />
          <Column :footer="totals.processed" footerStyle="font-weight: bold" />
        </Row>
      </ColumnGroup>
    </DataTable>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import DataTable from 'primevue/datatable'
import Column from 'primevue/column'
import ColumnGroup from 'primevue/columngroup'
import Row from 'primevue/row'
import { ACCOUNT_STATUS_CONFIG } from '@/constants/report'

const props = defineProps({
  statusByAccount: {
    type: Array,
    default: () => []
  },
  statusByAdvisor: {
    type: Array,
    default: () => []
  }
})

const accountList = computed(() => (props.statusByAccount?.length ? props.statusByAccount : props.statusByAdvisor) || [])

const STATUS_FIELDS = ['processed', ...ACCOUNT_STATUS_CONFIG.map(s => s.key)]

const totals = computed(() => {
  const seed = Object.fromEntries(STATUS_FIELDS.map(f => [f, 0]))
  return accountList.value.reduce((acc, row) => {
    for (const f of STATUS_FIELDS) {
      acc[f] += row[f] ?? 0
    }
    return acc
  }, seed)
})
</script>

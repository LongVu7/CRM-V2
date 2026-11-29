<template>
  <div class="chart-container bg-white dark:bg-gray-800 border rounded shadow-sm p-4 col-span-1 md:col-span-2">
    <h3 class="text-lg font-semibold mb-4">Account Processing Rates</h3>
    <DataTable :value="rateList" dataKey="accountId" responsiveLayout="scroll" :paginator="true" :rows="10">
      <Column field="accountName" header="Account" class="font-semibold"></Column>
      <Column field="processed">
        <template #header>
          <span v-tooltip.top="'Total Processed Leads'">Processed</span>
        </template>
      </Column>
      <Column field="interacted">
        <template #header>
          <span v-tooltip.top="'Interacted Leads'">Interacted</span>
        </template>
      </Column>
      <Column>
        <template #header>
          <span v-tooltip.top="'% Interacted Leads'">% Interacted</span>
        </template>
        <template #body="{ data }">
          {{ data.interactionRate }}%
        </template>
      </Column>
      <Column field="nb">
        <template #header>
          <span v-tooltip.top="'NB - Payment Completed (NB)'">NB</span>
        </template>
      </Column>
      <Column>
        <template #header>
          <span v-tooltip.top="'% NB - NB Rate'">% NB</span>
        </template>
        <template #body="{ data }">
          {{ data.nbRate }}%
        </template>
      </Column>
      <Column>
        <template #header>
          <span v-tooltip.top="'% NI - % Not Interested'">% NI</span>
        </template>
        <template #body="{ data }">
          {{ data.notInterestedRate }}%
        </template>
      </Column>
      <Column>
        <template #header>
          <span v-tooltip.top="'% WN - % Wrong Number'">% WN</span>
        </template>
        <template #body="{ data }">
          {{ data.wrongNumberRate }}%
        </template>
      </Column>
    </DataTable>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import DataTable from 'primevue/datatable'
import Column from 'primevue/column'

const props = defineProps({
  ratesByAccount: {
    type: Array,
    default: () => []
  },
  ratesByAdvisor: {
    type: Array,
    default: () => []
  }
})

const rateList = computed(() => (props.ratesByAccount?.length ? props.ratesByAccount : props.ratesByAdvisor) || [])
</script>

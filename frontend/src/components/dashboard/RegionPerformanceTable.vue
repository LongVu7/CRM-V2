<template>
  <div class="chart-container bg-white dark:bg-gray-800 border rounded shadow-sm p-4 col-span-1 md:col-span-2">
    <h3 class="text-lg font-semibold mb-4">Performance by Region</h3>
    <DataTable :value="regionPerformance" dataKey="regionGroup" responsiveLayout="scroll">
      <Column field="regionGroup" header="Region" class="font-semibold">
        <template #body="{ data }">
          {{ tEnum('provinceGroup', data.regionGroup) }}
        </template>
      </Column>
      <Column field="totalProcessed">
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
          <span v-tooltip.top="'% Interacted / Total Processed'">% Interacted</span>
        </template>
        <template #body="{ data }">
          <span>{{ data.interactionRate }}%</span>
        </template>
      </Column>
      <Column field="nb">
        <template #header>
          <span v-tooltip.top="'NB - Payment Completed (NB)'">NB</span>
        </template>
      </Column>
      <Column>
        <template #header>
          <span v-tooltip.top="'% NB - NB Rate / Interacted'">% NB</span>
        </template>
        <template #body="{ data }">
          <span>{{ data.nbRate }}%</span>
        </template>
      </Column>
      <Column field="notInteracted">
        <template #header>
          <span v-tooltip.top="'Not Interacted Leads'">Not Interacted</span>
        </template>
      </Column>
      <Column>
        <template #header>
          <span v-tooltip.top="'% Not Interacted / Total Processed'">% Not Interacted</span>
        </template>
        <template #body="{ data }">
          <span>{{ data.notInteractedRate }}%</span>
        </template>
      </Column>
      <Column>
        <template #header>
          <span v-tooltip.top="'% WN - % Wrong Number'">% WN</span>
        </template>
        <template #body="{ data }">
          <span>{{ data.wrongNumberRate }}%</span>
        </template>
      </Column>
      <Column>
        <template #header>
          <span v-tooltip.top="'% NI - % Not Interested'">% NI</span>
        </template>
        <template #body="{ data }">
          <span>{{ data.notInterestedRate }}%</span>
        </template>
      </Column>
      <Column field="unprocessed">
        <template #header>
          <span v-tooltip.top="'Unprocessed Leads'">Unprocessed</span>
        </template>
      </Column>

      <ColumnGroup type="footer">
        <Row>
          <Column footer="Total" class="font-bold" footerStyle="font-weight: bold" />
          <Column :footer="totals.totalProcessed" />
          <Column :footer="totals.interacted" />
          <Column :footer="totals.interactionRate + '%'" />
          <Column :footer="totals.nb" />
          <Column :footer="totals.nbRate + '%'" />
          <Column :footer="totals.notInteracted" />
          <Column :footer="totals.notInteractedRate + '%'" />
          <Column :footer="totals.wrongNumberRate + '%'" />
          <Column :footer="totals.notInterestedRate + '%'" />
          <Column :footer="totals.unprocessed" />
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
import { tEnum } from '@/i18n'
import { calcPerformanceTotals } from '@/utils/reportUtils'

const props = defineProps({
  regionPerformance: {
    type: Array,
    default: () => []
  }
})

const totals = computed(() => calcPerformanceTotals(props.regionPerformance))
</script>

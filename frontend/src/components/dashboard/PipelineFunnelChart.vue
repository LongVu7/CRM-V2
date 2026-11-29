<template>
  <div class="chart-container bg-white dark:bg-gray-800 border rounded shadow-sm p-4">
    <h3 class="text-lg font-semibold mb-4">Sales Pipeline Funnel</h3>

    <div class="chart-wrapper">
      <VueApexCharts
        v-if="hasData"
        type="bar"
        height="100%"
        :options="chartOptions"
        :series="series"
      />
      <div v-else class="empty-state text-sm text-gray-500 dark:text-gray-400">
        No lead data in selected range
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import VueApexCharts from 'vue3-apexcharts/core'
import 'apexcharts/bar'
import 'apexcharts/features/legend'
import { calcRate } from '@/utils/reportUtils'

const STAGES = [
  { key: 'wrongNumber', label: 'Wrong Number', color: '#dc2626' },
  { key: 'notInteracted', label: 'Not Interacted', color: '#ccda0f' },
  { key: 'pending', label: 'Pending', color: '#0c09b4' },
  { key: 'interacted', label: 'Interacted', color: '#06be8a' }
]

const props = defineProps({
  pipelineFunnel: {
    type: Object,
    default: () => ({})
  }
})

const stages = computed(() => {
  const counts = STAGES.map(cfg => props.pipelineFunnel?.[cfg.key] || 0)
  const total = counts.reduce((sum, n) => sum + n, 0)
  return STAGES.map((cfg, i) => ({
    ...cfg,
    count: counts[i],
    percentage: calcRate(counts[i], total)
  })).sort((a, b) => b.count - a.count)
})

const hasData = computed(() => stages.value.some(s => s.count > 0))
const series = computed(() => [
  {
    name: 'Leads',
    data: stages.value.map(s => ({
      x: s.label,
      y: s.count
    }))
  }
])

const formatMetric = (_val, opt) => {
  const stage = stages.value[opt.dataPointIndex]
  return stage ? `${stage.count.toLocaleString()} (${stage.percentage}%)` : ''
}

const chartOptions = computed(() => ({
  chart: {
    toolbar: { show: false },
    background: 'transparent'
  },
  plotOptions: {
    bar: {
      borderRadius: 0,
      horizontal: true,
      distributed: true,
      barHeight: '94%',
      isFunnel: true
    },
    funnel: {
      shape: 'trapezoid'
    }
  },
  colors: stages.value.map(s => s.color),
  dataLabels: {
    enabled: true,
    formatter: (_val, opt) => {
      const stage = stages.value[opt.dataPointIndex]
      return stage ? `${stage.label}: ${formatMetric(_val, opt)}` : ''
    },
    style: { colors: ['#ffffff'] },
    dropShadow: { enabled: true }
  },
  tooltip: {
    y: { formatter: formatMetric }
  },
  legend: {
    show: true,
    position: 'bottom'
  }
}))
</script>

<style scoped>
.chart-wrapper {
  position: relative;
  height: 500px;
  max-width: 800px;
  margin: 0 auto;
}

.empty-state {
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
}

@media (max-width: 768px) {
  .chart-wrapper {
    height: 260px;
  }
}
</style>

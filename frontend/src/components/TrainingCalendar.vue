<script setup>
import { computed, onMounted, reactive, ref } from 'vue'
import { getCalendar } from '../api/stats'

const emit = defineEmits(['select-date'])

const now = new Date()
const monthState = reactive({
  year: now.getFullYear(),
  month: now.getMonth() + 1
})
const days = ref([])
const loading = ref(false)

const leadingBlanks = computed(() => {
  const first = days.value[0]?.date
  if (!first) return 0
  return (new Date(`${first}T00:00:00`).getDay() + 6) % 7
})

const today = computed(() => {
  const date = new Date()
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  return `${date.getFullYear()}-${month}-${day}`
})

async function load() {
  loading.value = true
  try {
    const data = await getCalendar(monthState.year, monthState.month)
    days.value = data.days || []
  } catch {
    // 请求错误已统一提示
  } finally {
    loading.value = false
  }
}

function changeMonth(offset) {
  let year = monthState.year
  let month = monthState.month + offset
  if (month === 0) {
    year -= 1
    month = 12
  } else if (month === 13) {
    year += 1
    month = 1
  }
  monthState.year = year
  monthState.month = month
  load()
}

function selectDay(day) {
  if (!day.trained) return
  emit('select-date', day)
}

onMounted(load)

defineExpose({ reload: load })
</script>

<template>
  <div v-loading="loading" class="training-calendar">
    <div class="calendar-head">
      <div>
        <strong>{{ monthState.year }} 年 {{ monthState.month }} 月</strong>
        <span>点击有蓝点的日期查看当天训练</span>
      </div>
      <div class="month-nav">
        <el-button text circle @click="changeMonth(-1)">
          <el-icon><ArrowLeft /></el-icon>
        </el-button>
        <el-button text circle @click="changeMonth(1)">
          <el-icon><ArrowRight /></el-icon>
        </el-button>
      </div>
    </div>

    <div class="weekdays">
      <span v-for="name in ['一', '二', '三', '四', '五', '六', '日']" :key="name">{{ name }}</span>
    </div>

    <div class="calendar-grid">
      <span v-for="index in leadingBlanks" :key="`blank-${index}`" class="blank-day"></span>
      <button
        v-for="day in days"
        :key="day.date"
        type="button"
        class="calendar-day"
        :class="{ trained: day.trained, today: day.date === today }"
        :disabled="!day.trained"
        @click="selectDay(day)"
      >
        <span>{{ Number(day.date.slice(8)) }}</span>
        <i v-if="day.trained"></i>
      </button>
    </div>
  </div>
</template>

<style scoped>
.training-calendar {
  min-height: 260px;
}

.calendar-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 14px;
}

.calendar-head strong {
  display: block;
  color: #374151;
  font-size: 14px;
}

.calendar-head span {
  display: block;
  margin-top: 4px;
  color: #8b95a7;
  font-size: 11px;
}

.month-nav {
  display: flex;
  gap: 2px;
}

.weekdays,
.calendar-grid {
  display: grid;
  grid-template-columns: repeat(7, minmax(0, 1fr));
  gap: 8px;
}

.weekdays span {
  color: #8b95a7;
  font-size: 11px;
  text-align: center;
}

.calendar-grid {
  margin-top: 8px;
}

.calendar-day {
  position: relative;
  display: flex;
  min-height: 44px;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 2px;
  border: 1px solid transparent;
  border-radius: 9px;
  background: #f7f9fc;
  color: #5b6b85;
  cursor: default;
  font: inherit;
  transition: background 0.2s, transform 0.2s;
}

.calendar-day.trained {
  border-color: #cfe0ff;
  background: #eef4ff;
  cursor: pointer;
}

.calendar-day.trained:hover {
  transform: translateY(-1px);
  background: #e3edff;
}

.calendar-day.today {
  box-shadow: inset 0 0 0 1px #4f8cff;
}

.calendar-day:disabled {
  opacity: 1;
}

.calendar-day i {
  position: absolute;
  bottom: 4px;
  width: 4px;
  height: 4px;
  border-radius: 50%;
  background: #4f8cff;
}

.blank-day {
  min-height: 44px;
}
</style>

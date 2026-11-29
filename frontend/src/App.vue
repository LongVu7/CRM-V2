<template>
  <Toast position="top-right" />

  <div class="app-layout" :class="{ 'sidebar-collapsed': sidebarCollapsed, 'no-sidebar': isLoginPage }">
    <!-- Sidebar -->
    <aside class="sidebar" v-if="!isLoginPage">
      <div class="sidebar-header">
        <div class="brand" v-show="!sidebarCollapsed">
          <i class="pi pi-building"></i>
          <span class="brand-text">Admissions CRM</span>
        </div>
        <Button :icon="sidebarCollapsed ? 'pi pi-angle-right' : 'pi pi-angle-left'" text rounded size="small"
          class="toggle-btn" @click="toggleSidebar" />
      </div>

      <nav class="sidebar-nav">
        <RouterLink v-for="item in navItems" :key="item.to" :to="item.to" class="nav-item"
          :class="{ active: route.path === item.to || (item.to === '/collaborator/leads' && route.path.startsWith('/collaborator/leads')) }" v-tooltip.right="sidebarCollapsed ? item.label : undefined">
          <i :class="item.icon"></i>
          <span v-show="!sidebarCollapsed" class="nav-label">{{ item.label }}</span>
        </RouterLink>

        <!-- Admin Section (Only visible to Administrators) -->
        <template v-if="isAdmin && adminNavItems.length > 0">
          <div class="nav-section-header" v-show="!sidebarCollapsed">
            <span>Administration</span>
          </div>
          <div class="nav-section-divider" v-show="sidebarCollapsed"></div>
          <RouterLink v-for="item in adminNavItems" :key="item.to" :to="item.to" class="nav-item"
            :class="{ active: route.path.startsWith(item.to) }" v-tooltip.right="sidebarCollapsed ? item.label : undefined">
            <i :class="item.icon"></i>
            <span v-show="!sidebarCollapsed" class="nav-label">{{ item.label }}</span>
          </RouterLink>
        </template>
      </nav>

      <div class="sidebar-footer" v-show="!sidebarCollapsed">
        <div class="user-info" v-if="authStore.user">
          <div class="avatar" @click="$router.push('/profile')" style="cursor: pointer;" v-tooltip.top="'View Profile'">
            <i class="pi pi-user"></i>
          </div>
          <div class="user-details" @click="$router.push('/profile')" style="cursor: pointer;" v-tooltip.top="'View Profile'">
            <span class="user-name">{{ authStore.user.fullName || 'User' }}</span>
            <span class="user-role">{{ authStore.user.roleName || 'Staff' }}</span>
          </div>
          <Button icon="pi pi-sign-out" text rounded severity="danger" size="small" v-tooltip.top="'Logout'" @click="handleLogout" style="margin-left: auto;" />
        </div>
      </div>
      <div class="sidebar-footer-collapsed" v-show="sidebarCollapsed">
        <Button icon="pi pi-user" text rounded size="small" v-tooltip.right="'My Profile'" @click="$router.push('/profile')" />
        <Button icon="pi pi-sign-out" text rounded severity="danger" size="small" v-tooltip.right="'Logout'" @click="handleLogout" />
      </div>
    </aside>

    <!-- Main Content -->
    <main class="main-content">
      <RouterView />
    </main>
  </div>
</template>


<script setup>
import { ref, computed, onMounted } from 'vue'
import { RouterLink, RouterView, useRoute, useRouter } from 'vue-router'
import Toast from 'primevue/toast'
import Button from 'primevue/button'
import { useAuthStore } from '@/stores/auth'

const route = useRoute()
const router = useRouter()
const authStore = useAuthStore()
import { useAbility } from '@casl/vue'
import { parsePermission } from '@/services/ability'

const { can } = useAbility()
const sidebarCollapsed = ref(false)

const isAdmin = computed(() => {
  const role = (authStore.user?.roleName || '').toLowerCase()
  return role === 'admin' || role === 'administrator' || can('manage', 'all')
})

const navigationItems = [
  { label: 'Leads',  icon: 'pi pi-ticket',         to: '/leads',  permission: 'lead.read' },
  { label: 'Leads Distribution', icon: 'pi pi-share-alt', to: '/leads/distribution', permission: 'lead.distribute' },
  { label: 'Dashboard',  icon: 'pi pi-chart-bar',       to: '/dashboard',  permission: 'report.read' },
  // { label: 'Students',   icon: 'pi pi-graduation-cap', to: '/students',   permission: 'student.read' },
  { label: 'Call History', icon: 'pi pi-phone',         to: '/calls',      permission: 'call.read' },
  { label: 'Schools',    icon: 'pi pi-building',        to: '/schools',    permission: 'school.read' },
  { label: 'Campaigns',  icon: 'pi pi-send',            to: '/campaigns',  permission: 'campaign.read' },
  { label: 'Templates',  icon: 'pi pi-file-edit',       to: '/campaign-templates', permission: 'campaign_template.read' },
  { label: 'My Team',    icon: 'pi pi-users',           to: '/my-team',    permission: 'team.read' },
  { label: 'Team Management', icon: 'pi pi-sitemap',    to: '/teams',      permission: 'team.update' },
  { label: 'Error Reports', icon: 'pi pi-flag',         to: '/reports',    permission: null },
]

const adminNavigationItems = [
  { label: 'Accounts',   icon: 'pi pi-user-plus',       to: '/admin/accounts', permission: 'account.read' },
  { label: 'Roles',      icon: 'pi pi-shield',          to: '/admin/roles',    permission: 'role.read' },
]

const isCollaborator = computed(() => {
  const role = (authStore.user?.roleName || authStore.user?.role?.name || '').toLowerCase()
  return role === 'collaborator' || role === 'ctv'
})

const navItems = computed(() =>
  navigationItems
    .map(item => {
      if (item.label === 'Leads' && isCollaborator.value) {
        return { ...item, to: '/collaborator/leads' }
      }
      return item
    })
    .filter(item => {
      if (!item.permission) return true
      const perms = Array.isArray(item.permission) ? item.permission : [item.permission]
      return perms.some(p => {
        const { action, subject } = parsePermission(p)
        return can(action, subject)
      })
    })
)

const adminNavItems = computed(() =>
  adminNavigationItems.filter(item => {
    if (!item.permission) return true
    const perms = Array.isArray(item.permission) ? item.permission : [item.permission]
    return perms.some(p => {
      const { action, subject } = parsePermission(p)
      return can(action, subject)
    })
  })
)

function toggleSidebar() {
  sidebarCollapsed.value = !sidebarCollapsed.value
}

async function handleLogout() {
  await authStore.logout()
  router.push('/login')
}

const isLoginPage = computed(() => route.path === '/login')

onMounted(() => {
  authStore.checkAuth()
})
</script>


<style scoped>
.app-layout {
  display: flex;
  min-height: 100vh;
}

.no-sidebar .main-content {
  margin-left: 0 !important;
}

/* Sidebar */
.sidebar {
  width: 260px;
  background: linear-gradient(180deg, #1a1a2e 0%, #16213e 50%, #0f3460 100%);
  display: flex;
  flex-direction: column;
  transition: width 0.3s cubic-bezier(0.4, 0, 0.2, 1);
  position: fixed;
  top: 0;
  left: 0;
  bottom: 0;
  z-index: 100;
  box-shadow: 2px 0 12px rgba(0, 0, 0, 0.15);
}

.sidebar-collapsed .sidebar {
  width: 64px;
}

.sidebar-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 1.25rem 1rem;
  border-bottom: 1px solid rgba(255, 255, 255, 0.08);
}

.brand {
  display: flex;
  align-items: center;
  gap: 0.65rem;
}

.brand i {
  font-size: 1.4rem;
  color: #7ec8e3;
}

.brand-text {
  font-size: 1rem;
  font-weight: 700;
  color: #e8e8e8;
  white-space: nowrap;
  letter-spacing: 0.02em;
}

.toggle-btn {
  color: rgba(255, 255, 255, 0.6) !important;
}

.toggle-btn:hover {
  color: #fff !important;
  background: rgba(255, 255, 255, 0.1) !important;
}

/* Navigation */
.sidebar-nav {
  flex: 1;
  padding: 1rem 0.6rem;
  display: flex;
  flex-direction: column;
  gap: 0.25rem;
}

.nav-item {
  display: flex;
  align-items: center;
  gap: 0.75rem;
  padding: 0.75rem 1rem;
  border-radius: 10px;
  color: rgba(255, 255, 255, 0.65);
  text-decoration: none;
  font-size: 0.9rem;
  font-weight: 500;
  transition: all 0.2s ease;
  white-space: nowrap;
}

.nav-item i {
  font-size: 1.1rem;
  width: 20px;
  text-align: center;
}

.nav-item:hover {
  background: rgba(255, 255, 255, 0.08);
  color: #fff;
}

.nav-item.active {
  background: rgba(126, 200, 227, 0.15);
  color: #7ec8e3;
  font-weight: 600;
}

.nav-item.active i {
  color: #7ec8e3;
}

.nav-section-header {
  font-size: 0.72rem;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  color: rgba(255, 255, 255, 0.4);
  padding: 1rem 1rem 0.35rem;
}

.nav-section-divider {
  height: 1px;
  background: rgba(255, 255, 255, 0.1);
  margin: 0.5rem 0.75rem;
}

/* Sidebar Footer */
.sidebar-footer {
  padding: 1rem;
  border-top: 1px solid rgba(255, 255, 255, 0.08);
}

.sidebar-footer-collapsed {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.5rem;
  padding: 0.75rem 0;
  border-top: 1px solid rgba(255, 255, 255, 0.08);
}

.user-info {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.avatar {
  width: 36px;
  height: 36px;
  border-radius: 50%;
  background: rgba(126, 200, 227, 0.2);
  display: flex;
  align-items: center;
  justify-content: center;
  color: #7ec8e3;
  font-size: 0.95rem;
}

.user-details {
  display: flex;
  flex-direction: column;
}

.user-name {
  font-size: 0.85rem;
  font-weight: 600;
  color: #e8e8e8;
}

.user-role {
  font-size: 0.72rem;
  color: rgba(255, 255, 255, 0.45);
  text-transform: uppercase;
  letter-spacing: 0.05em;
}

/* Main Content */
.main-content {
  flex: 1;
  margin-left: 260px;
  background: var(--p-surface-50, #f8f9fa);
  min-height: 100vh;
  transition: margin-left 0.3s cubic-bezier(0.4, 0, 0.2, 1);
}

:root.p-dark .main-content {
  background: var(--p-surface-900, #121212);
}

.sidebar-collapsed .main-content {
  margin-left: 64px;
}

/* Responsive */
@media (max-width: 768px) {
  .sidebar {
    width: 64px;
  }

  .main-content {
    margin-left: 64px;
  }

  .brand,
  .nav-label,
  .sidebar-footer {
    display: none !important;
  }
}
</style>

<template>
  <div class="flex h-screen bg-gray-100">
    <!-- Sidebar -->
    <div 
      :class="[
        'bg-white shadow-lg transition-all duration-300 z-50',
        isOpen ? 'w-64' : 'w-0'
      ]"
      class="fixed md:relative h-full overflow-hidden"
    >
      <!-- Logo/Brand con botón toggle -->
      <div class="p-4 border-b">
        <div class="flex items-center justify-between">
          <div class="flex items-center">
            <div class="w-8 h-8 bg-bingo-blue rounded-lg flex items-center justify-center">
              <span class="text-white font-bold text-sm">🎯</span>
            </div>
            <span v-if="isOpen" class="ml-3 font-bold text-bingo-blue">Bingo Mágico</span>
          </div>
          
          <!-- Botón toggle (hamburger menu) -->
          <button
            @click="toggleSidebar"
            class="text-gray-600 hover:text-gray-900 transition-colors"
            :title="isOpen ? 'Ocultar sidebar' : 'Mostrar sidebar'"
          >
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
            </svg>
          </button>
        </div>
      </div>

      <!-- Navigation -->
      <nav class="mt-4">
        <div class="px-4 mb-4">
          <span v-if="isOpen" class="text-xs font-semibold text-gray-500 uppercase tracking-wider">
            Navegación
          </span>
        </div>

        <!-- Navigation Items -->
        <div class="space-y-1">
          <button
            v-for="item in navigationItems"
            :key="item.id"
            @click="setActiveSection(item.id)"
            :class="[
              'w-full flex items-center px-4 py-3 text-sm font-medium transition-colors duration-200 relative',
              isOpen ? 'justify-start' : 'justify-center',
              activeSection === item.id
                ? 'bg-bingo-blue text-white'
                : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
            ]"
            :title="isOpen ? '' : item.name"
          >
            <span class="text-lg">{{ item.icon }}</span>
            <span v-if="isOpen" class="ml-3">{{ item.name }}</span>
            
            <!-- Indicador de elemento activo cuando sidebar está cerrado -->
            <div
              v-if="!isOpen && activeSection === item.id"
              class="absolute right-0 top-1/2 transform -translate-y-1/2 w-1 h-8 bg-bingo-blue rounded-l-full"
            ></div>
          </button>
        </div>
      </nav>

      <!-- Cartones Info -->
      <div v-if="isOpen" class="mt-8 px-4">
        <div class="bg-blue-50 rounded-lg p-3">
          <h4 class="text-xs font-semibold text-blue-800 mb-2">Cartones</h4>
          <div class="space-y-1 text-xs text-blue-700">
            <div class="flex justify-between">
              <span>Total:</span>
              <span class="font-semibold">{{ bingoStore.cartones.length }}</span>
            </div>
            <div class="flex justify-between">
              <span>Total:</span>
              <span class="font-semibold text-green-600">{{ bingoStore.cartones.length }}</span>
            </div>
            <div class="flex justify-between">
              <span>Actual:</span>
              <span class="font-semibold">{{ bingoStore.currentCarton?.name }}</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Game Status -->
      <div v-if="isOpen" class="mt-4 px-4">
        <div class="bg-green-50 rounded-lg p-3">
          <h4 class="text-xs font-semibold text-green-800 mb-2">Estado</h4>
          <div class="space-y-1 text-xs text-green-700">
            <div class="flex justify-between">
              <span>Juego:</span>
              <span :class="bingoStore.isGameActive ? 'text-green-600' : 'text-gray-500'">
                {{ bingoStore.isGameActive ? 'Activo' : 'Pausado' }}
              </span>
            </div>
            <div class="flex justify-between">
              <span>Marcados:</span>
              <span class="font-semibold">{{ bingoStore.markedNumbers.size }}</span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Mobile overlay -->
    <div 
      v-if="isOpen" 
      @click="closeSidebar"
      class="fixed inset-0 bg-black bg-opacity-50 z-40 md:hidden"
    ></div>

    <!-- Botón flotante para mostrar sidebar cuando está oculto -->
    <button
      v-if="!isOpen"
      @click="toggleSidebar"
      class="fixed top-4 left-4 z-50 bg-bingo-blue text-white p-3 rounded-lg shadow-lg hover:bg-blue-700 transition-colors md:hidden"
      title="Mostrar menú"
    >
      <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
      </svg>
    </button>

    <!-- Main Content -->
    <div class="flex-1 flex flex-col overflow-hidden">
      <!-- Mobile header -->
      <div class="md:hidden bg-white shadow-sm border-b p-4">
        <div class="flex items-center justify-between">
          <button
            @click="toggleSidebar"
            class="text-gray-600 hover:text-gray-900"
          >
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
            </svg>
          </button>
          <h1 class="text-lg font-bold text-bingo-blue">Bingo Mágico</h1>
          <div class="w-6"></div> <!-- Spacer for centering -->
        </div>
      </div>

      <!-- Desktop header with toggle -->
      <div class="hidden md:block bg-white shadow-sm border-b p-4">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-4">
            <button
              @click="toggleSidebar"
              class="text-gray-600 hover:text-gray-900 transition-colors"
              :title="isOpen ? 'Ocultar sidebar' : 'Mostrar sidebar'"
            >
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
              </svg>
            </button>
            <h1 class="text-xl font-bold text-bingo-blue">Bingo Mágico</h1>
          </div>
          <div class="text-sm text-gray-600">
            {{ getSectionName(activeSection) }}
          </div>
        </div>
      </div>

      <!-- Content Area -->
      <div class="flex-1 overflow-auto p-4">
        <slot :active-section="activeSection"></slot>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import { useBingoStore } from '../stores/bingoStore'

const bingoStore = useBingoStore()
const isOpen = ref(true)
const activeSection = ref('cartones')

// Navigation items
const navigationItems = [
  {
    id: 'cartones',
    name: 'Gestión de Cartones',
    icon: '📋',
    description: 'Administrar múltiples cartones'
  },
  {
    id: 'juego',
    name: 'Jugar Bingo',
    icon: '🎮',
    description: 'Ver cartones y marcar números'
  },
  {
    id: 'controles',
    name: 'Controles del Juego',
    icon: '⚙️',
    description: 'Configurar modo de juego'
  }
]

// Toggle sidebar
function toggleSidebar() {
  isOpen.value = !isOpen.value
}

// Close sidebar (for mobile)
function closeSidebar() {
  isOpen.value = false
}

// Set active section
function setActiveSection(sectionId) {
  activeSection.value = sectionId
  // Close sidebar on mobile after selection
  if (window.innerWidth < 768) {
    closeSidebar()
  }
}

// Responsive behavior
function handleResize() {
  if (window.innerWidth >= 768) {
    isOpen.value = true
  }
}

// Listen for window resize
if (typeof window !== 'undefined') {
  window.addEventListener('resize', handleResize)
}

// Obtener nombre de la sección
function getSectionName(sectionId) {
  const section = navigationItems.find(item => item.id === sectionId)
  return section ? section.name : 'Sección'
}
</script> 
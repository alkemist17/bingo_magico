<template>
  <Sidebar v-slot="{ activeSection }">
    <!-- Cartones Section -->
    <CartonesSection v-if="activeSection === 'cartones'" />
    
    <!-- Juego Section -->
    <JuegoSection v-else-if="activeSection === 'juego'" />
    
    <!-- Controles Section -->
    <ControlesSection v-else-if="activeSection === 'controles'" />
  </Sidebar>
  
  <!-- Victory Modal - Global -->
  <VictoryModal />
</template>

<script setup>
import { useBingoStore } from './stores/bingoStore'
import Sidebar from './components/Sidebar.vue'
import CartonesSection from './components/sections/CartonesSection.vue'
import JuegoSection from './components/sections/JuegoSection.vue'
import ControlesSection from './components/sections/ControlesSection.vue'
import VictoryModal from './components/VictoryModal.vue'

const bingoStore = useBingoStore()
</script> 
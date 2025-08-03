<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="bg-white rounded-lg shadow-sm p-6">
      <h1 class="text-2xl font-bold text-bingo-blue mb-2">
        📋 Gestión de Cartones
      </h1>
      <p class="text-gray-600">
        Administra múltiples cartones de bingo. Puedes crear, duplicar, activar y eliminar cartones según tus necesidades.
      </p>
    </div>

    <!-- Carton Manager -->
    <CartonManager />

    <!-- Debug Panel (only in development) -->
    <DebugPanel />
  </div>
</template>

<script setup>
import CartonManager from '../CartonManager.vue'
import DebugPanel from '../DebugPanel.vue'
</script> 
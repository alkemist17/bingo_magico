<template>
  <div class="bg-white rounded-lg shadow-lg p-6 mb-6">
    <h2 class="text-2xl font-bold text-bingo-blue mb-6">
      📋 Gestión de Cartones
    </h2>

    <!-- Selector de cartón actual -->
    <div class="mb-6">
      <h3 class="font-semibold mb-3">Cartón Actual:</h3>
      <div class="flex flex-wrap gap-2">
        <button
          v-for="(cartonObj, index) in bingoStore.cartones"
          :key="cartonObj.id"
          @click="bingoStore.setCurrentCarton(index)"
                      :class="[
              'px-4 py-2 rounded-lg border-2 font-medium transition-all',
              bingoStore.currentCartonIndex === index
                ? 'border-bingo-blue bg-blue-50 text-bingo-blue'
                : 'border-gray-200 hover:border-gray-300'
            ]"
        >
          <div class="flex items-center gap-2">
            <span>{{ cartonObj.name }}</span>

          </div>
        </button>
      </div>
    </div>

    <!-- Controles de gestión -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-6">
      <!-- Agregar cartón -->
      <button
        @click="addCartonWithName"
        class="btn-primary"
      >
        ➕ Agregar Cartón
      </button>

      <!-- Eliminar cartón actual -->
      <button
        @click="removeCurrentCarton"
        :disabled="bingoStore.cartones.length <= 1"
        :class="[
          'btn-danger',
          bingoStore.cartones.length <= 1 ? 'opacity-50 cursor-not-allowed' : ''
        ]"
        :title="bingoStore.cartones.length <= 1 ? 'No se puede eliminar: solo hay 1 cartón' : 'Eliminar cartón actual'"
      >
        🗑️ Eliminar Actual
        <span v-if="bingoStore.cartones.length <= 1" class="text-xs ml-1">(deshabilitado)</span>
      </button>
    </div>

    <!-- OCR Carton Creator -->
    <OcrCartonCreator />

    <!-- Configuración Manual de Cartón -->
    <CartonSetup />

    <!-- Modal para agregar cartón con nombre -->
    <div v-if="showAddModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
      <div class="bg-white rounded-lg p-6 w-96">
        <h3 class="text-lg font-semibold mb-4">Agregar Nuevo Cartón</h3>
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Nombre del Cartón:
            </label>
            <input
              v-model="newCartonName"
              @keyup.enter="confirmAddCarton"
              @keyup.esc="cancelAddCarton"
              type="text"
              placeholder="Ej: Mi Cartón, Cartón de María, etc."
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-bingo-blue focus:border-transparent modal-carton-name-input"
            />
          </div>
          <div class="flex gap-2">
            <button
              @click="confirmAddCarton"
              class="flex-1 px-4 py-2 bg-bingo-blue text-white rounded-lg hover:bg-blue-700"
            >
              ✅ Agregar
            </button>
            <button
              @click="cancelAddCarton"
              class="flex-1 px-4 py-2 bg-gray-300 text-gray-700 rounded-lg hover:bg-gray-400"
            >
              ❌ Cancelar
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Lista de cartones con controles individuales -->
    <div class="space-y-3">
      <div class="flex justify-between items-center">
        <h3 class="font-semibold">Configuración de Cartones:</h3>
        <span class="text-sm text-gray-600">
          {{ bingoStore.cartones.length }} cartones total
        </span>
      </div>
      
      <!-- Scrollable container para muchos cartones -->
      <div class="max-h-96 overflow-y-auto space-y-2 pr-2">
        <div
          v-for="(cartonObj, index) in bingoStore.cartones"
          :key="cartonObj.id"
          class="flex items-center justify-between p-3 bg-gray-50 rounded-lg hover:bg-gray-100 transition-colors"
        >
          <div class="flex items-center gap-3">
            <!-- Nombre del cartón (editable) -->
            <div class="flex items-center gap-2">
              <span v-if="!editingName[index]" class="font-medium text-gray-900 cursor-pointer hover:text-blue-600" @click="startEditName(index)">
                {{ cartonObj.name }}
              </span>
              <div v-else class="flex items-center gap-2">
                <input
                  v-model="editingNameValue[index]"
                  @keyup.enter="saveName(index)"
                  @keyup.esc="cancelEditName(index)"
                  @blur="saveName(index)"
                  class="text-sm px-2 py-1 border border-gray-300 rounded focus:ring-2 focus:ring-bingo-blue focus:border-transparent"
                  :data-index="index"
                  :placeholder="cartonObj.name"
                />
                <button @click="saveName(index)" class="text-xs text-green-600 hover:text-green-800">
                  ✅
                </button>
                <button @click="cancelEditName(index)" class="text-xs text-red-600 hover:text-red-800">
                  ❌
                </button>
              </div>
            </div>
            
            <!-- Indicador de cartón actual -->
            <span
              v-if="bingoStore.currentCartonIndex === index"
              class="text-xs bg-bingo-blue text-white px-2 py-1 rounded"
            >
              Actual
            </span>
          </div>

          <!-- Controles individuales -->
          <div class="flex gap-2">
            <button
              @click="bingoStore.setCurrentCarton(index)"
              class="text-xs btn-primary"
            >
              Seleccionar
            </button>
            <button
              @click="removeCarton(index)"
              :disabled="bingoStore.cartones.length <= 1"
              :class="[
                'text-xs btn-danger',
                bingoStore.cartones.length <= 1 ? 'opacity-50 cursor-not-allowed' : ''
              ]"
              :title="bingoStore.cartones.length <= 1 ? 'No se puede eliminar: solo hay 1 cartón' : 'Eliminar este cartón'"
            >
              Eliminar
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Estadísticas -->
    <div class="mt-6 p-4 bg-blue-50 rounded-lg">
      <h3 class="font-semibold text-blue-800 mb-2">Estadísticas:</h3>
      <div class="grid grid-cols-2 gap-4 text-sm text-blue-700">
        <div>
          <span class="font-semibold">Total:</span>
          <span>{{ bingoStore.cartones.length }}</span>
        </div>
        <div>
          <span class="font-semibold">Actual:</span>
          <span>{{ bingoStore.currentCarton?.name }}</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed, ref, nextTick } from 'vue'
import { useBingoStore } from '../stores/bingoStore'
import OcrCartonCreator from './OcrCartonCreator.vue'
import CartonSetup from './CartonSetup.vue'

const bingoStore = useBingoStore()

// Estado para edición de nombres
const editingName = ref({})
const editingNameValue = ref({})

// Estado para modal de agregar cartón
const showAddModal = ref(false)
const newCartonName = ref('')

// Eliminar cartón actual
function removeCurrentCarton() {
  console.log('🔍 removeCurrentCarton llamado')
  console.log('📊 Total de cartones:', bingoStore.cartones.length)
  console.log('🎯 Índice actual:', bingoStore.currentCartonIndex)
  console.log('📋 Cartón actual:', bingoStore.cartones[bingoStore.currentCartonIndex]?.name)
  
  if (bingoStore.cartones.length > 1) {
    console.log('✅ Intentando eliminar cartón actual...')
    bingoStore.removeCarton(bingoStore.currentCartonIndex)
  } else {
    console.log('❌ No se puede eliminar: solo hay 1 cartón')
  }
}

// Eliminar cartón específico
function removeCarton(index) {
  console.log('🔍 removeCarton específico llamado con índice:', index)
  console.log('📊 Total de cartones:', bingoStore.cartones.length)
  console.log('📋 Cartón a eliminar:', bingoStore.cartones[index]?.name)
  
  if (bingoStore.cartones.length > 1) {
    console.log('✅ Intentando eliminar cartón específico...')
    bingoStore.removeCarton(index)
  } else {
    console.log('❌ No se puede eliminar: solo hay 1 cartón')
  }
}

// Funciones para editar nombres
function startEditName(index) {
  editingName.value[index] = true
  editingNameValue.value[index] = bingoStore.cartones[index].name
  
  // Enfocar el input en el siguiente tick
  nextTick(() => {
    const input = document.querySelector(`input[data-index="${index}"]`)
    if (input) {
      input.focus()
      input.select()
    }
  })
}

function saveName(index) {
  const newName = editingNameValue.value[index]?.trim()
  if (newName && newName !== bingoStore.cartones[index].name) {
    bingoStore.cartones[index].name = newName
    console.log(`✅ Nombre del cartón ${index} cambiado a: ${newName}`)
  }
  editingName.value[index] = false
  editingNameValue.value[index] = ''
}

function cancelEditName(index) {
  editingName.value[index] = false
  editingNameValue.value[index] = ''
}

// Funciones para modal de agregar cartón
function addCartonWithName() {
  showAddModal.value = true
  newCartonName.value = ''
  
  // Enfocar el input en el siguiente tick
  nextTick(() => {
    const input = document.querySelector('.modal-carton-name-input')
    if (input) {
      input.focus()
    }
  })
}

function confirmAddCarton() {
  const name = newCartonName.value.trim()
  bingoStore.addCarton(name || null)
  showAddModal.value = false
  newCartonName.value = ''
  console.log(`✅ Cartón agregado con nombre: ${name || 'automático'}`)
}

function cancelAddCarton() {
  showAddModal.value = false
  newCartonName.value = ''
}
</script> 
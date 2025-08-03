<template>
  <div class="bg-white rounded-lg shadow-lg p-6 mb-6">
    <h2 class="text-2xl font-bold text-bingo-blue mb-6">
      📸 Crear Cartón con OCR
    </h2>

    <div class="space-y-4">
      <!-- Opción de espacio libre (antes de procesar) -->
      <div class="flex items-center gap-3 p-3 bg-purple-50 rounded-lg mb-4">
        <input
          type="checkbox"
          id="ocrFreeSpace"
          v-model="hasFreeSpace"
          class="w-4 h-4 text-purple-600"
        />
        <label for="ocrFreeSpace" class="text-sm font-medium text-purple-800">
          Incluir espacio libre en el centro (casilla 2,2)
        </label>
      </div>

      <!-- Subida de imagen -->
      <div class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center">
        <input
          ref="fileInput"
          type="file"
          accept="image/*"
          @change="handleImageUpload"
          class="hidden"
        />
        <div v-if="!selectedImage" @click="$refs.fileInput.click()" class="cursor-pointer">
          <div class="text-6xl mb-4">📷</div>
          <p class="text-gray-600 mb-2">Haz clic para seleccionar una imagen del cartón</p>
          <p class="text-sm text-gray-500">o arrastra y suelta aquí</p>
        </div>
        <div v-else class="space-y-4">
          <img :src="selectedImage" alt="Cartón seleccionado" class="max-w-full h-auto rounded-lg mx-auto" />
          <div class="flex gap-2 justify-center">
            <button @click="processImage" :disabled="isProcessing" class="btn-primary">
              {{ isProcessing ? 'Procesando...' : 'Procesar Imagen' }}
            </button>
            <button @click="clearImage" class="btn-secondary">Cambiar</button>
          </div>
        </div>
      </div>

      <!-- Resultado del OCR -->
      <div v-if="ocrResult" class="bg-gray-50 rounded-lg p-4">
        <h3 class="font-semibold mb-3">Resultado del OCR:</h3>
        <p class="text-sm text-gray-600 mb-3">
          Revisa y corrige los números detectados antes de crear el cartón:
        </p>
        
        <div class="grid grid-cols-5 gap-2 mb-4">
          <div
            v-for="(row, rowIndex) in ocrResult"
            :key="rowIndex"
            class="contents"
          >
            <input
              v-for="(cell, colIndex) in row"
              :key="colIndex"
              v-model="ocrResult[rowIndex][colIndex]"
              type="text"
              class="w-full p-2 text-center border rounded bg-white"
              :class="{ 
                'border-red-300': !isValidBingoNumber(rowIndex, colIndex, cell),
                'bg-purple-100 border-purple-300': isCenterCell(rowIndex, colIndex) && hasFreeSpace
              }"
              :placeholder="getPlaceholder(rowIndex, colIndex)"
              :disabled="isCenterCell(rowIndex, colIndex) && hasFreeSpace"
            />
          </div>
        </div>
        
        <div class="flex gap-2">
          <button @click="createCartonFromOcr" class="btn-success">
            ➕ Crear Cartón
          </button>
          <button @click="ocrResult = null" class="btn-secondary">Cancelar</button>
        </div>
      </div>

      <!-- Estado de procesamiento -->
      <div v-if="isProcessing" class="bg-blue-50 border border-blue-200 rounded-lg p-4">
        <div class="flex items-center gap-3">
          <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-blue-600"></div>
          <div>
            <h4 class="font-semibold text-blue-800">Procesando imagen...</h4>
            <p class="text-sm text-blue-600">Esto puede tomar unos segundos</p>
          </div>
        </div>
      </div>

      <!-- Error de procesamiento -->
      <div v-if="ocrError" class="bg-red-50 border border-red-200 rounded-lg p-4">
        <div class="flex items-start gap-3">
          <div class="text-red-600 text-xl">⚠️</div>
          <div class="flex-1">
            <h4 class="font-semibold text-red-800 mb-2">Error al procesar la imagen</h4>
            <p class="text-sm text-red-700 mb-3">{{ ocrError }}</p>
            <div class="flex gap-2">
              <button @click="retryOcr" class="btn-primary text-sm">
                🔄 Reintentar
              </button>
              <button @click="clearOcrError" class="btn-secondary text-sm">
                ✖️ Cerrar
              </button>
            </div>
          </div>
        </div>
      </div>

      <!-- Información -->
      <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
        <h4 class="font-semibold text-blue-800 mb-2">💡 Consejos para mejor OCR:</h4>
        <ul class="text-sm text-blue-700 space-y-1">
          <li>• Usa una imagen clara y bien iluminada</li>
          <li>• Asegúrate de que los números sean legibles</li>
          <li>• El cartón debe estar completo en la imagen</li>
          <li>• Revisa y corrige los números detectados antes de crear</li>
        </ul>
        
        <div class="mt-3 pt-3 border-t border-blue-200">
          <h5 class="font-semibold text-blue-800 mb-1">🎯 Espacio Libre:</h5>
          <ul class="text-sm text-blue-700 space-y-1">
            <li>• Marca la casilla ANTES de procesar si tu cartón tiene espacio libre</li>
            <li>• Esto ayuda a distribuir mejor los números en las otras casillas</li>
            <li>• La casilla central se marcará automáticamente como "FREE"</li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useBingoStore } from '../stores/bingoStore'
import { createWorker } from 'tesseract.js'

const bingoStore = useBingoStore()

// Estado
const selectedImage = ref(null)
const ocrResult = ref(null)
const isProcessing = ref(false)
const ocrError = ref(null)
const hasFreeSpace = ref(false)
const fileInput = ref(null)

// Manejar subida de imagen
function handleImageUpload(event) {
  const file = event.target.files[0]
  if (file) {
    // Validar tipo de archivo
    if (!file.type.startsWith('image/')) {
      alert('Por favor selecciona un archivo de imagen válido.')
      return
    }
    
    // Validar tamaño (máximo 10MB)
    if (file.size > 10 * 1024 * 1024) {
      alert('La imagen es demasiado grande. Máximo 10MB.')
      return
    }
    
    console.log('📁 Archivo seleccionado:', file.name, 'Tamaño:', file.size, 'bytes')
    
    const reader = new FileReader()
    reader.onload = (e) => {
      selectedImage.value = e.target.result
      console.log('✅ Imagen cargada correctamente')
    }
    reader.onerror = () => {
      console.error('❌ Error al leer el archivo')
      alert('Error al leer el archivo de imagen.')
    }
    reader.readAsDataURL(file)
  }
}

// Procesar imagen con OCR
async function processImage() {
  if (!selectedImage.value) return

  isProcessing.value = true
  let worker = null
  
  try {
    console.log('🔧 Iniciando procesamiento OCR...')
    
    // Crear worker con configuración más robusta
    console.log('🔄 Creando worker de Tesseract...')
    
    try {
      // Intentar con configuración básica
      worker = await createWorker({
        logger: m => console.log('📊 OCR Progress:', m),
        errorHandler: e => console.error('❌ OCR Error:', e)
      })
      
      console.log('✅ Worker creado exitosamente')
      
      // Cargar idioma inglés
      console.log('📚 Cargando idioma inglés...')
      await worker.loadLanguage('eng')
      console.log('✅ Idioma cargado')
      
      // Inicializar worker
      console.log('🚀 Inicializando worker...')
      await worker.initialize('eng')
      console.log('✅ Worker inicializado')
      
      // Configurar parámetros para mejor reconocimiento de números
      console.log('⚙️ Configurando parámetros...')
      await worker.setParameters({
        tessedit_char_whitelist: '0123456789 ',
        tessedit_pageseg_mode: '6', // Uniform block of text
        preserve_interword_spaces: '1',
        tessedit_do_invert: '0',
        textord_heavy_nr: '1',
        textord_min_linesize: '2.5'
      })
      console.log('✅ Parámetros configurados')
      
    } catch (workerError) {
      console.error('❌ Error al crear/configurar worker:', workerError)
      throw new Error(`Error de inicialización: ${workerError.message}`)
    }
    
    // Verificar que el worker esté listo
    if (!worker) {
      throw new Error('Worker no se pudo inicializar correctamente')
    }
    
    console.log('📸 Reconociendo texto en imagen...')
    const result = await worker.recognize(selectedImage.value)
    
    // Validar que el resultado sea válido
    if (!result || !result.data || !result.data.text) {
      throw new Error('No se pudo reconocer texto en la imagen')
    }
    
    const text = result.data.text
    console.log('📝 Texto reconocido:', text)
    
    // Parsear el texto del OCR
    const parsedCarton = parseOcrText(text)
    ocrResult.value = parsedCarton
    
    console.log('✅ OCR completado exitosamente')
    
  } catch (error) {
    console.error('❌ Error detallado en OCR:', error)
    
    // Mensaje de error más específico
    let errorMessage = 'Error al procesar la imagen.'
    
    // Verificar que error.message existe antes de usar includes
    if (error && error.message) {
      if (error.message.includes('SetImageFile')) {
        errorMessage = 'Error al cargar la imagen. Verifica que el archivo sea válido.'
      } else if (error.message.includes('language')) {
        errorMessage = 'Error al cargar el idioma de reconocimiento.'
      } else if (error.message.includes('network')) {
        errorMessage = 'Error de conexión. Verifica tu internet.'
      } else if (error.message.includes('Cannot read properties of null')) {
        errorMessage = 'Error de inicialización de OCR. Intenta recargar la página.'
      } else if (error.message.includes('Error de inicialización')) {
        errorMessage = 'Error al inicializar el motor OCR. Intenta con una imagen más clara.'
      } else {
        errorMessage = `Error técnico: ${error.message}`
      }
    } else {
      // Si no hay error.message, usar el error completo
      errorMessage = `Error técnico: ${error}`
    }
    
    ocrError.value = errorMessage
  } finally {
    // Limpiar worker
    if (worker) {
      try {
        await worker.terminate()
        console.log('🧹 Worker terminado')
      } catch (e) {
        console.error('Error al terminar worker:', e)
      }
    }
    isProcessing.value = false
  }
}

// Parsear texto del OCR
function parseOcrText(text) {
  console.log('🔍 Parseando texto:', text)
  
  // Validar que text sea una cadena válida
  if (!text || typeof text !== 'string') {
    console.warn('⚠️ Texto inválido recibido:', text)
    text = ''
  }
  
  const result = Array(5).fill(null).map(() => Array(5).fill(''))
  
  // Función para separar números concatenados
  function separateConcatenatedNumbers(text) {
    console.log('🔧 Separando números concatenados...')
    
    // Primero, extraer todos los grupos de dígitos
    const digitGroups = text.match(/\d+/g) || []
    console.log('📊 Grupos de dígitos encontrados:', digitGroups)
    
    const separatedNumbers = []
    
    for (const group of digitGroups) {
      console.log(`🔍 Procesando grupo: ${group}`)
      
      if (group.length <= 2) {
        // Número de 1-2 dígitos, agregarlo tal como está
        separatedNumbers.push(group)
        console.log(`✅ Número agregado: ${group}`)
      } else {
        // Número de más de 2 dígitos, intentar separarlo
        console.log(`🔧 Separando grupo largo: ${group}`)
        
        // Estrategia 1: Separar cada 2 dígitos desde el final
        let remaining = group
        const tempNumbers = []
        
        while (remaining.length > 0) {
          if (remaining.length >= 2) {
            // Tomar 2 dígitos desde el final
            const number = remaining.slice(-2)
            tempNumbers.unshift(number)
            remaining = remaining.slice(0, -2)
            console.log(`📝 Separado: ${number}, restante: ${remaining}`)
          } else {
            // Tomar el último dígito
            tempNumbers.unshift(remaining)
            remaining = ''
            console.log(`📝 Último dígito: ${tempNumbers[0]}`)
          }
        }
        
        // Validar que los números separados estén en rangos válidos
        const validNumbers = tempNumbers.filter(num => {
          const numInt = parseInt(num)
          return bingoStore.isValidBingoNumber(numInt)
        })
        
        if (validNumbers.length > 0) {
          separatedNumbers.push(...validNumbers)
          console.log(`✅ Números válidos agregados: ${validNumbers.join(', ')}`)
        } else {
          // Si no hay números válidos, agregar el grupo original
          separatedNumbers.push(group)
          console.log(`⚠️ Agregando grupo original: ${group}`)
        }
      }
    }
    
    console.log('📋 Números separados finales:', separatedNumbers)
    return separatedNumbers
  }
  
  // Separar números concatenados
  const allNumbers = separateConcatenatedNumbers(text)
  console.log('📊 Números procesados:', allNumbers)
  
  // Llenar la matriz 5x5 con los números encontrados
  let numberIndex = 0
  for (let row = 0; row < 5; row++) {
    for (let col = 0; col < 5; col++) {
      // Saltar la celda central si hay espacio libre configurado
      if (isCenterCell(row, col) && hasFreeSpace.value) {
        result[row][col] = 'FREE'
        console.log(`🎯 Celda central marcada como FREE: (${row}, ${col})`)
      } else if (numberIndex < allNumbers.length) {
        result[row][col] = allNumbers[numberIndex]
        console.log(`📝 Número ${allNumbers[numberIndex]} en posición (${row}, ${col})`)
        numberIndex++
      }
    }
  }
  
  // Si no se encontraron suficientes números, mostrar advertencia
  if (allNumbers.length < 24) { // 25 - 1 (espacio libre)
    console.warn('⚠️ Pocos números detectados:', allNumbers.length)
  }
  
  console.log('📋 Matriz resultante:', result)
  return result
}

// Crear cartón desde resultado OCR
function createCartonFromOcr() {
  if (ocrResult.value) {
    // Crear nuevo cartón con el resultado del OCR
    const newCarton = {
      carton: JSON.parse(JSON.stringify(ocrResult.value))
    }
    
    // Agregar el cartón a la lista
    bingoStore.addCarton()
    
    // Actualizar el cartón recién creado con los datos del OCR
    const newIndex = bingoStore.cartones.length - 1
    bingoStore.cartones[newIndex].carton = newCarton.carton
    
    // Configurar espacio libre si está marcado
    if (hasFreeSpace.value) {
      bingoStore.freeSpacePosition = { row: 2, col: 2 }
      console.log('✅ Espacio libre configurado en el cartón creado')
    }
    
    // Limpiar
    ocrResult.value = null
    selectedImage.value = null
    hasFreeSpace.value = false
    if (fileInput.value) {
      fileInput.value.value = ''
    }
    
    console.log('✅ Cartón creado desde OCR')
  }
}



// Verificar si es celda central
function isCenterCell(row, col) {
  return row === 2 && col === 2
}



// Limpiar imagen
function clearImage() {
  selectedImage.value = null
  ocrResult.value = null
  ocrError.value = null
  hasFreeSpace.value = false
  if (fileInput.value) {
    fileInput.value.value = ''
  }
}

// Reintentar OCR
function retryOcr() {
  ocrError.value = null
  processImage()
}

// Limpiar error de OCR
function clearOcrError() {
  ocrError.value = null
}

// Obtener placeholder según la columna
function getPlaceholder(row, col) {
  const ranges = ['1-15', '16-30', '31-45', '46-60', '61-75']
  return ranges[col]
}

// Validar número de bingo
function isValidBingoNumber(row, col, value) {
  if (!value) {
    // Permitir vacío solo en la celda central (2,2)
    const isCenterCell = row === 2 && col === 2
    return isCenterCell
  }
  
  const num = parseInt(value)
  if (isNaN(num)) return false
  
  const ranges = [
    { min: 1, max: 15 },
    { min: 16, max: 30 },
    { min: 31, max: 45 },
    { min: 46, max: 60 },
    { min: 61, max: 75 }
  ]
  
  return num >= ranges[col].min && num <= ranges[col].max
}
</script> 
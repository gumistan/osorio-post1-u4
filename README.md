# osorio-post1-u4

## Descripción
Laboratorio 1 de la Unidad 4: Introducción a NASM. Este programa demuestra el uso de directivas de sección (`.data`, `.bss`, `.text`), definición de constantes con `EQU` y el manejo de tipos de datos (byte, word, dword).

## Estructura del Proyecto
- **Sección .data**: Define mensajes de texto (strings) y variables inicializadas con diferentes tamaños.
- **Sección .bss**: Reserva espacio en memoria para datos que se calcularán en tiempo de ejecución.
- **Sección .text**: Contiene la lógica del programa, incluyendo:
    - Uso de la interrupción `INT 21h` (Servicios DOS).
    - Conversión de valores numéricos a caracteres ASCII (sumando `30h`).
    - Recorrido de una tabla (array) utilizando el registro de índice `SI` y el bucle `LOOP`.

## Flujo del Programa
1. **Paso 1: Inicialización**: Se configura el segmento de datos (`DS`).
2. **Paso 2: Salida de Texto**: Se imprimen mensajes de bienvenida y etiquetas usando la función `09h`.
3. **Paso 3: Iteración**: Se recorre la `tabla_bytes` para mostrar los valores almacenados en pantalla.

## Compilación y Ejecución
1. **Ensamblado**: `nasm -f obj programa.asm -o programa.obj`
2. **Enlazado**: `alink programa.obj -oEXE -o programa.exe -entry main`
3. **Ejecución**: En DOSBox, ejecutar `programa.exe`.

; programa.asm — Laboratorio Post1 Unidad 4
; Propósito: demostrar directivas de sección, datos y constantes en NASM

; --- Constantes (EQU) ---
CR          EQU 0Dh
LF          EQU 0Ah
TERMINADOR  EQU 24h
ITERACIONES EQU 5  

; --- Datos inicializados ---
section .data
    bienvenida  db "=== Laboratorio NASM - Unidad 4 ===", CR, LF, TERMINADOR
    separador   db "----------------------------------------", CR, LF, TERMINADOR
    etiqueta_a  db "Variable A (word): ", TERMINADOR
    fin_msg     db "Programa finalizado correctamente.", CR, LF, TERMINADOR

    ; Tipos de datos
    var_byte    db 42
    var_word    dw 1234h
    var_dword   dd 0DEADBEEFh
    tabla_bytes db 10, 20, 30, 40, 50

; --- Datos no inicializados ---
section .bss
    buffer      resb 80
    resultado   resw 1

; --- Código ejecutable ---
section .text
    global main

main:
    ; Inicializar segmento de datos
    mov ax, data
    mov ds, ax

    ; === Imprimir bienvenida ===
    mov ah, 09h
    mov dx, bienvenida
    int 21h

    mov dx, separador
    int 21h

    ; === Imprimir etiqueta ===
    mov ah, 09h
    mov dx, etiqueta_a
    int 21h

    ; === Imprimir un carácter (var_byte) ===
    mov al, [var_byte]
    add al, 30h
    mov ah, 02h
    mov dl, al
    int 21h

    ; Nueva línea
    mov ah, 02h
    mov dl, CR
    int 21h
    mov dl, LF
    int 21h

    ; === Recorrer tabla ===
    lea si, [tabla_bytes]
    mov cx, ITERACIONES

imprimir_tabla:
    mov al, [si]
    add al, 30h
    mov ah, 02h
    mov dl, al
    int 21h

    ; Espacio entre números
    mov dl, 20h
    int 21h

    inc si
    loop short imprimir_tabla

    ; Nueva línea final
    mov ah, 02h
    mov dl, CR
    int 21h
    mov dl, LF
    int 21h

    ; === Mensaje final ===
    mov ah, 09h
    mov dx, fin_msg
    int 21h

    ; Terminar programa
    mov ax, 4C00h
    int 21h
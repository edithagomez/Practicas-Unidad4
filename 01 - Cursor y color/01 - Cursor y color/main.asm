; Materia: Lenguajes de interfaz
; Alumno(a): Gómez Sánchez Edith Alessandra
; Hora: 8:00 - 9:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 1 - Posicionamiento del cursor y cambio de colores en consola.
; Descripción: Manipula los colores de texto y fondo en consola mediante SetTextColor y posiciona
; el cursor en coordenadas específicas con Gotoxy para imprimir y sobrescribir
; cadenas de caracteres en pantalla.

INCLUDE Irvine32.inc

.data
aviso         BYTE "Presione una tecla para continuar.", 0 
mensajeInicio BYTE "ABCD", 0 
reemplazo     BYTE "XY", 0

.code
main PROC                             
    mov eax, green + (yellow*16) ; Define color de texto verde (2) sobre fondo amarillo (14 * 16)
    call setTextColor ; Aplica la combinación de colores configurada en EAX
    call Clrscr  ; Limpia la consola y rellena toda la pantalla con el color de fondo

    mov edx, OFFSET aviso                           
    call WriteString                              
    call readChar 

    mov dl, 60 ; Asigna la columna X = 60 al registro DL
    mov dh, 20 ; Asigna la fila Y = 20 al registro DH
    call Gotoxy ; Mueve el cursor de la consola a las coordenadas (60, 20)

    mov edx, OFFSET mensajeInicio ; Carga la dirección de 'mensajeInicio' en EDX
    call WriteString ; Imprime "ABCD" a partir de (60, 20) ocupando las columnas 60 a 63
    call readChar ; Pausa el programa esperando una tecla

    mov dl, 61 ; Asigna la columna X = 61 en DL (posición exacta de la letra 'B')
    mov dh, 20 ; Mantiene la fila Y = 20 en DH
    call Gotoxy ; Reposiciona el cursor en (61, 20)
    call readChar ; Pausa para observar la nueva posición del cursor antes de escribir

    mov eax, 5 + (white*16) ; Define color de texto magenta (5) sobre fondo blanco (15 * 16)
    call setTextColor ; Actualiza el color activo para las siguientes impresiones

    mov edx, OFFSET reemplazo                       
    call WriteString    
    call readChar 

    exit                                        
main ENDP 
END main 
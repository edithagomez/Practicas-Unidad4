; Materia: Lenguajes de interfaz
; Alumno(a): Gómez Sánchez Edith Alessandra
; Hora: 8:00 - 9:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 2 - Programación híbrida entre C y ensamblador.
; Descripción: Implementa programación híbrida entre C y ensamblador MASM exportando un procedimiento
; público (operaciones) mediante la convención STDCALL para sumar dos enteros de 32 bits
; y retornar el resultado a través del registro EAX.

INCLUDE irvine32.inc 
option casemap:none ; Respeta mayúsculas y minúsculas en los nombres para enlazar correctamente con C

.data
.code
operaciones PROC PUBLIC primero:SDWORD, segundo:SDWORD ; Procedimiento público visible para C
    mov EAX, primero ; Copia el primer parámetro en EAX (registro estándar de retorno hacia C)
    add EAX, segundo ; Suma el segundo parámetro a EAX (EAX = primero + segundo)

    ret ; Retorna a C (MASM genera 'ret 8' automáticamente para limpiar la pila en stdcall)
operaciones ENDP                               

END
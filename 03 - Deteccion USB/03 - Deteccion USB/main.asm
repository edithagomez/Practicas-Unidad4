; Materia: Lenguajes de interfaz
; Alumno(a): Gómez Sánchez Edith Alessandra
; Hora: 8:00 - 9:00 hrs
; Docente: Dr. José Luis Medina Jiménez
; Práctica: 3 - Consulta de unidades de almacenamiento y detección de una nueva unidad.
; Descripción: Detecta y muestra en consola las unidades lógicas disponibles (A:\ a Z:\)
; mediante la API GetLogicalDrives de Windows, permitiendo actualizar la
; lectura al presionar cualquier tecla o finalizar el programa con ESC.

INCLUDE Irvine32.inc                   

GetLogicalDrives PROTO STDCALL ; Prototipo de la API de Windows que devuelve una máscara de bits con las unidades activas

.data
	titulo   BYTE "UNIDADES DISPONIBLES", 0                                         
	aviso    BYTE "CONECTE O RETIRE LA USB Y PRESIONE UNA TECLA PARA ACTUALIZAR", 0 
	salida   BYTE "PRESIONE ESC PARA TERMINAR", 0                                   
	errMsg   BYTE "ERROR AL LEER LAS UNIDADES DISPONIBLES", 0                      
	unidad   BYTE "A:\", 0                                                  
	mascara  DWORD ?                       

.code
main PROC                            

Actualizar:
	call Clrscr ; limpia la pantalla de la consola
	mov edx, OFFSET titulo              
	call WriteString                    
	call Crlf 

	INVOKE GetLogicalDrives ; llama a la API; retorna en EAX un mapa de bits (bit 0 = A:, bit 1 = B:, bit 2 = C:, etc.)
	cmp eax, 0  ; verifica si EAX es 0 (la función devuelve 0 cuando ocurre un error)
	je ErrorLectura ; Si EAX == 0, salta a la etiqueta ErrorLectura

	mov mascara, eax ; Guarda la máscara de bits obtenida en la variable 'mascara'
	mov unidad, 'A' ; Reinicia el primer carácter de 'unidad' a 'A' para empezar desde A:\

Revisar:
	test mascara, 1 ; Realiza una operación AND lógica entre el bit 0 de 'mascara' y 1 (sin modificar 'mascara')
	jz Siguiente ; Si el bit 0 es 0 (ZF = 1), la unidad no existe; salta a 'Siguiente' sin imprimir

	mov edx, OFFSET unidad ; Si el bit 0 es 1, carga la dirección de 'unidad' (ej. "C:\") en EDX
	call WriteString                   
	call Crlf                          

Siguiente:
	shr mascara, 1 ; Desplaza los bits de 'mascara' 1 posición a la derecha (el siguiente bit pasa a ser el bit 0)
	inc unidad  ; Incrementa el código ASCII del primer byte de 'unidad' (ej. de 'A' pasa a 'B')

	cmp unidad, 'Z' ; Compara la letra actual con 'Z'
	jbe Revisar ; Si es menor o igual a 'Z' (Jump if Below or Equal), repite el ciclo en 'Revisar'

Esperar:
	call Crlf 
	mov edx, OFFSET aviso              
	call WriteString                   
	call Crlf                        
	mov edx, OFFSET salida          
	call WriteString                   
	call Crlf    

	call ReadChar ; Pausa el programa hasta que se presione una tecla; guarda su código ASCII en AL
	cmp al, 27 ; Compara la tecla presionada (AL) con 27 (código ASCII de la tecla ESC)
	je Salir ; Si se presionó ESC (AL == 27), salta a 'Salir' para terminar
	jmp Actualizar ; Si se presionó cualquier otra tecla, regresa a 'Actualizar' para volver a escanear

ErrorLectura:
	mov edx, OFFSET errMsg              
	call WriteString                  
	call Crlf                          

Salir:
	exit                               
main ENDP       
END main                                
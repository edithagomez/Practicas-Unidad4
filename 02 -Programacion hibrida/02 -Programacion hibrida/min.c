#define _CRT_SECURE_NO_WARNINGS
#include <stdio.h>

/* Llamado del procedimiento externo definido en operaciones.asm */
int _stdcall operaciones(int primero, int segundo); // Prototipo con convención _stdcall para coincidir con STDCALL de MASM

int main(void)
{
	int primero = 20; // Declara e inicializa el primer operando con valor de prueba
	int segundo = 13; // Declara e inicializa el segundo operando con valor de prueba
	int resultado = operaciones(primero, segundo); // Llama al procedimiento en ensamblador con los valores iniciales

	printf("Ingrese el primer numero: "); // Solicita al usuario el primer número por consola
	scanf("%d", &primero); // Lee el entero ingresado y lo guarda en la variable 'primero'

	printf("Ingrese el segundo numero: "); // Solicita al usuario el segundo número por consola
	scanf("%d", &segundo); // Lee el entero ingresado y lo guarda en la variable 'segundo'

	resultado = operaciones(primero, segundo); // Ejecuta nuevamente la suma en ensamblador con los datos del usuario
	printf("El resultado de la operacion es: %d\n", resultado); // Imprime el valor retornado en EAX por el módulo .asm

	return 0; // Finaliza el programa indicando ejecución exitosa al sistema operativo
}
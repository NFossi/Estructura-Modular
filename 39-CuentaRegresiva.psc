Algoritmo CuentaRegresiva
    Definir contador Como Entero
	
    contador <- LeerNumero
    HacerCuentaRegresiva(contador)
    MostrarFinal()
FinAlgoritmo

Funcion numero <- LeerNumero
    Escribir "Ingrese el número para la cuenta regresiva:"
    Leer numero
FinFuncion

SubProceso HacerCuentaRegresiva(contador)
    Mientras contador > 0 Hacer
        Escribir contador
        Esperar 1 segundo
        contador <- contador - 1
    FinMientras
FinSubProceso

SubProceso MostrarFinal
    Escribir "¡Tiempo Agotado!"
FinSubProceso

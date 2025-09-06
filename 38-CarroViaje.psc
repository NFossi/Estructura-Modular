Algoritmo CarroViaje
    SimularViaje()
    MostrarDespedida()
FinAlgoritmo

SubProceso SimularViaje
    Definir distancia, velocidad, tiempo Como Real
    Definir continuar Como Caracter
	
    continuar <- "S"
	
    Mientras continuar = "S" O continuar = "s" Hacer
        distancia <- LeerDistancia()
        velocidad <- LeerVelocidad()
		
        Si velocidad > 0 Entonces
            tiempo <- CalcularTiempo(distancia, velocidad)
            Escribir "El tiempo estimado de viaje es: ", tiempo, " horas."
        SiNo
            Escribir "Error: La velocidad no puede ser cero. Por favor, intente de nuevo."
        FinSi
		
        Escribir "¿Desea hacer otro viaje? (S/N)"
        Leer continuar
    FinMientras
FinSubProceso

Funcion distancia <- LeerDistancia
    Escribir "Ingrese la distancia total del viaje en km:"
    Leer distancia
FinFuncion

Funcion velocidad <- LeerVelocidad
    Escribir "Ingrese la velocidad promedio del coche en km/h:"
    Leer velocidad
FinFuncion

Funcion tiempo <- CalcularTiempo(distancia, velocidad)
    tiempo <- distancia / velocidad
FinFuncion

SubProceso MostrarDespedida
    Escribir "¡Gracias por usar el simulador de viaje!"
FinSubProceso

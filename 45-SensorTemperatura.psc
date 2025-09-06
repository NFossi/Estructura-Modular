Algoritmo SensorTemperatura
    Definir temperatura Como Real
	
    Repetir
        temperatura <- LeerTemperatura()
        ValidarTemperatura(temperatura)
    Hasta Que (temperatura >= 18 Y temperatura <= 25)
	
    MostrarMensajeFinal(temperatura)
FinAlgoritmo

Funcion temperatura <- LeerTemperatura
    Escribir "Ingrese la temperatura actual en grados Celsius:"
    Leer temperatura
FinFuncion

SubProceso ValidarTemperatura(temperatura)
    Si (temperatura < 18 O temperatura > 25) Entonces
        Escribir "¡ALERTA! La temperatura de ", temperatura, "°C está fuera del rango aceptable (18°C - 25°C)."
        Escribir "Por favor, ingrese una temperatura dentro del rango."
    FinSi
FinSubProceso

SubProceso MostrarMensajeFinal(temperatura)
    Escribir "La temperatura de ", temperatura, "°C es válida y está dentro del rango aceptable."
    Escribir "Gracias por su cooperación."
FinSubProceso


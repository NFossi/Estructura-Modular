Funcion temp = ObtenerTemperaturaActual
    Definir temp Como Real
    Escribir "Ingrese la temperatura actual (en °C):"
    Leer temp
FinFuncion

Funcion estado = AnalizarTemperatura(tempActual Por Valor, umbral Por Valor)
    Definir estado Como Caracter
    Si tempActual > umbral Entonces
        estado <- "Alerta: La temperatura está por encima del umbral de alerta."
    SiNo
        estado <- "Estable: La temperatura se encuentra dentro de los límites normales."
    FinSi
FinFuncion

SubProceso MostrarResultado(mensajeFinal Por Valor)
    Escribir " "
    Escribir "------- ESTADO DEL SENSOR -------"
    Escribir mensajeFinal
    Escribir "---------------------------------"
FinSubProceso


Algoritmo SensorDeTemperatura
    // DEFINIR VARIABLES Y CONSTANTES
    Definir tempAmbiente Como Real
    Definir UMBRAL_AMBIENTE Como Real
    Definir mensajeDeAlerta Como Caracter
    
    UMBRAL_AMBIENTE <- 25.0
	
    tempAmbiente <- ObtenerTemperaturaActual()
    
    mensajeDeAlerta <- AnalizarTemperatura(tempAmbiente, UMBRAL_AMBIENTE)
    
    MostrarResultado(mensajeDeAlerta)
    
FinAlgoritmo

Algoritmo AsensorTemperatura
    Definir temperatura Como Real
    Definir esAdecuada Como Logico

    temperatura <- LeerTemperatura()
    esAdecuada <- TemperaturaAdecuada(temperatura)
    MostrarMensaje(esAdecuada)
    
FinAlgoritmo

Funcion temp <- LeerTemperatura
    Escribir "Ingrese la temperatura actual (°C):"
    Leer temp
FinFuncion

Funcion ok <- TemperaturaAdecuada(temp)
    Si temp >= 18 Y temp <= 25 Entonces
        ok <- Verdadero
    SiNo
        ok <- Falso
    FinSi
FinFuncion

Funcion MostrarMensaje(ok)
    Si ok = Verdadero Entonces
        Escribir "La temperatura es adecuada."
    SiNo
        Escribir "La temperatura está fuera del rango deseado."
    FinSi
FinFuncion

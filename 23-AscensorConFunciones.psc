SubProceso MostrarEstado(pisoActual Por Valor, pisoMinimo Por Valor, pisoMaximo Por Valor)
    Escribir "Bienvenido al ascensor"
    Escribir "El rango de pisos válidos es de ", pisoMinimo, " a ", pisoMaximo
    Escribir "Actualmente está en el piso: ", pisoActual
FinSubProceso

Funcion pisoDestino = ObtenerPisoValido(pisoMinimo Por Valor, pisoMaximo Por Valor)
    Definir pisoDestino Como Entero
    
    Escribir "¿A qué piso desea ir?"
    Leer pisoDestino
    
  Mientras (pisoDestino < pisoMinimo) O (pisoDestino > pisoMaximo) Hacer
        Escribir " "
        Escribir "Error: El piso ingresado no es válido."
        Escribir "Por favor, ingrese un número entre ", pisoMinimo, " y ", pisoMaximo, "."
        Leer pisoDestino
    FinMientras
FinFuncion

SubProceso MoverAscensor(pisoActual Por Valor, pisoDestino Por Valor)
    Si pisoActual == pisoDestino Entonces
        Escribir "Usted ya se encuentra en el piso ", pisoDestino, "."
    SiNo
        Escribir "Cerrando puertas..."
        Escribir "Viajando del piso ", pisoActual, " al piso ", pisoDestino, "."
        Escribir "..."
        Escribir "Ha llegado al piso ", pisoDestino, ". Abriendo puertas."
    FinSi
FinSubProceso


Algoritmo AscensorConFunciones
    // DEFINIR VARIABLES Y CONSTANTES
    Definir pisoActual, pisoDeseado Como Entero
    Definir PISO_MINIMO, PISO_MAXIMO Como Entero
    
    PISO_MINIMO <- 1
    PISO_MAXIMO <- 10
    pisoActual <- 1 
    
    MostrarEstado(pisoActual, PISO_MINIMO, PISO_MAXIMO)
    
    pisoDeseado <- ObtenerPisoValido(PISO_MINIMO, PISO_MAXIMO)

    MoverAscensor(pisoActual, pisoDeseado)
    
FinAlgoritmo
Algoritmo Adivinanza
    Definir numeroSecreto, intento Como Entero
	
    numeroSecreto <- GenerarNumeroSecreto()
    intento <- LeerIntento()
	
    JugarAdivinanza(numeroSecreto, intento)
    MostrarGanador()
FinAlgoritmo

Funcion num3ro <- GenerarNumeroSecreto
    num3ro <- Aleatorio(1, 100)
FinFuncion

Funcion intento <- LeerIntento
    Escribir "Adivina el número (entre 1 y 100):"
    Leer intento
FinFuncion

SubProceso JugarAdivinanza(numeroSecreto, intento)
    Mientras intento <> numeroSecreto Hacer
        Si intento < numeroSecreto Entonces
            Escribir "El número secreto es mayor. Intenta otra vez:"
        SiNo
            Escribir "El número secreto es menor. Intenta otra vez:"
        FinSi
        Leer intento
    FinMientras
FinSubProceso

SubProceso MostrarGanador
    Escribir "¡Correcto! Adivinaste el número."
FinSubProceso

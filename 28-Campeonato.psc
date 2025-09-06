Algoritmo Campeonato
    // DEFINIR
    Definir equipoA, equipoB, equipoC, equipoD Como Caracter
    Definir puntosA, puntosB, puntosC, puntosD Como Entero
    Definir local, visitante, resultado Como Caracter
	
    equipoA <- "1"
    equipoB <- "2"
    equipoC <- "3"
    equipoD <- "4"
	
    puntosA <- 0
    puntosB <- 0
    puntosC <- 0
    puntosD <- 0
	
    Escribir "Sistema de Clasificación para 4 equipos."
    Escribir "Equipos participantes: ", equipoA, ", ", equipoB, ", ", equipoC, ", ", equipoD, "."
    Escribir "----------------------------------------------------"
	
    Escribir "--- REGISTRO DEL PARTIDO 1 ---"
    RegistrarPartido(local, visitante, resultado)
    ActualizarPuntos(local, visitante, resultado, equipoA, equipoB, equipoC, equipoD, puntosA, puntosB, puntosC, puntosD)
	
    Escribir "----------------------------------------------------"
    Escribir "--- REGISTRO DEL PARTIDO 2 ---"
    RegistrarPartido(local, visitante, resultado)
    ActualizarPuntos(local, visitante, resultado, equipoA, equipoB, equipoC, equipoD, puntosA, puntosB, puntosC, puntosD)
	
    MostrarClasificacion(equipoA, equipoB, equipoC, equipoD, puntosA, puntosB, puntosC, puntosD)
	
FinAlgoritmo

SubProceso RegistrarPartido PorReferencia(local, visitante, resultado)
    Escribir "Ingrese el nombre del equipo local:"
    Leer local
    Escribir "Ingrese el nombre del equipo visitante:"
    Leer visitante
    Escribir "Ingrese el resultado para el equipo local (ganado, perdido, empatado):"
    Leer resultado
FinSubProceso

SubProceso ActualizarPuntos(local, visitante, resultado, equipoA, equipoB, equipoC, equipoD, 
	PorReferencia puntosA, PorReferencia puntosB, 
	PorReferencia puntosC, PorReferencia puntosD)
    Segun resultado Hacer
        "ganado":
            Si local == equipoA Entonces puntosA <- puntosA + 3 FinSi
            Si local == equipoB Entonces puntosB <- puntosB + 3 FinSi
            Si local == equipoC Entonces puntosC <- puntosC + 3 FinSi
            Si local == equipoD Entonces puntosD <- puntosD + 3 FinSi
        "perdido":
            Si visitante == equipoA Entonces puntosA <- puntosA + 3 FinSi
            Si visitante == equipoB Entonces puntosB <- puntosB + 3 FinSi
            Si visitante == equipoC Entonces puntosC <- puntosC + 3 FinSi
            Si visitante == equipoD Entonces puntosD <- puntosD + 3 FinSi
        "empatado":
            Si local == equipoA O visitante == equipoA Entonces puntosA <- puntosA + 1 FinSi
            Si local == equipoB O visitante == equipoB Entonces puntosB <- puntosB + 1 FinSi
            Si local == equipoC O visitante == equipoC Entonces puntosC <- puntosC + 1 FinSi
            Si local == equipoD O visitante == equipoD Entonces puntosD <- puntosD + 1 FinSi
        De Otro Modo:
            Escribir "Resultado no válido."
    FinSegun
FinSubProceso

SubProceso MostrarClasificacion(equipoA, equipoB, equipoC, equipoD, puntosA, puntosB, puntosC, puntosD)
    Escribir ""
    Escribir "================================="
    Escribir "    CLASIFICACIÓN FINAL          "
    Escribir "================================="
    Escribir "Equipo          | Puntos        "
    Escribir "---------------------------------"
    Escribir equipoA, "           | ", puntosA
    Escribir equipoB, "            | ", puntosB
    Escribir equipoC, "           | ", puntosC
    Escribir equipoD, "          | ", puntosD
    Escribir "================================="
FinSubProceso

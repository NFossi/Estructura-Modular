Algoritmo Impresora3
    Definir papel_total Como Entero
    papel_total <- 100
	
    ProcesarImpresion(papel_total)
    MostrarFinal()
FinAlgoritmo

SubProceso ProcesarImpresion(papel_total)
    Definir paginas_a_imprimir Como Entero
	
    Mientras papel_total > 0 Hacer
        MostrarEstado(papel_total)
        paginas_a_imprimir <- LeerPaginas()
        
        Si paginas_a_imprimir <= papel_total Entonces
            papel_total <- papel_total - paginas_a_imprimir
            Escribir "Impresión exitosa. Quedan ", papel_total, " hojas."
        SiNo
            Escribir "Error: No hay suficiente papel. Solo quedan ", papel_total, " hojas."
        FinSi
    FinMientras
FinSubProceso

SubProceso MostrarEstado(papel_total)
    Escribir "---------------------------------"
    Escribir "Hojas disponibles: ", papel_total
FinSubProceso

Funcion paginas <- LeerPaginas
    Escribir "¿Cuántas páginas desea imprimir?"
    Leer paginas
FinFuncion

SubProceso MostrarFinal
    Escribir "---------------------------------"
    Escribir "¡La impresora se ha quedado sin papel!"
FinSubProceso

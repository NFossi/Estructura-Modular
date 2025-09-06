Algoritmo ResultadosExamenes
    Definir resultado, sumaResultados, promedio Como Real
    Definir contadorExamenes Como Entero
    Definir continuar Como Caracter
	
    sumaResultados <- 0
    contadorExamenes <- 0
    continuar <- "si"
	
    Repetir
        resultado <- LeerResultado
        sumaResultados <- sumaResultados + resultado
        contadorExamenes <- contadorExamenes + 1
		
        continuar <- DeseaContinuar
    Hasta Que continuar = "no" O continuar = "No"
	
    MostrarResultados(sumaResultados, contadorExamenes)
FinAlgoritmo

Funcion resultado <- LeerResultado
    Escribir "Ingrese el resultado de un examen:"
    Leer resultado
FinFuncion

Funcion continuar <- DeseaContinuar
    Escribir "¿Desea ingresar otro resultado? (si/no)"
    Leer continuar
FinFuncion

SubProceso MostrarResultados(sumaResultados, contadorExamenes)
    Definir promedio Como Real
    Si (contadorExamenes > 0) Entonces
        promedio <- sumaResultados / contadorExamenes
        Escribir "--- Resultados ---"
        Escribir "El promedio de los ", contadorExamenes, " examenes es: ", promedio
		
        Si (promedio >= 70) Entonces
            Escribir "¡Felicitaciones! Has APROBADO."
        Sino
            Escribir "Lo siento. Has REPROBADO."
        FinSi
    Sino
        Escribir "No se ingresaron resultados de examenes."
    FinSi
	FinSubProceso


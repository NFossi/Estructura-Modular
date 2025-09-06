Algoritmo promedionotas_con_funciones
	
	Definir sumaMateria1, sumaMateria2, sumaMateria3, sumaTotal, promedioFinal Como Real
	
	Escribir "--- CÁLCULO DE PROMEDIO GENERAL ---"
	
	sumaMateria1 <- obtenerSumaPorMateria("1")
	sumaMateria2 <- obtenerSumaPorMateria("2")
	sumaMateria3 <- obtenerSumaPorMateria("3")
	
	sumaTotal <- sumaMateria1 + sumaMateria2 + sumaMateria3
	
	promedioFinal <- calcularPromedioGeneral(sumaTotal, 9)
	
	mostrarPromedio(promedioFinal)
	
FinAlgoritmo

Funcion sumaParcial <- obtenerSumaPorMateria(numMateria)
	Definir n1, n2, n3, sumaParcial Como Real
	Escribir "" 
	Escribir "--- Ingrese las notas de la Materia #", numMateria, " ---"
	Escribir Sin Saltar "Digite la nota 1: "
	Leer n1
	Escribir Sin Saltar "Digite la nota 2: "
	Leer n2
	Escribir Sin Saltar "Digite la nota 3: "
	Leer n3
	sumaParcial <- n1 + n2 + n3
FinFuncion

Funcion promedio <- calcularPromedioGeneral(suma, cantidad)
	Definir promedio Como Real
	promedio <- suma / cantidad
FinFuncion

SubProceso mostrarPromedio(promedioFinal)
	Escribir ""
	Escribir "---------------------------------------------"
	Escribir "El promedio general de las 9 notas es: ", promedioFinal
	Escribir "---------------------------------------------"
FinSubProceso
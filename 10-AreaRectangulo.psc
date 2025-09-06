Funcion resultado = CalcularArea(b Por Valor, h Por Valor)
	Definir resultado Como Real
	resultado <- b * h
FinFuncion

SubProceso PedirDatos(base Por Referencia, altura Por Referencia)
	Escribir "Digite la base del rectángulo:"
	Leer base
	Escribir "Digite la altura del rectángulo:"
	Leer altura
FinSubProceso

SubProceso MostrarResultado(areaDelRectangulo Por Valor)
	Escribir " " 
	Escribir "----------- RESULTADO -----------"
	Escribir "El área del rectángulo es: ", areaDelRectangulo
	Escribir "---------------------------------"
FinSubProceso


Algoritmo AreaRectangulo
	// 1. DEFINIR VARIABLES
	Definir baseDelRectangulo, alturaDelRectangulo, areaFinal Como Real
	
FinAlgoritmo

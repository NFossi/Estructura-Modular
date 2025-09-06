Algoritmo sumanumeros
	
	// Definir variables
	Definir n1, n2, n3, n4, n5, sumaTotal Como Real
	
	Escribir "--- CALCULADORA DE SUMA DE 5 NÚMEROS ---"
	
    n1 <- solicitarNumero("Digite el primer número:")
	n2 <- solicitarNumero("Digite el segundo número:")
	n3 <- solicitarNumero("Digite el tercer número:")
	n4 <- solicitarNumero("Digite el cuarto número:")
	n5 <- solicitarNumero("Digite el quinto número:")
	
	sumaTotal <- calcularSuma(n1, n2, n3, n4, n5)
	
	mostrarResultado(sumaTotal)
	
FinAlgoritmo

Funcion valorIngresado <- solicitarNumero(mensaje)
	Definir valorIngresado Como Real
	Escribir Sin Saltar mensaje, " "
	Leer valorIngresado
FinFuncion

Funcion resultado <- calcularSuma(num1, num2, num3, num4, num5)
	Definir resultado Como Real
	resultado <- num1 + num2 + num3 + num4 + num5
FinFuncion

SubProceso mostrarResultado(valorSuma)
	Escribir ""
	Escribir "El resultado final de la suma es: ", valorSuma
FinSubProceso
Funcion monto = CalcularMontoDescuento(precioOriginal Por Valor, porcentaje Por Valor)
	Definir monto Como Real
	monto <- precioOriginal * (porcentaje / 100)
Fin Funcion

Funcion final = CalcularPrecioFinal(precioOriginal Por Valor, montoDeDescuento Por Valor)
	Definir final Como Real
	final <- precioOriginal - montoDeDescuento
Fin Funcion

SubProceso MostrarResultados(montoDeDescuento Por Valor, precioFinalAPagar Por Valor)
	Escribir " "
	Escribir "---------- RESULTADOS ----------"
	Escribir "El monto del descuento es: ", montoDeDescuento
	Escribir "El precio final a pagar es: ", precioFinalAPagar
	Escribir "--------------------------------"
FinSubProceso

Algoritmo DescuentoDePrenda
	//  DEFINIR VARIABLES
	Definir precio, porcentaje, montoDescuento, precioFinal Como Real
	

	Escribir "Ingrese el precio original de la prenda:"
	Leer precio
	
	Escribir "Ingrese el porcentaje de descuento (ej: 15):"
	Leer porcentaje
	
FinAlgoritmo

Algoritmo facturaiva
	
	// Definir variables y constantes
	Definir precioUnitario, cantidad, subtotal, montoIva, totalFinal Como Real
	Definir PORCENTAJE_IVA Como Real
	PORCENTAJE_IVA <- 0.15 
	
	Escribir "--- SISTEMA DE FACTURACIÓN ---"
	Escribir Sin Saltar "Ingrese el precio unitario del producto: "
	Leer precioUnitario
	Escribir Sin Saltar "Ingrese la cantidad de productos: "
	Leer cantidad
	
	subtotal <- calcularSubtotal(precioUnitario, cantidad)
	
	montoIva <- calcularImpuesto(subtotal, PORCENTAJE_IVA)
	
	totalFinal <- subtotal + montoIva
	
	mostrarFactura(subtotal, montoIva, totalFinal)
	
FinAlgoritmo

Funcion resultado <- calcularSubtotal(precio, cant)
	Definir resultado Como Real
	resultado <- precio * cant
FinFuncion

Funcion impuesto <- calcularImpuesto(montoBase, porcentaje)
	Definir impuesto Como Real
	impuesto <- montoBase * porcentaje
FinFuncion

SubProceso mostrarFactura(sub, iva, total)
	Escribir "" 
	Escribir "------ DESGLOSE DE LA FACTURA ------"
	Escribir "   Subtotal sin IVA: ", sub
	Escribir "   Monto IVA (15%):  ", iva
	Escribir "------------------------------------"
	Escribir "   TOTAL A PAGAR:    ", total
FinSubProceso

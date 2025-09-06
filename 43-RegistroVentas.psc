Algoritmo RegistroVentas
    Definir producto, resumenVentas, continuar Como Caracter
    Definir precio, montoTotal Como Real
	
    montoTotal <- 0
    resumenVentas <- ""
    continuar <- "s"
	
    Repetir
        producto <- LeerProducto()
        precio <- LeerPrecio()
        
        montoTotal <- montoTotal + precio
        resumenVentas <- RegistrarVenta(producto, precio, resumenVentas)
		
        continuar <- DeseaContinuar()
    Hasta Que continuar = "n" O continuar = "N"
	
    MostrarResumen(resumenVentas, montoTotal)
FinAlgoritmo

Funcion producto <- LeerProducto
    Escribir "Ingrese el nombre del producto:"
    Leer producto
FinFuncion

Funcion precio <- LeerPrecio
    Escribir "Ingrese el precio del producto:"
    Leer precio
FinFuncion

Funcion resumenVentas <- RegistrarVenta(producto, precio, resumenVentas)
    resumenVentas <- resumenVentas + producto + " ($" + ConvertirATexto(precio) + ") "
FinFuncion

Funcion continuar <- DeseaContinuar
    Escribir "¿Desea registrar otra venta? (s/n)"
    Leer continuar
FinFuncion

SubProceso MostrarResumen(resumenVentas, montoTotal)
    Escribir "--- Resumen de Ventas ---"
    Escribir "Productos vendidos: ", resumenVentas
    Escribir "Monto total de las ventas: $", montoTotal
FinSubProceso

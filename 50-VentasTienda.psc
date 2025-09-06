Proceso VentasTienda
    Definir producto Como Cadena
    Definir precio, cantidad, subtotal, total Como Real
    Definir listaProductos Como Cadena
    Definir opcixn Como Caracter
	
    total <- 0
    listaProductos <- ""
	
    Repetir
        producto <- LeerProducto()
        precio <- LeerPrecio()
        cantidad <- LeerCantidad()
		
        subtotal <- CalcularSubtotal(precio, cantidad)
        total <- total + subtotal
		
        listaProductos <- listaProductos + producto + " x" + ConvertirATexto(cantidad) + " ($" + ConvertirATexto(subtotal) + ")\n"
		
        opcixn <- PreguntarContinuar
    Hasta Que opcixn = "N" o opcixn = "n"
	
    MostrarResumen(listaProductos, total)
FinProceso

Funcion producto <- LeerProducto
    Escribir "Ingrese el nombre del producto: "
    Leer producto
FinFuncion

Funcion precio <- LeerPrecio
    Escribir "Ingrese el precio del producto: "
    Leer precio
FinFuncion

Funcion cantidad <- LeerCantidad
    Escribir "Ingrese la cantidad vendida: "
    Leer cantidad
FinFuncion

Funcion subtotal <- CalcularSubtotal(precio, cantidad)
    subtotal <- precio * cantidad
FinFuncion

Funcion opcion <- PreguntarContinuar
    Escribir "¿Desea registrar otra venta? (S/N): "
    Leer opcion
FinFuncion

SubProceso MostrarResumen(listaProductos, total)
    Escribir ""
    Escribir "===== RESUMEN DE VENTAS ====="
    Escribir listaProductos
    Escribir "TOTAL DE VENTAS: $", total
FinSubProceso


Algoritmo TiendaOnline
    Definir costo_total Como Real
    Definir respuesta Como Caracter
	
    costo_total <- 0
    respuesta <- "si"
	
    costo_total <- ProcesarCompra
    MostrarTotal(costo_total)
FinAlgoritmo

Funcion total <- ProcesarCompra
    Definir precio, cantidad, subtotal, acumulado Como Real
    Definir resp Como Caracter
	
    acumulado <- 0
    resp <- "si"
	
    Mientras resp = "si" O resp = "SI" Hacer
        precio <- LeerPrecio()
        cantidad <- LeerCantidad()
        subtotal <- CalcularSubtotal(precio, cantidad)
        acumulado <- acumulado + subtotal
        Escribir "Subtotal: ", subtotal
        Escribir "Total acumulado: ", acumulado
        Escribir "¿Desea agregar otro producto? (si/no)"
        Leer resp
    FinMientras
	
    total <- acumulado
FinFuncion

Funcion precio <- LeerPrecio
    Escribir "Ingrese el precio del producto:"
    Leer precio
FinFuncion

Funcion cantidad <- LeerCantidad
    Escribir "Ingrese la cantidad que desea comprar:"
    Leer cantidad
FinFuncion

Funcion subtotal <- CalcularSubtotal(precio, cantidad)
    subtotal <- precio * cantidad
FinFuncion

SubProceso MostrarTotal(costo_total)
    Escribir "---------------------------------"
    Escribir "El costo total de su compra es: ", costo_total
    Escribir "¡Gracias por su compra!"
FinSubProceso


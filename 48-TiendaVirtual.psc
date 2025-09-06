Proceso TiendaVirtual
    Definir producto Como Cadena
    Definir precio, total Como Real
    Definir listaProductos Como Cadena
    Definir opcixn Como Caracter
	
    total <- 0
    listaProductos <- ""
	
    Repetir
        producto <- LeerProducto()
        precio <- LeerPrecio()
        
        total <- total + precio
        listaProductos <- listaProductos + producto + " ($" + ConvertirATexto(precio) + ")\n"
        
        opcixn <- PreguntarContinuar()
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

Funcion opcixn <- PreguntarContinuar
    Escribir "¿Desea agregar otro producto? (S/N): "
    Leer opcixn
FinFuncion

SubProceso MostrarResumen(listaProductos, total)
    Escribir ""
    Escribir "===== RESUMEN DE COMPRA ====="
    Escribir "Productos agregados: "
    Escribir listaProductos
    Escribir "Total a pagar: $", total
FinSubProceso

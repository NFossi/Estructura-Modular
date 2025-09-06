Algoritmo Factura
    Definir Nom_cliente, Producto, Estudiante, tipoCliente Como Caracter
    Definir Cantidad, PrecioUni Como Entero
    Definir subtotal, impuesto, total Como Real
    Definir esEstudiante Como Logico
	
    LeerDatos(Nom_cliente, Producto, Cantidad, PrecioUni, Estudiante)
    tipoCliente <- DeterminarTipoCliente(Cantidad)
    esEstudiante <- (Estudiante = "si")
    subtotal <- CalcularSubtotal(Cantidad, PrecioUni)
    impuesto <- CalcularImpuesto(subtotal, esEstudiante)
    total <- subtotal + impuesto
    MostrarFactura(Nom_cliente, tipoCliente, Producto, Cantidad, PrecioUni, subtotal, impuesto, total)
FinAlgoritmo

SubProceso LeerDatos(Nom_cliente, Producto, Cantidad, PrecioUni, Estudiante)
    Escribir "Ingrese el nombre del cliente"
    Leer Nom_cliente
    Escribir "Ingrese el nombre del producto"
    Leer Producto
    Escribir "Ingrese la cantidad de productos"
    Leer Cantidad
    Escribir "Ingrese el precio unitario"
    Leer PrecioUni
    Escribir "¿El cliente es estudiante? (si/no):"
    Leer Estudiante
FinSubProceso

Funcion tipoCliente <- DeterminarTipoCliente(cantidad)
    Si cantidad > 20 Entonces
        tipoCliente <- "Venta mayorista"
    SiNo
        tipoCliente <- "Venta minorista"
    FinSi
FinFuncion

Funcion subtotal <- CalcularSubtotal(cantidad, precio)
    subtotal <- cantidad * precio
FinFuncion

Funcion impuesto <- CalcularImpuesto(subtotal, esEstudiante)
    Si esEstudiante Entonces
        impuesto <- subtotal * 0.05
    SiNo
        impuesto <- subtotal * 0.13
    FinSi
FinFuncion

SubProceso MostrarFactura(Nom_cliente, tipoCliente, Producto, Cantidad, PrecioUni, subtotal, impuesto, total)
    Escribir "----- FACTURA -----"
    Escribir "Cliente: ", Nom_cliente
    Escribir "Tipo de cliente: ", tipoCliente
    Escribir "Producto: ", Producto
    Escribir "Cantidad: ", Cantidad
    Escribir "Precio unitario: $", PrecioUni
    Escribir "Subtotal: $", subtotal
    Escribir "Impuesto: $", impuesto
    Escribir "TOTAL A PAGAR: $", total
FinSubProceso


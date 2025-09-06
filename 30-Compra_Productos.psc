Algoritmo Compra_Productos
    //definir
    Definir TipoProducto Como Caracter
    Definir CantidadUnidades Como Entero
    Definir CostoSinDescuento, MontoDescuento, CostoFinal Como Real
	
    LeerDatos(TipoProducto, CantidadUnidades)
	
    Si CantidadUnidades <= 0 Entonces
        Escribir "Error: La cantidad de unidades debe ser un número positivo."
    Sino
        CalcularCostos(TipoProducto, CantidadUnidades, CostoSinDescuento, MontoDescuento, CostoFinal)
        Si (TipoProducto = "A") O (TipoProducto = "V") O (TipoProducto = "E") Entonces
            MostrarResumen(CostoSinDescuento, MontoDescuento, CostoFinal)
        FinSi
    FinSi
FinAlgoritmo

SubProceso LeerDatos(tipo, cantidad)
    Escribir "Ingrese el tipo de producto (A, V o E):"
    Leer tipo
    Escribir "Ingrese la cantidad de unidades:"
    Leer cantidad
FinSubProceso

SubProceso CalcularCostos(tipo, cantidad, costo, desc, total)
    Definir precio, descuento Como Real
    Segun tipo Hacer
        "A":
            precio <- 10000
            descuento <- 0.10
        "V":
            precio <- 25000
            descuento <- 0.05
        "E":
            precio <- 50000
            descuento <- 0
        De Otro Modo:
            Escribir "Error: Tipo de producto no válido. Las opciones son A, V o E."
            precio <- 0
            descuento <- 0
    FinSegun
	
    costo <- precio * cantidad
    desc <- costo * descuento
    total <- costo - desc
FinSubProceso

SubProceso MostrarResumen(costo, desc, total)
    Escribir "--- Resumen de la Compra ---"
    Escribir "Costo sin descuento: $", costo
    Escribir "Descuento aplicado: $", desc
    Escribir "Costo total con descuento: $", total
FinSubProceso

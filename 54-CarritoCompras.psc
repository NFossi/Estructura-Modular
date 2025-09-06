Algoritmo CarritoCompras
    Definir nombre_prod1, nombre_prod2, nombre_prod3, nombre_prod4 Como Caracter
    Definir precio_prod1, precio_prod2, precio_prod3, precio_prod4 Como Real
    Definir carrito_cant1, carrito_cant2, carrito_cant3, carrito_cant4 Como Entero
    Definir opcion_menu, cantidad_a_comprar Como Entero
    Definir total_carrito, iva, total_con_iva, total_final, descuento Como Real
    Definir continuar_compra Como Caracter
	
    // Registro de productos
    nombre_prod1 <- LeerTexto("Ingrese el nombre del producto 1:")
    precio_prod1 <- LeerNumero("Ingrese el precio de " + nombre_prod1 + ":")
    carrito_cant1 <- 0
	
    nombre_prod2 <- LeerTexto("Ingrese el nombre del producto 2:")
    precio_prod2 <- LeerNumero("Ingrese el precio de " + nombre_prod2 + ":")
    carrito_cant2 <- 0
	
    nombre_prod3 <- LeerTexto("Ingrese el nombre del producto 3:")
    precio_prod3 <- LeerNumero("Ingrese el precio de " + nombre_prod3 + ":")
    carrito_cant3 <- 0
	
    nombre_prod4 <- LeerTexto("Ingrese el nombre del producto 4:")
    precio_prod4 <- LeerNumero("Ingrese el precio de " + nombre_prod4 + ":")
    carrito_cant4 <- 0
	
    continuar_compra <- "s"
    Mientras continuar_compra = "s" O continuar_compra = "S" Hacer
        total_carrito <- 0
        
        MostrarProductos(nombre_prod1, precio_prod1, nombre_prod2, precio_prod2, nombre_prod3, precio_prod3, nombre_prod4, precio_prod4)
        
        Escribir "Ingrese el número del producto que desea agregar (1-4) o 0 para finalizar la selección:"
        Leer opcion_menu
		
        Mientras opcion_menu <> 0 Hacer
            Segun opcion_menu Hacer
                1:
                    carrito_cant1 <- carrito_cant1 + LeerCantidad(nombre_prod1)
                2:
                    carrito_cant2 <- carrito_cant2 + LeerCantidad(nombre_prod2)
                3:
                    carrito_cant3 <- carrito_cant3 + LeerCantidad(nombre_prod3)
                4:
                    carrito_cant4 <- carrito_cant4 + LeerCantidad(nombre_prod4)
                De Otro Modo:
                    Escribir "Opción no válida."
            FinSegun
            
            Escribir "Ingrese otro producto (1-4) o 0 para finalizar la selección:"
            Leer opcion_menu
        FinMientras
		
        // Calcular totales
        total_carrito <- CalcularTotal(precio_prod1, carrito_cant1, precio_prod2, carrito_cant2, precio_prod3, carrito_cant3, precio_prod4, carrito_cant4)
        iva <- total_carrito * 0.19
        total_con_iva <- total_carrito + iva
		
        Escribir ""
        Escribir "--- Resumen de la compra ---"
        Escribir "Subtotal: ", total_carrito
        Escribir "IVA (19%): ", iva
        Escribir "Total con IVA: ", total_con_iva
		
        Escribir ""
        Escribir "--- Seleccione método de pago ---"
        Escribir "1. Efectivo (10% de descuento)"
        Escribir "2. Tarjeta (5% de descuento)"
        Escribir "3. Transferencia (Sin descuento)"
        Leer opcion_menu
		
        total_final <- AplicarDescuento(opcion_menu, total_con_iva)
		
        Escribir "Monto total a pagar: ", total_final
		
        // Reiniciar cantidades
        carrito_cant1 <- 0
        carrito_cant2 <- 0
        carrito_cant3 <- 0
        carrito_cant4 <- 0
		
        Escribir "¿Desea realizar otra compra? (s/n)"
        Leer continuar_compra
    FinMientras
	
    Escribir "¡Gracias por su compra! Vuelva pronto."
FinAlgoritmo


// FUNCIONES Y SUBPROCESOS
Funcion num <- LeerNumero(mensaje)
    Definir num Como Real
    Escribir mensaje
    Leer num
FinFuncion

Funcion txt <- LeerTexto(mensaje)
    Definir txt Como Caracter
    Escribir mensaje
    Leer txt
FinFuncion

SubProceso MostrarProductos(n1, p1, n2, p2, n3, p3, n4, p4)
    Escribir "--- Productos Disponibles ---"
    Escribir "1. ", n1, " - Precio: ", p1
    Escribir "2. ", n2, " - Precio: ", p2
    Escribir "3. ", n3, " - Precio: ", p3
    Escribir "4. ", n4, " - Precio: ", p4
    Escribir ""
FinSubProceso

Funcion cant <- LeerCantidad(nombre)
    Definir cant Como Entero
    Escribir "Ingrese la cantidad que desea comprar de ", nombre, ":"
    Leer cant
    Escribir "¡Producto agregado con éxito!"
FinFuncion

Funcion total <- CalcularTotal(p1, c1, p2, c2, p3, c3, p4, c4)
    total <- (p1 * c1) + (p2 * c2) + (p3 * c3) + (p4 * c4)
FinFuncion

Funcion total_final <- AplicarDescuento(opcixn, total_con_iva)
    Definir descuento Como Real
    total_final <- total_con_iva
    Segun opcixn Hacer
        1:
            descuento <- total_con_iva * 0.10
            total_final <- total_con_iva - descuento
            Escribir "Se aplicó un descuento del 10% por pago en efectivo."
        2:
            descuento <- total_con_iva * 0.05
            total_final <- total_con_iva - descuento
            Escribir "Se aplicó un descuento del 5% por pago con tarjeta."
        3:
            descuento <- 0
            Escribir "No se aplicó ningún descuento."
        De Otro Modo:
            descuento <- 0
            Escribir "Opción inválida. No se aplicó descuento."
    FinSegun
FinFuncion

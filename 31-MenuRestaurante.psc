Algoritmo MenuRestaurante

    Definir precioHamburguesa, precioPizza, precioRefresco, precioAgua Como Real
    Definir eleccionComida, eleccionBebida, metodoPago Como Entero
    Definir costoComida, costoBebida, subtotal, descuento, totalFinal Como Real
	
    precioHamburguesa <- 8.50
    precioPizza <- 10.00
    precioRefresco <- 1.50
    precioAgua <- 1.00
	
    MostrarMenu(precioHamburguesa, precioPizza, precioRefresco, precioAgua)
    LeerOpciones(eleccionComida, eleccionBebida)
    CalcularCostos(eleccionComida, eleccionBebida, precioHamburguesa, precioPizza, precioRefresco, precioAgua, costoComida, costoBebida, subtotal)
    LeerMetodoPago(metodoPago)
    CalcularTotal(subtotal, metodoPago, descuento, totalFinal)
    MostrarRecibo(subtotal, descuento, totalFinal)
FinAlgoritmo

SubProceso MostrarMenu(precioH, precioP, precioR, precioA)
    Escribir "--- ¡Bienvenido a nuestro Restaurante! ---"
    Escribir "--- MENÚ ---"
    Escribir "Comida:"
    Escribir "1. Hamburguesa ..... $", precioH
    Escribir "2. Pizza ........... $", precioP
    Escribir "Bebidas:"
    Escribir "1. Refresco ........ $", precioR
    Escribir "2. Agua ............ $", precioA
    Escribir ""
FinSubProceso

SubProceso LeerOpciones(Comida, Bebida)
    Escribir "Por favor, elija un plato de comida (1 o 2):"
    Leer Comida
    Escribir "Ahora, elija una bebida (1 o 2):"
    Leer Bebida
FinSubProceso

SubProceso CalcularCostos(Comida, Bebida, precioH, precioP, precioR, precioA, costoC, costoB, subtotal)
    Si Comida = 1 Entonces
        costoC <- precioH
    SiNo
        costoC <- precioP
    FinSi
	
    Si Bebida = 1 Entonces
        costoB <- precioR
    SiNo
        costoB <- precioA
    FinSi
	
    subtotal <- costoC + costoB
FinSubProceso

SubProceso LeerMetodoPago(metodo)
    Escribir ""
    Escribir "Seleccione su método de pago:"
    Escribir "1. Efectivo (10% de descuento)"
    Escribir "2. Tarjeta de Crédito (sin descuento)"
    Escribir "3. Cheque (sin descuento)"
    Leer metodo
FinSubProceso

SubProceso CalcularTotal(subtotal, metodo, descuento, total)
    Segun metodo Hacer
        1: descuento <- subtotal * 0.10
        2: descuento <- 0
        3: descuento <- 0
        De Otro Modo:
            Escribir "Método no válido. No se aplicará descuento."
            descuento <- 0
    FinSegun
	
    total <- subtotal - descuento
FinSubProceso

SubProceso MostrarRecibo(subtotal, descuento, total)
    Escribir ""
    Escribir "============= RECIBO ============="
    Escribir "Subtotal: ............. $", subtotal
    Escribir "Descuento aplicado: ... $", descuento
    Escribir "TOTAL A PAGAR: ........ $", total
    Escribir "=================================="
    Escribir "¡Gracias por su compra!"
FinSubProceso


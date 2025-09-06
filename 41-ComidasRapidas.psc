Algoritmo ComidasRapidas
    Definir opcixn Como Entero
    Definir costoTotal Como Real
    Definir continuar Como Caracter
	
    costoTotal <- 0
    continuar <- "si"
	
    Repetir
        MostrarMenu
        opcixn <- LeerOpcion
        costoTotal <- ActualizarCosto(opcixn, costoTotal)
        continuar <- DeseaContinuar()
    Hasta Que continuar = "no" O continuar = "No"
	
    MostrarTotal(costoTotal)
FinAlgoritmo

SubProceso MostrarMenu
    Escribir "--- Menu de Comidas Rapidas ---"
    Escribir "1. Hamburguesa ($25k)"
    Escribir "2. Papas Fritas ($5k)"
    Escribir "3. Coca Cola ($7k)"
    Escribir "-------------------------------"
FinSubProceso

Funcion opcixn <- LeerOpcion
    Escribir "Seleccione una opcion (1, 2 o 3):"
    Leer opcixn
FinFuncion

Funcion costoTotal <- ActualizarCosto(opcixn, costoTotal)
    Segun opcixn Hacer
        1:
            costoTotal <- costoTotal + 25
        2:
            costoTotal <- costoTotal + 5
        3:
            costoTotal <- costoTotal + 7
        De Otro Modo:
            Escribir "Opcion no valida. Por favor, intente de nuevo."
    FinSegun
FinFuncion

Funcion continuar <- DeseaContinuar
    Escribir "¿Desea pedir algo mas? (si/no)"
    Leer continuar
FinFuncion

SubProceso MostrarTotal(costoTotal)
    Escribir ""
    Escribir "--------------------------------"
    Escribir "El costo total de su pedido es: $", costoTotal, "k"
    Escribir "Gracias por su compra, vuelva pronto"
FinSubProceso


Algoritmo CalculadoraInteractiva
    Definir opcion Como Entero
    Definir num1, num2, resultado Como Real
    Definir continuar Como Logico
    
    continuar <- Verdadero
    
    Mientras continuar = Verdadero Hacer
        Escribir "-------------------------------"
        Escribir "      CALCULADORA BÁSICA       "
        Escribir "1. Sumar"
        Escribir "2. Restar"
        Escribir "3. Multiplicar"
        Escribir "4. Dividir"
        Escribir "5. Salir"
        Escribir "-------------------------------"
        Escribir "Seleccione una opción:"
        Leer opcion
		
        Segun opcion Hacer
            1:
                num1 <- LeerNumero("Ingrese el primer número:")
                num2 <- LeerNumero("Ingrese el segundo número:")
                resultado <- Sumar(num1, num2)
				
            2:
                num1 <- LeerNumero("Ingrese el primer número:")
                num2 <- LeerNumero("Ingrese el segundo número:")
                resultado <- Restar(num1, num2)
				
            3:
                num1 <- LeerNumero("Ingrese el primer número:")
                num2 <- LeerNumero("Ingrese el segundo número:")
                resultado <- Multiplicar(num1, num2)
				
            4:
                num1 <- LeerNumero("Ingrese el primer número:")
                num2 <- LeerNumero("Ingrese el segundo número:")
                Si num2 = 0 Entonces
                    Escribir "Error: no se puede dividir entre 0."
                SiNo
                    resultado <- Dividir(num1, num2)
                FinSi
				
            5:
                continuar <- Falso
                Escribir "¡Gracias por usar la calculadora!"
				
            De Otro Modo:
                Escribir "Opción inválida. Intente de nuevo."
        FinSegun
		
        Si opcion >= 1 Y opcion <= 4 Y (opcion <> 4 O num2 <> 0) Entonces
            Escribir "El resultado es: ", resultado
            Si resultado % 2 = 0 Entonces
                Escribir "El número es PAR."
            SiNo
                Escribir "El número es IMPAR."
            FinSi
        FinSi
    FinMientras
FinAlgoritmo


Funcion num <- LeerNumero(mensaje)
    Definir num Como Real
    Escribir mensaje
    Leer num
FinFuncion

Funcion suma <- Sumar(a, b)
    suma <- a + b
FinFuncion

Funcion resta <- Restar(a, b)
    resta <- a - b
FinFuncion

Funcion producto <- Multiplicar(a, b)
    producto <- a * b
FinFuncion

Funcion cociente <- Dividir(a, b)
    cociente <- a / b
FinFuncion

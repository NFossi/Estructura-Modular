Algoritmo Nutricionista
    Definir peso, altura, imc Como Real
    Definir categoria_imc Como Caracter
	
    MostrarBienvenida
    LeerDatos(peso, altura)
    imc <- CalcularIMC(peso, altura)
    categoria_imc <- DeterminarCategoria(imc)
    MostrarResultados(imc, categoria_imc)
FinAlgoritmo

SubProceso MostrarBienvenida
    Escribir "------ ASISTENTE DE CÁLCULO DE IMC ------"
    Escribir "Este programa le ayudará a calcular su Índice de Masa Corporal (IMC)."
    Escribir "Por favor, ingrese los siguientes datos:"
FinSubProceso

SubProceso LeerDatos(peso, altura)
    Escribir "Su peso en kilogramos (ej: 70.5 Kg):"
    Leer peso
    Escribir "Su altura en metros (ej: 1.75 M):"
    Leer altura
FinSubProceso

Funcion resultado <- CalcularIMC(peso, altura)
    resultado <- peso / (altura ^ 2)
FinFuncion

Funcion categoria <- DeterminarCategoria(imc)
    Si imc < 18.5 Entonces
        categoria <- "Bajo Peso"
    SiNo
        Si imc >= 18.5 Y imc < 24.9 Entonces
            categoria <- "Peso Normal"
        SiNo
            Si imc >= 25 Y imc < 29.9 Entonces
                categoria <- "Sobrepeso"
            SiNo
                categoria <- "Obesidad"
            FinSi
        FinSi
    FinSi
FinFuncion

SubProceso MostrarResultados(imc, categoria)
    Escribir "" 
    Escribir "------ RESULTADOS ------"
    Escribir "Su Índice de Masa Corporal (IMC) es: ", Trunc(imc * 100) / 100
    Escribir "Categoría según la OMS: ", categoria
    Escribir "------------------------"
FinSubProceso

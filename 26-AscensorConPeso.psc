Algoritmo AscensorConPeso
    Definir Peso, LimitePeso Como Entero
    Definir Piso Como Entero
    Definir Ok Como Logico
    
    LimitePeso <- 90
    
    Peso <- LeerPeso()
    Ok <- VerificarPeso(Peso, LimitePeso)
    
    Si Ok = Verdadero Entonces
        Piso <- SeleccionarPiso()
        Escribir "Llendo al piso seleccionado"
    SiNo
        Escribir "El ascensor está sobrecargado"
    FinSi
FinAlgoritmo

Funcion P <- LeerPeso
    Escribir "Digite su peso (kg):"
    Leer P
FinFuncion

Funcion Ok <- VerificarPeso(P, Limite)
    Si P <= Limite Entonces
        Ok <- Verdadero
    SiNo
        Ok <- Falso
    FinSi
FinFuncion

Funcion Piso <- SeleccionarPiso
    Escribir "¿A qué piso desea ir?"
    Leer Piso
FinFuncion

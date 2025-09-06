Algoritmo CajeroAutomatico
    Definir Retiro, Total, SaldoRestante Como Real
	
    Total <- LeerSaldoInicial()
    Retiro <- LeerMontoRetiro()
	
    Si Retiro <= Total Entonces
        SaldoRestante <- ProcesarRetiro(Total, Retiro)
        MostrarResultado(SaldoRestante)
    SiNo
        Escribir "Error: Fondos insuficientes para realizar el retiro."
    FinSi
FinAlgoritmo

Funcion saldo <- LeerSaldoInicial
    Escribir "Ingrese el dinero de la cuenta:"
    Leer saldo
FinFuncion

Funcion retiro <- LeerMontoRetiro
    Escribir "Cuánto va a retirar:"
    Leer retiro
FinFuncion

Funcion saldoRestante <- ProcesarRetiro(total, retiro)
    saldoRestante <- total - retiro
FinFuncion

SubProceso MostrarResultado(saldoRestante)
    Escribir "Retiro Exitoso"
    Escribir "Saldo de la cuenta: ", saldoRestante
FinSubProceso

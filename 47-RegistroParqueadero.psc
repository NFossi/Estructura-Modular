Proceso RegistroParqueadero
    Definir n, i Como Entero
    Definir placas, horas Como Cadena
    Definir horaIngreso Como Cadena
	
    n <- LeerCantidadVehiculos()
    
    Dimension placas[n]
    Dimension horas[n]
    
    Para i <- 1 Hasta n Con Paso 1 Hacer
        placas[i] <- LeerPlaca(i)
        horas[i] <- LeerHoraIngreso(i)
    FinPara
    
    MostrarResumen(n, placas, horas)
FinProceso

Funcion n <- LeerCantidadVehiculos
    Escribir "Ingrese el número de vehículos que ingresarán al parqueadero: "
    Leer n
FinFuncion

Funcion placa <- LeerPlaca(i)
    Escribir "Ingrese la placa del vehículo ", i, ": "
    Leer placa
FinFuncion

Funcion horaIngreso <- LeerHoraIngreso(i)
    Escribir "Ingrese la hora de ingreso del vehículo ", i, " (formato HH:MM): "
    Leer horaIngreso
FinFuncion

SubProceso MostrarResumen(n, placas, horas)
    Escribir ""
    Escribir "===== Resumen de vehículos registrados ====="
    Para i <- 1 Hasta n Con Paso 1 Hacer
        Escribir "Vehículo ", i, ": Placa = ", placas[i], " | Hora de ingreso = ", horas[i]
    FinPara
FinSubProceso


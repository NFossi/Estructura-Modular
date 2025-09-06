Proceso MonitoreoDeSensores
    Definir numSensores, opcixn, i Como Entero
    Definir temperatura, sumaCelsius, totalFahrenheit Como Real
    Definir sensoresBajos, sensoresAltos, sensoresNormales Como Entero
    Definir datosIngresados Como Logico
	
    datosIngresados <- Falso
    sumaCelsius <- 0
    sensoresBajos <- 0
    sensoresAltos <- 0
    sensoresNormales <- 0
    numSensores <- 0
    
    Repetir
        MostrarMenu()
        Leer opcixn
		
        Segun opcixn Hacer
            1:
                IngresarDatos(numSensores, sumaCelsius, sensoresBajos, sensoresAltos, sensoresNormales, datosIngresados)
            2:
                MostrarResumen(numSensores, sumaCelsius, sensoresBajos, sensoresAltos, sensoresNormales, datosIngresados)
            3:
                ReiniciarSistema(numSensores, sumaCelsius, sensoresBajos, sensoresAltos, sensoresNormales, datosIngresados)
            4:
                Escribir "Cerrando el sistema de monitoreo. ¡Hasta luego!"
            De Otro Modo:
                Escribir "Opción no válida. Intente nuevamente."
        FinSegun
    Hasta Que opcixn = 4
FinProceso


SubProceso MostrarMenu()
    Escribir "************************************"
    Escribir "* SISTEMA DE MONITOREO TÉRMICO *"
    Escribir "************************************"
    Escribir "1. Ingresar datos de los sensores"
    Escribir "2. Mostrar resumen de temperaturas"
    Escribir "3. Reiniciar el sistema"
    Escribir "4. Salir del programa"
    Escribir "************************************"
    Escribir "Seleccione una opción:"
FinSubProceso


SubProceso IngresarDatos(Ref numSensores, Ref sumaCelsius, Ref sensoresBajos, Ref sensoresAltos, Ref sensoresNormales, Ref datosIngresados)
    Definir i, temperatura Como Real
    Escribir "¿Cuántos sensores desea monitorear?"
    Leer numSensores
    
    sumaCelsius <- 0
    sensoresBajos <- 0
    sensoresAltos <- 0
    sensoresNormales <- 0
    
    Para i <- 1 Hasta numSensores Con Paso 1 Hacer
        Repetir
            Escribir "Temperatura del sensor ", i, " (0-100°C):"
            Leer temperatura
            Si temperatura < 0 O temperatura > 100 Entonces
                Escribir "Error: La temperatura debe estar entre 0 y 100. Intente de nuevo."
            FinSi
        Hasta Que temperatura >= 0 Y temperatura <= 100
        
        sumaCelsius <- sumaCelsius + temperatura
        
        Si temperatura < 20 Entonces
            sensoresBajos <- sensoresBajos + 1
        Sino
            Si temperatura > 80 Entonces
                sensoresAltos <- sensoresAltos + 1
            Sino
                sensoresNormales <- sensoresNormales + 1
            FinSi
        FinSi
    FinPara
    datosIngresados <- Verdadero
    Escribir "¡Datos ingresados correctamente!"
FinSubProceso


SubProceso MostrarResumen(numSensores, sumaCelsius, sensoresBajos, sensoresAltos, sensoresNormales, datosIngresados)
    Definir totalFahrenheit Como Real
    Si datosIngresados = Verdadero Entonces
        totalFahrenheit <- (sumaCelsius * 9/5) + 32
        Escribir "--- Resumen del Monitoreo ---"
        Escribir "Sensores monitoreados: ", numSensores
        Escribir "Bajos (<20°C): ", sensoresBajos
        Escribir "Altos (>80°C): ", sensoresAltos
        Escribir "Normales (20-80°C): ", sensoresNormales
        Escribir "Suma total en °C: ", sumaCelsius
        Escribir "Suma total en °F: ", totalFahrenheit
    Sino
        Escribir "Primero debe ingresar datos (opción 1)."
    FinSi
FinSubProceso


SubProceso ReiniciarSistema(Ref numSensores, Ref sumaCelsius, Ref sensoresBajos, Ref sensoresAltos, Ref sensoresNormales, Ref datosIngresados)
    numSensores <- 0
    sumaCelsius <- 0
    sensoresBajos <- 0
    sensoresAltos <- 0
    sensoresNormales <- 0
    datosIngresados <- Falso
    Escribir "Sistema reiniciado correctamente."
FinSubProceso

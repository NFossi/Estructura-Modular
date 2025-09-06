Funcion grados_temperatura <- tempingresada
	Escribir "Porfavor ingrese la temperatura en grados C°:";
	Leer grados_temperatura
	
FinFuncion

Funcion  piso <- ingresado
	Escribir "Ingrese el piso el que se dirige (1-10): ";
	Leer piso_ingresado
	
FinFuncion

SubProceso MoverAscensor(piso_destino)
	Si piso_destino >= 1 y piso_destino <= 10 Entonces
		
		Escribir "ERROR: el número de piso no es válido.";
		
	SiNo
		Escribir "En movimiento...";
		Escribir "Ha llegado al piso: ",piso_ingresado;
	FinSi
FinSubProceso


Algoritmo Ascensor_Definitivo
	Definir piso Como Entero;
	Definir grados_temperatura Como Real
	
	Escribir "ATENCION, EL ASCENSOR NO CUMPLIRA SU FUNCION SI LA TEMPERATURA SUPERA LOS 38 GRADO C°";
	
	grados_temperatura <- tempingresada
	
	si grados_temperatura <= 38 Entonces
		
		piso <- ingresado
		
		MoverAscensor(piso_destino)
		
	SiNo
		Escribir "ATENCION, LA TEMPERATURA NO ES LA ADECUADA";
		Escribir "La temperatura supera la adecuada, el ascensor no cumplira su funcion";
	FinSi
	
	
FinAlgoritmo
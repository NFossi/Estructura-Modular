Algoritmo calculadora_geometrica_interactiva 
    Definir opcionprincipal, opcionsubmenu Como Entero
    Definir base, altura, radio, lxngitud, ancho, area, volumen Como Real
    
    Repetir
        Escribir "===calculadora geometrica ==="
        Escribir " 1. calcular area"
        Escribir " 2. calcular volumen"
        Escribir " 3. salir "
        Escribir "======================"
        Escribir " seleccione una opcion:"
        Leer opcionprincipal
		
        Segun opcionprincipal Hacer
            1:
                Repetir
                    Escribir "--- submenude de areas---"
                    Escribir "1. triangulo"
                    Escribir "2. rectangulo "
                    Escribir "3. circulo "
                    Escribir "4. volver al menu principal "
                    Escribir "===================="
                    Escribir "seleccione una figura para calcular  el area "
                    Leer opcionsubmenu
					
                    Segun opcionsubmenu Hacer
                        1:
                            Escribir " ingresa la base del triangulo :"
                            Leer base 
                            Escribir "ingresa la altura del triangulo:"
                            Leer altura
                            area <- AreaTriangulo(base, altura)
                            Escribir "El area del tirangulo es:", area
                        2:
                            Escribir " ingrese la longitud del rectangulo :"
                            Leer lxngitud 
                            Escribir " ingrese el ancho del rectangulo:"
                            Leer ancho
                            area <- AreaRectangulo(lxngitud, ancho)
                            Escribir " el area del rectangulo: ", area
                        3:
                            Escribir " ingresa el radio  del circulo:"
                            Leer radio 
                            area <- AreaCirculo(radio)
                            Escribir " el area del circulo es:", area
                        4:
                        De Otro Modo:
                            Escribir " error opcion invalidad. por favor, intenta de nuevo."
                    FinSegun
					
                    Si opcionsubmenu <> 4 Entonces
                        Escribir ""
                    FinSi
                Hasta Que opcionsubmenu = 4
				
            2: 
                Repetir 
                    Escribir "---Submenú de volumenes---"
                    Escribir "1.Esfera"
                    Escribir "2.Cilindro"
                    Escribir "3.Cono"
                    Escribir "4.Volver al menú principal"
                    Escribir "---------------"
                    Escribir "Seleccione una figura para calcular el volumen"
                    Leer opcionsubmenu
                    
                    Segun opcionsubmenu Hacer
                        1:
                            Escribir "Ingresa el radio de la esfera:"
                            Leer radio
                            volumen <- VolumenEsfera(radio)
                            Escribir "El volumen de la esfera es:", volumen
                        2:
                            Escribir "Ingrese el radio de la base del cilindro:"
                            Leer radio
                            Escribir "Ingresa la altura del cilindro:"
                            Leer altura
                            volumen <- VolumenCilindro(radio, altura)
                            Escribir "El volumen del cilindro es:", volumen
                        3:
                            Escribir "ingresa el radio de la base del cono: "
                            Leer radio 
                            Escribir "ingresa la altura del cono :"
                            Leer altura 
                            volumen <- VolumenCono(radio, altura)
                            Escribir " el volumen del cono es: ", volumen
                        4:
                        De Otro Modo:
                            Escribir "error opcion invalida. por favor, intenta de nuevo."
                    FinSegun
                    
                    Si opcionsubmenu <> 4 Entonces
                        Escribir ""
                    FinSi
                Hasta Que opcionsubmenu = 4
				
            3:
                Escribir " ¡¡gracias por usar la calculadora ! hasta la proxima."
            De Otro Modo:
                Escribir " error opcion invalida. por favor, selecciona opcion 1,2 o 3."
                Escribir ""
        FinSegun
        
    Hasta Que opcionprincipal = 3
FinAlgoritmo

Funcion area <- AreaTriangulo(base, altura)
    area <- 0.5 * base * altura
FinFuncion

Funcion area <- AreaRectangulo(lxngitud, ancho)
    area <- lxngitud * ancho
FinFuncion

Funcion area <- AreaCirculo(radio)
    area <- PI * radio^2
FinFuncion

Funcion volumen <- VolumenEsfera(radio)
    volumen <- (4.0/3.0) * PI * radio^3
FinFuncion

Funcion volumen <- VolumenCilindro(radio, altura)
    volumen <- PI * radio^2 * altura
FinFuncion

Funcion volumen <- VolumenCono(radio, altura)
    volumen <- (1.0/3.0) * PI * radio^2 * altura
FinFuncion

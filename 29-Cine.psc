Algoritmo Cine
    Definir edad Como Entero
    Definir mensaje Como Caracter
  
    edad <- LeerEdad
    mensaje <- ObtenerRecomendacion(edad)
	
    MostrarRecomendacion(mensaje)
    
FinAlgoritmo

Funcion e <- LeerEdad
    Escribir "Por favor ingrese su edad: "
    Leer e
FinFuncion

Funcion msg <- ObtenerRecomendacion(e)
    Segun e Hacer
        1, 2, 3, 4, 5, 6, 7:
            msg <- "Se recomiendan películas animadas y educativas aptas para todas las edades."
        8, 9, 10, 11, 12, 13, 14, 15, 16, 17:
            msg <- "Se recomiendan películas adecuadas para la familia, animaciones, aventuras y comedias familiares."
			
		18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30:
            msg <- "Se ofrece una variedad de géneros, como acción, drama, comedia y ciencia ficción."
        De Otro Modo:
            msg <- "Se recomiendan películas clásicas y dramas que pueden ser de su interés."
    FinSegun
FinFuncion

Funcion MostrarRecomendacion(msg)
    Escribir msg
FinFuncion


Algoritmo RegistroLibros
    Definir titulo, autor, listaLibros, continuar Como Caracter
    Definir numPaginas Como Entero
	
    listaLibros <- ""
    continuar <- "si"
	
    Repetir
        titulo <- LeerTitulo()
        autor <- LeerAutor()
        numPaginas <- LeerPaginas()
		
        listaLibros <- RegistrarLibro(titulo, autor, numPaginas, listaLibros)
		
        continuar <- DeseaContinuar()
    Hasta Que continuar = "no" O continuar = "No"
	
    MostrarLista(listaLibros)
FinAlgoritmo

Funcion titulo <- LeerTitulo
    Escribir "Ingrese el titulo del libro:"
    Leer titulo
FinFuncion

Funcion autor <- LeerAutor
    Escribir "Ingrese el autor del libro:"
    Leer autor
FinFuncion

Funcion numPaginas <- LeerPaginas
    Escribir "Ingrese el numero de paginas:"
    Leer numPaginas
FinFuncion

Funcion listaLibros <- RegistrarLibro(titulo, autor, numPaginas, listaLibros)
    listaLibros <- listaLibros + "Titulo: " + titulo + ", Autor: " + autor + ", Paginas: " + ConvertirATexto(numPaginas) + " | "
FinFuncion

Funcion continuar <- DeseaContinuar
    Escribir "¿Desea registrar otro libro? (si/no)"
    Leer continuar
FinFuncion

SubProceso MostrarLista(listaLibros)
    Escribir ""
    Escribir "--- Lista de libros registrados ---"
    Escribir listaLibros
FinSubProceso

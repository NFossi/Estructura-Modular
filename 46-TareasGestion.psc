Algoritmo TareasGestion
    Definir descripcion, fechaVencimiento, listaTareas, continuar Como Caracter
    listaTareas <- ""
    continuar <- "s"
	
    Repetir
        descripcion <- LeerDescripcion()
        fechaVencimiento <- LeerFecha()
        listaTareas <- AgregarTarea(listaTareas, descripcion, fechaVencimiento)
        continuar <- DeseaContinuar()
    Hasta Que (continuar = "n" O continuar = "N")
	
    MostrarTareas(listaTareas)
FinAlgoritmo

Funcion descripcion <- LeerDescripcion
    Escribir "Ingrese la descripcion de la tarea:"
    Leer descripcion
FinFuncion

Funcion fechaVencimiento <- LeerFecha
    Escribir "Ingrese la fecha de vencimiento (ej. dd/mm/aaaa):"
    Leer fechaVencimiento
FinFuncion

Funcion listaTareas <- AgregarTarea(listaTareas, descripcion, fechaVencimiento)
    listaTareas <- listaTareas + "Tarea: " + descripcion + ", Vencimiento: " + fechaVencimiento + " | "
FinFuncion

Funcion continuar <- DeseaContinuar
    Escribir "¿Desea agregar otra tarea? (s/n)"
    Leer continuar
FinFuncion

SubProceso MostrarTareas(listaTareas)
    Escribir "--- Lista de Tareas ---"
    Escribir listaTareas
FinSubProceso

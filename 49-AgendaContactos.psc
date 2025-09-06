Proceso AgendaContactos
    Definir nombres, telefonos Como Cadena
    Definir opcixn Como Caracter
    Definir i, totalContactos Como Entero
	
    totalContactos <- 0
    Dimension nombres[100]
    Dimension telefonos[100]
	
    Repetir
        totalContactos <- totalContactos + 1
		
        nombres[totalContactos] <- LeerNombre(totalContactos)
        telefonos[totalContactos] <- LeerTelefono(nombres[totalContactos])
		
        opcixn <- PreguntarContinuar()
    Hasta Que opcixn = "N" o opcixn = "n"
	
    MostrarContactos(totalContactos, nombres, telefonos)
FinProceso

Funcion nombre <- LeerNombre(indice)
    Escribir "Ingrese el nombre del contacto ", indice, ": "
    Leer nombre
FinFuncion

Funcion telefono <- LeerTelefono(nombre)
    Escribir "Ingrese el número de teléfono de ", nombre, ": "
    Leer telefono
FinFuncion

Funcion opcixn <- PreguntarContinuar
    Escribir "¿Desea agregar otro contacto? (S/N): "
    Leer opcixn
FinFuncion

SubProceso MostrarContactos(total, nombres, telefonos)
    Definir i Como Entero
    Escribir ""
    Escribir "===== LISTA DE CONTACTOS ====="
    Para i <- 1 Hasta total Con Paso 1 Hacer
        Escribir "Contacto ", i, ": ", nombres[i], " - Teléfono: ", telefonos[i]
    FinPara
FinSubProceso

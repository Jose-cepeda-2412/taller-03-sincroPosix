###################################################################################################################################
#		Pontificia Universidad Javeriana																						  #
#		Sistemas Operativos																										  #
#		Autores:Santiago Hernandez Morales, Jose Jesus Cepeda Vargas, Karol Dayan Torres Vides,Andres Eudardo Meneses Rincon.	  #
#		Docente: J. Corredor																									  #
#		Descripción: Pemire la automatizacion de la compilacion de los programas												  #
#																																  #
###################################################################################################################################
# se define el compilador que se va a usar (gcc)
GCC = gcc
# se define las banderas que se va a usar
CFLAGS =
RM = -rf
# se define los programa posibles a compilar
PROGRAMAS = consumer concurrenciaPosix posixSincro producer
#compilar todos los programas
ALL: $(PROGRAMAS)
# compila el programa
consumer:
	$(GCC) $@.c -o $@ $(FLAGS) 

concurrenciaPosix:
	$(GCC) modulo$@.c $@.c -o $@ $(FLAGS) 

posixSincro:
	$(GCC) modulo$@.c $@.c -o $@ $(FLAGS) 

producer:
	$(GCC) $@.c -o $@ $(FLAGS) 

# Comando dinamico
%: %.c
	$(GCC) $< -o $@ $(FLAGS)
#limpieza de los programas
clean:
	rm $(RM) $(PROGRAMAS)

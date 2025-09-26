Proceso PiedraPapelTijeras
    Definir jugador, maquina Como Entero
    Definir entrada Como Cadena
    Definir salir Como Logico
    salir <- Falso
	
	//menú de inicio del piedra, papel o tijeras
    Mientras No salir Hacer
        Escribir "===== Piedra, Papel o Tijeras ====="
        Escribir "1. Jugar/Volver a jugar"
        Escribir "2. Salir"
        Leer entrada
		
		//opción 1
        Segun entrada Hacer
            "1":
                // Elegir opción del jugador con validación
                Repetir
                    Escribir "Elige: 0 = Piedra, 1 = Papel, 2 = Tijeras"
                    Leer entrada
					
                    Segun entrada Hacer
                        "0": jugador <- 0
                        "1": jugador <- 1
                        "2": jugador <- 2
                        De Otro Modo:
                            jugador <- -1
                            Escribir "Debes ingresar 0, 1 o 2."
                    FinSegun
                Hasta Que jugador >= 0 Y jugador <= 2
				
                // Mostrar elecciones
                Segun jugador Hacer
                    0: Escribir "Tú elegiste: Piedra"
                    1: Escribir "Tú elegiste: Papel"
                    2: Escribir "Tú elegiste: Tijeras"
                FinSegun
				
                // Opción aleatoria de la máquina
                maquina <- Azar(3)
				
                Segun maquina Hacer
                    0: Escribir "La máquina eligió: Piedra"
                    1: Escribir "La máquina eligió: Papel"
                    2: Escribir "La máquina eligió: Tijeras"
                FinSegun
				
                // Determinar ganador
                Si jugador = maquina Entonces
                    Escribir "Empate!"
                Sino
                    Si (jugador = 0 Y maquina = 2) O (jugador = 1 Y maquina = 0) O (jugador = 2 Y maquina = 1) Entonces
                        Escribir "¡Ganaste!"
                    Sino
                        Escribir "La máquina gana!"
                    FinSi
                FinSi
				
            "2":
                Escribir "Gracias por jugar. ¡Hasta luego!"
                salir <- Verdadero
				
            De Otro Modo:
                Escribir "Opción inválida, intenta de nuevo."
        FinSegun
    FinMientras
FinProceso

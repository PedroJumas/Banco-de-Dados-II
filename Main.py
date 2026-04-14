import mysql.connector
import time 

try:
    conexao = mysql.connector.connect(
        host="localhost",
        user="root",
        password="Pedro123.",
        database="faculdade"
    )

    print("Conectado com sucesso!")

    cursor = conexao.cursor()

    conexao.start_transaction()

    matr = 2
    cod_disc = "CC"
    semestre = "2026.5"
    

    # Verifica aluno
    cursor.execute("SELECT * FROM alunos WHERE Matr = %s FOR UPDATE", (matr,))

    print("Travando registro...")
    time.sleep(10)
    print("Continuando execução...")

    if cursor.fetchone() is None:
     raise Exception("Aluno não existe")

    # Verifica curso
    cursor.execute("SELECT * FROM cursos WHERE Cod = %s FOR UPDATE", (cod_disc,))

    print("Travando registro...")
    time.sleep(10)
    print("Continuando execução...")

    if cursor.fetchone() is None:
        
     raise Exception("Curso não existe")

    # Inserir matrícula
    print(matr, cod_disc, semestre)
    cursor.execute("""
        INSERT INTO matriculas (Matr, Disc, T, Sem)
        VALUES (%s, %s, %s, %s)
    """, (matr, cod_disc, "A", semestre))

    conexao.commit()
    print("Matrícula realizada com sucesso!")

except Exception as e:
    conexao.rollback()
    print("Erro:", e)

finally:
    cursor.close()
    conexao.close()
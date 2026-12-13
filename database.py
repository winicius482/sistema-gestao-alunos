import os
import mysql.connector


def conectar():
    # As credenciais vêm de variáveis de ambiente para não ficarem expostas no código
    conexao = mysql.connector.connect(
        host=os.getenv("DB_HOST", "localhost"),
        user=os.getenv("DB_USER", "root"),
        password=os.getenv("DB_PASSWORD", ""),
        database=os.getenv("DB_NAME", "creche_db")
    )

    return conexao

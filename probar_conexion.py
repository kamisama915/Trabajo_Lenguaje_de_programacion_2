from dotenv import load_dotenv
import pymysql
import os

load_dotenv()

try:
    conexion = pymysql.connect(
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT", 3306)),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASSWORD"),
        database=os.getenv("DB_NAME")
    )

    print("¡Conexión exitosa con Layerbase!")

    cursor = conexion.cursor()
    cursor.execute("SHOW TABLES")

    print("\nTablas disponibles:")
    for tabla in cursor.fetchall():
        print(tabla[0])

    conexion.close()

except Exception as error:
    print("Error de conexión:")
    print(error)
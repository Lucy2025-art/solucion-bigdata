import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine

# 1. Configurar la conexión a tu SQL Server local en Docker
# Usamos las credenciales exactas que configuraste
cadena_conexion = 'mssql+pymssql://sa:SolucionBigData123!@localhost/TiendaOnline'
engine = create_engine(cadena_conexion)

# 2. Definir la consulta para extraer los datos (Análisis exploratorio)
query = """
SELECT 
    c.Nombre + ' ' + c.Apellido AS Cliente,
    p.Nombre AS Producto,
    v.FechaVenta,
    v.Cantidad,
    v.TotalVenta
FROM Ventas v
INNER JOIN Clientes c ON v.ClienteID = c.ClienteID
INNER JOIN Productos p ON v.ProductoID = p.ProductoID;
"""

print("Conectando a la base de datos y extrayendo información...")

# 3. Cargar los datos directamente en un DataFrame de Pandas (Punto 5.1)
df = pd.read_sql(query, engine)

print("\n--- Vista previa de los datos extraídos ---")
print(df)

# 4. Generar reporte y visualización (Punto 5.2)
# Vamos a analizar el patrón de compra calculando el total de ventas por producto
ventas_por_producto = df.groupby('Producto')['TotalVenta'].sum()

print("\n--- Generando visualización de tendencias de ventas ---")

# Configurar el gráfico con Matplotlib
plt.figure(figsize=(8, 5))
ventas_por_producto.plot(kind='bar', color=['#4CAF50', '#2196F3', '#FF9800'])

# Personalizar etiquetas y título
plt.title('Tendencia de Ventas Totales por Producto', fontsize=14, pad=15)
plt.xlabel('Producto', fontsize=12)
plt.ylabel('Ingresos Totales ($)', fontsize=12)
plt.xticks(rotation=0)
plt.grid(axis='y', linestyle='--', alpha=0.7)
plt.tight_layout()

# Mostrar la ventana con el gráfico
plt.show()
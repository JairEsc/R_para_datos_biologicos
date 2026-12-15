# Flujo de la presentacion 01_introduccion_r.qmd
# Paquetes utilizados: readxl (solo para el ejemplo .xlsx)

# Console versus script
2 + 3

# Una operacion guardada en el script
muestra1 <- c(12, 15, 11, 18)
mean(muestra1)

# Objetos
abundancia <- 24
especies <- c("A", "B", "C")

# Operaciones basicas
10 + 5
10 * 2
10 / 4
sqrt(16)
2**3
3%%2

# Vectores
conteos <- c(12, 8, 15, 5)
length(conteos) # longitud
sum(conteos) # suma
mean(conteos) # promedio/media

# Datos tabulares
datos <- data.frame(
  especie = c("A", "B", "C"),
  abundancia = c(12, 8, 15)
)

datos

# Importar datos
datos <- read.csv("inputs/raw/1_Aggregated_Food_Supplies.csv")

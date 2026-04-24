{-
El salario de un trabajador en blanco se calcula aplicando una serie de transformaciones sobre un 
salario básico. Cada transformación recibe un salario y devuelve un nuevo salario modificado.

De cada trabajador se conoce su categoría, que puede ser "A", "B" o cualquier otro valor, y su 
antigüedad expresada en años.

Las reglas de cálculo son las siguientes:
- Bono por antigüedad:
   Si la antigüedad es de hasta 3 años, se suman $50.000 por cada año.
   Si la antigüedad es mayor a 3 años, se suman $150.000 por los primeros 3 años y $10.000 por cada año adicional.
- Bono por categoría:
   Los trabajadores de categoría "A" reciben un adicional de $20.000.
   Los de categoría "B" reciben $10.000.
- Cualquier otra categoría no recibe adicional.
- Aumento fijo:
   Se suman $1.000 al salario.

Se pide:
1. Modelar cada una de estas reglas como funciones que transformen un salario, es decir, funciones de 
   tipo.
2. Definir la función salarioFinal que calcule el salario final aplicando las transformaciones 
   correspondientes mediante composición de funciones. 
3. Utilizar guardas para modelar el bono por antigüedad y pattern matching para el bono por categoría.
   También queremos saber si un trabajador se lo puede ascender, lo cual sucede cuando tiene +3 años de 
   experiencia y su salarioFinal supera un monto a definir.
-}

aumentoFijo :: Float -> Float
aumentoFijo = (+1000)

aumentoPorAntiguedad :: Float -> Float -> Float
aumentoPorAntiguedad antiguedadEnAnios salario
   | antiguedadEnAnios <= 3 = salario + 50000 * antiguedadEnAnios
   | otherwise = salario + 150000 + 10000 * antiguedadEnAnios

adicionalPorCategoria :: Char -> Float -> Float
adicionalPorCategoria 'A' salario = salario + 20000
adicionalPorCategoria 'B' salario = salario + 10000
adicionalPorCategoria _ salario = salario

salarioFinal :: Float -> Char -> Float -> Float
salarioFinal antiguedadEnAnios categoria = aumentoFijo . aumentoPorAntiguedad antiguedadEnAnios . adicionalPorCategoria categoria

puedeAscender :: Float -> Char -> Float -> Float -> Bool
puedeAscender antiguedadEnAnios categoria salario montoADefinir = (antiguedadEnAnios > 3) && (salarioFinal antiguedadEnAnios categoria salario > montoADefinir)
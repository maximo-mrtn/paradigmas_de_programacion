{-
En una plantación de pinos, de cada árbol se conoce la altura expresada en metros. El peso de un pino se
puede calcular a partir de la altura así:
    - 3 kg por cada centímetro hasta 3 metros,
    - 2 kg por cada centímetro arriba de los 3 metros.

Los pinos se usan para llevarlos a una fábrica de muebles, a la que le sirven árboles de entre 400 y
1000 kilos. Un pino fuera de este rango no le sirve a la fábrica.

    1. Definí la función pesoPino, recibe la altura de un pino en metros y devuelve su peso.
    2. Definí la función esPesoUtil, recibe un peso en kg y responde si un pino de ese peso le sirve a 
       la fábrica
    3. Definí la función sirvePino, recibe la altura de un pino y responde si un pino de ese peso le 
       sirve a la fábrica.
-}

pesoPino :: Float -> Float 
pesoPino altura = 300 * min altura 3 + 200 * max 0 (altura - 3)

esPesoUtil :: Float -> Bool
esPesoUtil peso = (peso >= 400) && (peso <= 1000)

sirvePino :: Float -> Bool
sirvePino = esPesoUtil . pesoPino

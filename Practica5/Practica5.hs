module Practica5 where

import Data.Char (toUpper)

{-
Utilidad: Recibe una palabra en minúsculas y la devuelve pero en mayúsculas
Ejemplo: hollerBack "haskell" = "HASKELL"
-}
hollerBack :: String -> String
hollerBack [] = []
hollerBack (x:xs) = toUpper x : hollerBack xs

{-
Utilidad: Recibe un número en sistema decimal y devuelve el número en sistema binario
Ejemplo: decimalBinario 13 = 1101
-}

decimalBinario :: Int -> [Int]
decimalBinario num
    | num < 0 = error "El número debe ser mayor a 0"
    | num == 0 = [0]
    | num == 1 = [1]
    | otherwise = decimalBinario(num `div` 2) ++ [num `mod` 2]

{-
Utilidad: Recibe 2 enteros y devuelve una lista, el primer parámetro indica en elemento a repetir, 
        el segundo parámetro indica las veces que se verá repetido en la lista devuelta
Ejemplo: replica 2 5 =  [2, 2, 2, 2, 2]
-}

replica :: Int -> Int -> [Int]
replica x 0 = []
replica x n = x : replica x (n - 1) 

{-
Utilidad: Recibe 2 parámetros, una lista y un índice. Devuelve el elemento que se encuentra
        en el índice indicado (el índice empieza desde 0)
Ejemplo: recuperaElemento [2, 4, 6] 1 = 4
-}

recuperaElemento :: [elmts] -> Int -> elmts
recuperaElemento [] _ = error "Indice no válido"
recuperaElemento (x:xs) n
  | n < 0     = error "El índice no puede ser negativo"
  | n == 0    = x
  | otherwise = recuperaElemento xs (n - 1)

{-
Utilidad: Recibe 2 parámetros, una lista y un numero n. La función pasa el primer elemento
        de la lista al final de la misma las veces que lo indique n
Ejemplo: rota [1 ,2 ,3 ,4 ,5] 13 = [4 ,5 ,1 ,2 ,3]
-}

rota :: [elmts] -> Int -> [elmts]
rota [] _ = []
rota xs 0 = xs
rota (x:xs) n 
    | n < 0 = error "El número debe ser positivo"
    | otherwise = rota (xs ++ [x]) (n-1)

{-
Utilidad: Recibe un entero. Si el numero es par, entonces lo divide entre 2, si es número es impar
        lo multiplica x 3 y le suma 1. Al final devuelve una lista con todos los números de la sucesión 
Ejemplo: extranio 13 = [13 ,40 ,20 ,10 ,5 ,16 ,8 ,4 ,2 ,1]
-}

extranio :: Int -> [Int]
extranio n
    | n <= 0 = error "El número debe ser mayor a 0"
    | n == 1 = [1]
    | even n == True = n : extranio (n `div` 2)
    | even n == False = n : extranio ((n * 3) + 1)

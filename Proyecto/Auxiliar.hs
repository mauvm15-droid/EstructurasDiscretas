module Auxiliar where 

compara :: String -> [String] -> Bool
compara _ [] = False
compara estacion (x:xs)
    | estacion == x = True
    | otherwise = compara estacion xs

agregar :: String -> [String] -> [String]
agregar estacion lista
    | compara estacion lista = [estacion]
    | otherwise = []
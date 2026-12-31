module Auxiliar where 

compara :: String -> [String] -> [String]
compara estacion [] = []
compara estacion (x:xs)
    | estacion == x = [estacion] ++ compara estacion (xs)
    | otherwise = compara estacion (xs)
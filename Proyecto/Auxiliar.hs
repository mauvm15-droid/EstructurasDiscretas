module Auxiliar where 

import LineasMetrobus 

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)


{-
Utilidad: recibe una estación de metrobús y una línea del mismo. Devuelve True si la estación
        existe dentro de la línea y si no existe, entonces devuelve False
Ejemplos: 
        compara "El Chopo" linea1 = True
        compara "El Chopo" linea3 = False
-}
compara :: String -> [String] -> Bool
compara _ [] = False
compara estacion (x:xs)
    | estacion == x = True
    | otherwise = compara estacion xs


{-
Utilidad: recibe una estación de metrobús y una línea del mismo. Devuelve una lista con un unico
        elemento si la función "compara" devolvio un True, de lo contrario, devuelve una lista vacia (o sea, nada).
        Se encarga de modularizar un poco más las funciones cumpliendo con la función de agregado
Ejemplos: 
        agregar "El Chopo" linea1 = ["El Chopo"]
        agregar "El Chopo" linea5 = []

            Nota: Al ejecutarla por primera vez con el segundo ejemplo no se por que devolvio la lista
                con el elemento dentro en vez de una lista vacia, pero se arreglo con :r en terminal
-}
agregar :: String -> [String] -> [String]
agregar estacion lista
    | compara estacion lista == True = [estacion]
    | otherwise = []


{-
Utilidad: recibe una línea de metrobús y una estación (que es el destino). Devuelve una lista con la 
        estacion destino y todas las estaciones anteriores a esta. En un ejemplo real, primero se manda
        a llamar a la función "trayecto" que hace algo similar, solo que en vez de los elementos anteriores,
        devuelve los elementos posteriores. Por lo que esta funcion trabaja con el "residuo" o cola de 
        lista que devuelve trayecto
Ejemplos: llegaHasta ["Santa Ursula", "Fuentes Brotantes", "Ayuntamiento", "Corregidora", "Villa Olimpica", "Perisur"] "Corregidora"
        = ["Santa Ursula","Fuentes Brotantes","Ayuntamiento","Corregidora"]
-}
llegaHasta :: [String] -> String -> [String]
llegaHasta [] _ = []
llegaHasta (x:xs) destino
    | x /= destino = [x] ++ llegaHasta xs destino
    | otherwise = [x]


{-
Utilidad: recibe un arbol de estaciones y devuelve una lista con todas las estaciones del arbol. Se usa para 
        la función "estacionesComun" ya que es más fácil encontrar elementos iguales en listas
Ejemplos: convertirALista (AB "Manuel Gonzalez" (AB "Buenavista" (AB "El Chopo" Vacio Vacio) Vacio) (AB "Circuito" (AB "San Simon" Vacio Vacio) Vacio))
        = ["Manuel Gonzalez","Buenavista","El Chopo","Circuito","San Simon"]
-}
convertirALista :: Arbol String -> [String]
convertirALista Vacio = []
convertirALista (AB raiz izq der) = [raiz] ++ (convertirALista izq) ++ (convertirALista der)
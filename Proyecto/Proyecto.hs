module Proyecto where

import LineasMetrobus 
import Auxiliar
import Data.Array (listArray)


{-
Utilidad: recibe una linea de metrobús (en este caso representado mediante una lista de Strings) y
         devuelve el número de estaciones que tiene la linea de metrobús
Ejemplo: estacionesLinea linea1 = 46
-}
estacionesLinea :: [String] -> Int
estacionesLinea [] = 0
estacionesLinea (x:xs) = 1 + estacionesLinea (xs)


{-
Utilidad: no recibe ningún parámetro, al mandarla a llamar calcula en automático el total de estaciones
        de las 4 líneas definidas y lo devuelve en forma de un tipo de dato int. Hace uso de la
        función anterior "estacionesLinea"
Ejemplo: totalEstaciones = 170
-}
totalEstaciones :: Int 
totalEstaciones = estacionesLinea linea1 + estacionesLinea linea2 + 
                    estacionesLinea linea3 + estacionesLinea linea5


{-
Utilidad: recibe dos líneas de metrobús (definidas en forma de lista de Strings) y devuelve las estaciones
        de transbordo entre ambas estaciones
Ejemplo: transbordos linea1 linea2 = "Nuevo Leon"
-}
transbordos :: [String] -> [String] -> [String]
transbordos [] _ = []
transbordos (lin1:cola1) lista2 = agregar lin1 lista2 ++ transbordos cola1 lista2


{-
Utilidad: recibe un string con el nombre de una estacion de metrobús y una línea del mismo.
        Devuelve True si la estación existe dentro de la línea y False si no existe

Ejemplos: 
        existeEstacion "Nuevo Leon" linea1 = True
        existeEstacion "Nuevo Leon" linea5 = False
-}
existeEstacion :: String -> [String] -> Bool
existeEstacion estacion linea
    | compara estacion linea == True = True
    | otherwise = False


{-
Utilidad: recibe una estación de metrobús (imaginaria) y una linea, la agrega al final de la línea
        que mandamos como parámetro y devuelve la línea de metrobús con la estación nueva
Ejemplo: 
    agregaEstacion "battleworld" linea1 = 
    ["El Caminero","La Joya","Santa Ursula", ......, "Deportivo 18 de Marzo","Indios Verdes","battleworld"]
-}
agregaEstacion :: String -> [String] -> [String]
agregaEstacion estacionAgg [] = [estacionAgg]
agregaEstacion estacionAgg (x:xs) = x : agregaEstacion estacionAgg xs


{-
Utilidad: recibe una línea del metrobús y dos estaciones de la misma. Devuelve una lista con las estaciones
        que se encuentran entre ambas estaciones. Se apoya de la función auxiliar "llegaHasta"
Ejemplo: trayecto linea1 "El Chopo" "Circuito" = ["El Chopo","Buenavista","Manuel Gonzalez","San Simon","Circuito"]
-}
trayecto :: [String] -> String -> String -> [String]
trayecto [] _ _ = []
trayecto (x:xs) est1 est2
    | x == est1 = x : llegaHasta xs est2
    | x == est2 = x : llegaHasta xs est1
    | otherwise = trayecto xs est1 est2



----- AQUI VA LA FUNCION 7, ESTA DIFICIL :(




{-
Utilidad: recibe un arbol de trayecto y devuelve una lista con las estaciones que se encuentran en las
        hojas del árbol, es decir, los nodos de los extremos y que ya no tienen descendencia

Ejemplo: estacionesTerminales (AB "Manuel Gonzalez" (AB "Buenavista" (AB "El Chopo" Vacio Vacio) Vacio) (AB "Circuito" (AB "San Simon" Vacio Vacio) Vacio)) 
        = ["El Chopo","San Simon"]
-}
estacionesTerminales :: Arbol String -> [String]
estacionesTerminales Vacio = []
estacionesTerminales (AB raiz Vacio Vacio) = [raiz]
estacionesTerminales (AB raiz izq der) = [] ++ estacionesTerminales izq ++ estacionesTerminales der  


{-
Utilidad: recibe dos arboles distintos y devuelve una lista con las estaciones que tienen en común entre ellos
Ejemplo: estacionesComun (AB "Manuel Gonzalez" (AB "Buenavista" (AB "El Chopo" Vacio Vacio) Vacio) (AB "Circuito" (AB "San Simon" Vacio Vacio) Vacio)) (AB "Revolucion" (AB "Buenavista" Vacio Vacio) (AB "La Raza" (AB "Circuito" Vacio Vacio) Vacio))
        = ["Buenavista","Circuito"]
}-}
estacionesComun :: Arbol String -> Arbol String -> [String]
estacionesComun Vacio _ = []
estacionesComun _ Vacio = []
estacionesComun arbol1 arbol2 = transbordos (convertirALista arbol1) (convertirALista arbol2)   


{-
Utilidad: recibe una estación de metrobús y un arbol de tipo String. Devuelve True si la estación se enceuntra
        dentro del arbol y retorna False si no se encuentra dentro
Ejemplos: perteneceTrayecto "Buenavista" (AB "Manuel Gonzalez" (AB "Buenavista" (AB "El Chopo" Vacio Vacio) Vacio) (AB "Circuito" (AB "San Simon" Vacio Vacio) Vacio)) 
        = True

         perteneceTrayecto "Indios Verde" (AB "Manuel Gonzalez" (AB "Buenavista" (AB "El Chopo" Vacio Vacio) Vacio) (AB "Circuito" (AB "San Simon" Vacio Vacio) Vacio)) 
        = False
}-}
perteneceTrayecto :: String -> Arbol String -> Bool
perteneceTrayecto _ Vacio = False
perteneceTrayecto estacion (AB raiz izq der) 
    | estacion == raiz = True
    | perteneceTrayecto estacion izq == True = True
    | perteneceTrayecto estacion der == True = True
    | otherwise = False
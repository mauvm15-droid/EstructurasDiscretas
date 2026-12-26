module Practica6 where

import Auxiliar 

{-
Utilidad: Recibe un árbol como párametro y devuelve el número de nodos vacios que contiene
Ejemplo: nVacios (( AB 4 ( Vacio ) ( AB 3 Vacio Vacio ) ) ) = 3
-}

nVacios :: Arbol a -> Int
nVacios Vacio = 1
nVacios (AB val izq der) = nVacios izq + nVacios der

{-
Utilidad: Recibe un árbol y devuelve el mismo árbol pero volteado,
        o sea, intercambia los hijos derechos e izquierdos entre si
Ejemplo: refleja ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) =
        AB 4 ( AB 3 ( AB 5 Vacio Vacio ) Vacio ) Vacio
-}

refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio
refleja (AB val izq der) = AB val (refleja der) (refleja izq)

{-
Utilidad: Recibe un árbol y devuelve el valor máximo de todos los nodos 
Ejemplo: maximo ( AB 9.0 ( AB 4.0 Vacio ( AB 5.0 Vacio ( AB 6.1 Vacio Vacio )) ) Vacio ) = 9.0

Psdt: Hasta acabarlo me di cuenta que podia hacer uso de la función max que viene en haskell 
    por defecto
-}

maximo :: Ord a => Arbol a -> a
maximo Vacio = error "El arbol esta vacio"
maximo (AB val izq der)
    | maxIzq val izq >= maxDer val der = maxIzq val izq
    | otherwise = maxDer val der

{-
Utilidad: Recibe un árbol y un String con el tipo de orden que quieres para el arbol, devuelve
        una lista con los valores de los nodos ordenados de la forma en que se la pediste
Ejemplo: recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) "InOrden" = [4 ,3 ,5]
-}

recorrido :: Arbol a -> String -> [a]
recorrido Vacio _ = []
recorrido (AB val izq der) "PreOrden" = [val] ++ recorrido izq "PreOrden" ++ recorrido der "PreOrden"
recorrido (AB val izq der) "InOrden" = recorrido izq "InOrden" ++ [val] ++ recorrido der "InOrden"
recorrido (AB val izq der) "PostOrden" = recorrido izq "PostOrden" ++ recorrido der "PostOrden" ++ [val]

{-
Utilidad: Recibe un árbol y devuelve True si el árbol esta balanceado, es decir, la diferencia de
        altura de el hijo derecho e hijo izquierdo es máximo de 1, por el contrario, devuelve False
        si no esta balanceado
Ejemplo: esBalanceado ( AB 1 ( AB 2 Vacio Vacio ) ( AB 3 Vacio Vacio ) ) = True
-}

esBalanceado :: Arbol a -> Bool
esBalanceado Vacio = True
esBalanceado (AB val izq der) 
        | abs (altura (izq) - altura (der)) <=1 && esBalanceado izq && esBalanceado der = True
        | otherwise = False

{-
Utilidad: Recibe una lista y devuelve un arbol binario de búsqueda
Ejemplo: listaArbol [5 ,3 ,7 ,1 ,9] = AB 5 (AB 3 (AB 1 Vacio Vacio) Vacio) (AB 7 Vacio (AB 9 Vacio Vacio))
-}

listaArbol :: Ord a => [a] -> Arbol a
listaArbol [] = Vacio
listaArbol (x:xs) = AB x (menor xs x) (mayor xs x)






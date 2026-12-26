module Auxiliar where 
    
data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)
{-
Utilidad: Recibe un árbol y devuelve el valor máximo de el árbol hijo izquierdo que pasaste como 
        parámetro en la funcion "maximo", se apoya de la función "maxDer" para no dejar nodo
        sin recorrer
Ejemplo: "suponemos el arbol AB 10 (AB 5 Vacio Vacio) (AB 20 Vacio (AB 15 Vacio Vacio))

        maxIzq 10 (AB 5 Vacio Vacio) = 10
-}

maxIzq :: Ord a => a -> Arbol a -> a
maxIzq val Vacio = val
maxIzq val (AB val2 izq der)
    | val >= val2 = maxDer (maxIzq val izq) der
    | otherwise = maxDer (maxIzq val2 izq) der

{-
Utilidad: Recibe un árbol y devuelve el valor máximo de el árbol hijo derecho que pasaste como 
        parámetro en la funcion "maximo", se apoya de la funciión "maxIzq" para no dejar nodo
        sin recorrer
Ejemplo: "suponemos el arbol AB 10 (AB 5 Vacio Vacio) (AB 20 Vacio (AB 15 Vacio Vacio))

        maxDer 10 (AB 20 Vacio (AB 15 Vacio Vacio)) = 20
-}

maxDer :: Ord a => a -> Arbol a -> a
maxDer val Vacio = val
maxDer val (AB val2 izq der)
    | val >= val2 = maxIzq (maxDer val der) izq
    | otherwise = maxIzq (maxDer val2 der) izq


{-
Utilidad: Recibe un árbol y devuelve Int de acuerdo a la altura de el árbol que pasaste como párametro
Ejemplo: altura (AB 1 (AB 2 Vacio Vacio) (AB 3 (AB 4 Vacio Vacio) Vacio)) = 3
-}

altura :: Arbol a -> Int 
altura Vacio = 0
altura (AB val Vacio Vacio) = 1
altura (AB val izq der) = 1 + max (altura izq) (altura der)

{-
Utilidad: Recibe una lista (cola y cabeza por separado) de la fúncion listaArbol, aquí encuentra
        si es menor la cabeza de la lista que recibio como parámetro o la cabeza de la lista 
        nueva que recibio. Al final devuelve un arbol donde el hijo izquierdo es la cabeza de la
        lista nueva solo si esta es menor a la cabeza individual
Ejemplo: "suponemos que x=[5] y xs=[3, 7, 1, 9]"

        menor [3, 7, 1, 9] [5] = AB 3 (menor [7, 1, 9] [3]) Vacio
        Es un ciclo repetitivo pero sigue el mismo patron 
-}

menor :: Ord a => [a] -> a -> Arbol a
menor [] x = Vacio
menor (x:xs) val
        | val > x = AB x (menor xs x) Vacio
        | otherwise = menor xs val 

{-
Utilidad: Recibe una lista (cola y cabeza por separado) de la fúncion listaArbol, aquí encuentra
        si es mayor la cabeza de la lista que recibio como parámetro o la cabeza de la lista 
        nueva que recibio. Al final devuelve un arbol donde el hijo derecho es la cabeza de la
        lista nueva solo si esta es mayor a la cabeza individual
Ejemplo: "suponemos que x=[3] y xs=[7, 1, 9]"

        mayor [7, 1, 9] [3] = AB 7 Vacio (mayor [1, 9] [7])
        Es un ciclo repetitivo pero sigue el mismo patron 
-}

mayor :: Ord a => [a] -> a -> Arbol a
mayor [] x = Vacio
mayor (x:xs) val
        | val < x = AB x Vacio (mayor xs x)
        | otherwise = mayor xs val 
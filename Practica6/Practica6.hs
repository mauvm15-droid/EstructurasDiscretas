module Practica6 where
import GHC.Conc (numCapabilities)

data Arbol a = Vacio | AB a (Arbol a) (Arbol a) 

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


maximo :: Arbol a -> a
maximo (AB val izq der) = 
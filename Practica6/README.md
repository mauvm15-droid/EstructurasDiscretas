## Objetivo
Aprender a manipular recursivamente arboles binarios en haskell, con operaciones
como busqueda, orden, convertir una lista en un arbol, etc. Realizando sus debidas praćtica unitarias para probar su funcionamiento y graficación de arboles mediante mermaid

## Tiempo requerido
8 horas aproximadamente a lo largo de 3 días

## Actividad 1: Representación de Árboles con Mermaid

### Árbol 1
```mermaid
graph TB
    A((5))
    B((7))
    C((3))
    D((VACIO))
    E((9))
    F((6)) 
    G((VACIO))
    H((2))
    I((4))

    A --> B
    A --> C
    B --> D
    B --> E
    C --> H
    C --> I
    E --> F
    E --> G
```
### Árbol 2

```mermaid
graph TB
    A((2))
    B((7))
    C((4))
    D((3))
    E((5))
    F((VACIO)) 
    G((1))

    A --> B
    A --> C
    B --> D
    B --> E
    C --> F
    C --> G
```
### Árbol 3

```mermaid
graph TB
    A((4))
    B((VACIO))
    C((3))
    D((VACIO))
    E((5))

    A --> B
    A --> C
    C --> D
    C --> E
```
### Árbol 4
```mermaid
graph TB
    A((3))
    B((7))
    C((6))
    D((12))
    E((VACIO))
    F((11))
    G((10))

    A --> B
    A --> C
    B --> D
    B --> E
    C --> F
    C --> G
```

### Árbol 5
```mermaid
graph TB
    A((8))
    B((6))
    C((15))
    D((1))
    E((7))
    F((VACIO))
    G((4))
    H((2))

    A --> B
    A --> C
    B --> D
    B --> E
    D --> F
    D --> G
    G --> H
```

## Actividad 6: ¿Qué sucede cuando la lista no está ordenada  y cuando lo está?

Ya que el orden del árbol depende de si el valor de el padre es mayor o menor al del hijo,
si le pasas una lista ordenada de forma ascendente o descendente, el árbol quedara inclinado 
por completo hacia un solo lado, o sea que el árbol no tendrá ni un solo hijo izquierdo o derecho dependiendo el caso, y si la lista no esta ordenada, queda un árbol un poco más balanceado

## Actividad 7

### De acuerdo con el ejemplo de la función foldl o foldr, ¿el árbol resultante es un BST balanceado?

No siempre es el caso, más que nada depende la lista que le mandes como parámetro puede o no puede llegar a estar balanceado, en este caso las funciones foldr y foldl al trabajar de distinta forma, 
aunque sea la misma lista que les mandas, pueden llegar a tener distinta estructura los arboles,
sin embargo no manejan casos para balancear los arboles

### De manera conceptual, ¿cuál sería la idea para que foldr o foldl nos ayude a insertar BST balanceados?

Como el balance depende mas de como es la lista, podemos cambiar el orden en como le pasamos la lista 
a las funciones, podemos pasarle primero una parte de la lista y luego la otra

### ¿Cuáles son las ventajas que tienen las funciones foldl sobre foldr?

Foldl nos deja manejar la lista en el orden en que aparecen los elementos, lo que hace más facil
la manipulación de la lista para ciertos casos y te permite usar un acumulador que se puede usar para operaciones posteriores

### ¿Cuáles son las ventajas que tienen las funciones foldr sobre foldl?

Puede obtener un resultado en expecifico sin necesidad de recorrer toda la lista antes y asi evita evaluar elementos que no necesita
 
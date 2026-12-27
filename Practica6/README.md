## Objetivo
Aprender a manipular recursivamente arboles binarios en haskell, con operaciones
como busqueda, orden, convertir una lista en un arbol, etc. Realizando sus debidas praćtica unitarias para probar su funcionamiento y graficación de arboles mediante mermaid

## Tiempo requerido
7 horas aproximadamente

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
    F((VACIO))
    G((VACIO))

    A --> B
    A --> C
    C --> D
    C --> E
    E --> F
    E --> G
```
### Árbol 4
```mermaid
graph TB
    A((3))
    B((7))
    C((6))
    D((12))
    E((VACIO))
    F((VACIO))
    G((VACIO))
    H((11))
    I((10))
    J((VACIO))
    K((VACIO))
    L((VACIO))
    M((VACIO))

    A --> B
    A --> C
    B --> D
    B --> E
    D --> F
    D --> G
    C --> H
    C --> I
    H --> J
    H --> K
    I --> L
    I --> M
```

### Árbol 4
```mermaid
graph TB
    A((8))
    B((6))
    C((15))
    D((1))
    E((7))
    F((4))
    G((VACIO))
    H((VACIO))
    I((2))
    J((VACIO))
    K((VACIO))
    L((VACIO))
    M((VACIO))
    N((VACIO))
    O((VACIO))

    A --> B
    A --> C
    B --> D
    B --> E
    D --> G
    D --> F
    F --> I
    F --> H
    I --> J
    I --> K
    E --> L
    E --> M
    C --> N
    C --> O
```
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

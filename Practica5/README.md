## OBJETIVO DE LA PRÁCTICA:

La práctica nos ayuda a prácticar la recursión en haskell con ejemplos algo sencillos o que ya habiamos visto en teoría, también nos introduce al uso de ciertas libreriías como es Data.char y su uso con la función "toUpper".
Nos implementa ejercicios sencillos para empezar a usar listas y operaciones con ellas. También nos enseña a hacer pruebas unitarias para probar funciones de forma más rápida

## TIEMPO DEDICADO:

Aproximadamente 5 horas, dividido en 2 días

## ACTIVIDAD 7

### ¿Qué es la Recursión de cola (tail recursion)?

Es un tipo de recursión donde las operaciones no quedan pendientes en la pila como en la recursión normal, mas bien, se hacen al momento dentro de la misma función, siendo que la llamada recursiva a la función es la última acción que realiza, esto para que no haya un desbordamiento por demasiada acumulación de llamadas, lo que hace la recursión de cola sea más eficiente
---

### ¿Cuál es la relación entre las funciones de orden superior `foldr` y `foldl` con este tipo de recursión?

Aunque ambas faciitar ciertas operaciones con listas o cosas plegables en general, foldl correponde a un recursión de cola ya que sigue la definción de este tipo de recursión, usa un acumulador para ir guardando el resultado de la operación que se quiere hacer sin ir dejando pendientes las mismas, por el contrario foldr sigue una recursión normal, lo que hace que primero se llame recursivamente y al final deje las operaciones guardadas en la pila


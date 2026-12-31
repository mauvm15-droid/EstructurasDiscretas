module Proyecto where

import LineasMetrobus 


estacionesLinea :: [String] -> Int
estacionesLinea [] = 0
estacionesLinea (x:xs) = 1 + estacionesLinea (xs)

totalEstaciones :: Int 
totalEstaciones = estacionesLinea linea1 + estacionesLinea linea2 + 
                    estacionesLinea linea3 + estacionesLinea linea5

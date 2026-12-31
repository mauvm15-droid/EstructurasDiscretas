module Proyecto where

import LineasMetrobus 
import Auxiliar


estacionesLinea :: [String] -> Int
estacionesLinea [] = 0
estacionesLinea (x:xs) = 1 + estacionesLinea (xs)



totalEstaciones :: Int 
totalEstaciones = estacionesLinea linea1 + estacionesLinea linea2 + 
                    estacionesLinea linea3 + estacionesLinea linea5



transbordos :: [String] -> [String] -> [String]
transbordos [] _ = []
transbordos (lin1:cola1) lista2 = agregar lin1 lista2 ++ transbordos cola1 lista2


existeEstacion :: String -> [String] -> Bool
existeEstacion estacion linea
    | compara estacion linea == True = True
    | otherwise = False



agregaEstacion :: String -> [String] -> [String]
agregaEstacion estacionAgg [] = [estacionAgg]
agregaEstacion estacionAgg (x:xs) = x : agregaEstacion estacionAgg xs



trayecto :: [String] -> String -> String -> [String]
trayecto [] _ _ = []
trayecto (x:xs) est1 est2
    | x == est1 = x : llegaHasta xs est2
    | x == est2 = x : llegaHasta xs est1
    | otherwise = trayecto xs est1 est2

llegaHasta :: [String] -> String -> [String]
llegaHasta [] _ = []
llegaHasta (x:xs) destino
    | x /= destino = [x] ++ llegaHasta xs destino
    | otherwise    = [x]




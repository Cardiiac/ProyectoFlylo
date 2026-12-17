//
//  Constants.swift
//  ProyectoFlylo
//
//  Created by user301904 on 11/25/26.
//
import Foundation

enum AppConfig {
    static let API_URL = "https://valentinosanchez.alwaysdata.net"
    
    enum Endpoints {
        static let CATEGORIAS = "/categorias.php"
        static let ATRACTIVOS = "/atractivos.php"
        static let GALERIA = "/galeria.php"
        static let MAPA = "/mapa.php"
        static let ESTADISTICAS = "/estadisticas.php"
        static let DESTINOS = "/destino.php"
        static let RUTAS = "/rutas.php"
        static let RUTAS_INSERT = "/rutasinsert.php"
        static let RUTAS_UPDATE = "/rutasupdate.php"
        static let RUTAS_DELETE = "/rutasdelete.php"
    }
}

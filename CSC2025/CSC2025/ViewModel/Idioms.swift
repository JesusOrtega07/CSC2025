//
//  Idioms.swift
//  CSC2025
//
//  Created by Dan Figueroa on 05/10/25.
//

import Foundation

let infoIdiomas: [IdiomStruct] = [
    IdiomStruct(
        idioma: .español,
        nombre: "Español",
        imageName: "bandera_es",
        traducciones: [
            "login": "Iniciar Sesión",
            "register": "Registrarse",
            "email": "Correo",
            "password": "Contraseña",
            "terms": "Acepto términos y condiciones"
        ]
    ),
    IdiomStruct(
        idioma: .ingles,
        nombre: "English",
        imageName: "bandera_en",
        traducciones: [
            "login": "Log In",
            "register": "Sign Up",
            "email": "Email",
            "password": "Password",
            "terms": "I accept terms and conditions"
        ]
    ),
    IdiomStruct(
        idioma: .portugues,
        nombre: "Português",
        imageName: "bandera_pt",
        traducciones: [
            "login": "Entrar",
            "register": "Registrar",
            "email": "Email",
            "password": "Senha",
            "terms": "Aceito os termos e condições"
        ]
    ),
    IdiomStruct(
        idioma: .frances,
        nombre: "Français",
        imageName: "bandera_fr",
        traducciones: [
            "login": "Connexion",
            "register": "S'inscrire",
            "email": "Email",
            "password": "Mot de passe",
            "terms": "J'accepte les termes et conditions"
        ]
    ),
    IdiomStruct(
        idioma: .chinoMandarin,
        nombre: "中文",
        imageName: "bandera_cn",
        traducciones: [
            "login": "登录",
            "register": "注册",
            "email": "电子邮箱",
            "password": "密码",
            "terms": "我接受条款和条件"
        ]
    )
]

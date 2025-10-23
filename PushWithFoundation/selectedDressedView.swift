//
//  selectedDressedView.swift
//  PushWithFoundation
//
//  Created by Filipi Romão on 22/10/25.
//

import SwiftUI

struct selectedDressedView: View {
    
    let foudationManager = FoundationManager()
    var passeioRecebido: PasseioModel
    @State var roupaAdequada: String = ""
    @State var input: String = ""
    
    var body: some View {
        VStack{
            Text("Nome: \(passeioRecebido.name)")
            Button(action:{
                input = "Você é um especialista em roupas e deve sempre escolher o melhor tipo de roupa com base em dois fatores: Tipo de clima: \(passeioRecebido.weatherContent) Tipo de passeio: \(passeioRecebido.descricaoEvento) Sua resposta deve indicar apenas o tipo de roupa recomendado, sem descrição detalhada. Use uma das três categorias abaixo ou uma variação adequada: 👕 Roupas leves (shorts, blusa e sapatos abertos) 🧥 Roupas quentes (calças e casacos) ☔️ Roupas para chuva (sapato fechado, casacos e guarda-chuva) "
                
                Task{
                    try? await foudationManager.generateWeatherMessage(for: input)
                }
            },
            label:{
                Text("Recomendar roupa")
            })
            Text("A roupa é: \(roupaAdequada)")
        }
    }
}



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
        VStack {
            Text("Nome: \(passeioRecebido.name)")
            Button(
                action: {
                    input = """
                        You are a clothing expert.  
                        Your task is to choose the most appropriate type of clothing based on the weather conditions, temperature, and type of outing.

                        Follow the instructions below carefully:  
                        - Hot or sunny days (temperature above 25°C) require light clothing (shorts, light shirts, sandals).  
                        - Mild or cool days (temperature between 15°C and 25°C) or windy weather require warm clothing (jackets, pants, sneakers).  
                        - Cold days (temperature below 15°C) or rainy/humid weather require rain clothing (waterproof jackets, raincoats, closed shoes).

                        Based on the information below, choose only one of the three options.  
                        Do not add explanations, emojis, or extra text — respond only with the exact clothing type.

                        Weather type: \(passeioRecebido.weatherContent)  
                        Temperature: \(passeioRecebido.temperatura)°C  

                        Respond with exactly one of the following options:

                        1. Light clothing (shorts, light shirts, sandals)  
                        2. Warm clothing (jackets, pants, sneakers)  
                        3. Rain clothing (waterproof jackets, raincoats, closed shoes)

                        """

                    Task {
                        try? await foudationManager.generateWeatherMessage(
                            for: input
                        )
                    }
                },
                label: {
                    Text("Recomendar roupa")
                }
            )
            Text("A roupa é: \(roupaAdequada)")
        }
    }
}

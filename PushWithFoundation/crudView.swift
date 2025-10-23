//
//  crudView.swift
//  PushWithFoundation
//
//  Created by Filipi Romão on 21/10/25.
//

import SwiftUI

struct CRUDView: View {
    @StateObject var CRUDvm = CloudKitCRUDViewModel()
    @StateObject var notificationVM = pushNotificationManager()
    
    var body: some View {
        NavigationStack{
            VStack{
                VStack{
                    TextField("Nome do role", text: $CRUDvm.text)
                        .frame(width: 280, height: 40)
                        .background(Color.gray)
                    TextField("Local: ", text: $CRUDvm.local)
                        .frame(width: 280, height: 40)
                        .background(Color.gray)
                    TextField("Temperatura: ",value: $CRUDvm.temperatura, format: .number)
                        .frame(width: 280, height: 40)
                        .background(Color.gray)
                }
                .padding()
                Button(action: {
                    CRUDvm.addItem()
                }, label: {
                    HStack{
                        Text("Adicionar")
                    }
                    .frame(width: 180, height: 40)
                    .background(Color.white)
                    .foregroundStyle(Color.black)
                })
                
                VStack{
                    ForEach(CRUDvm.passeios, id: \.self){ passeio in
                        
                        NavigationLink(destination: selectedDressedView(passeioRecebido: passeio) , label: {
                            Text("Nome: \(passeio.name)")
                        })
                    }
                    Text("Quantidade de passeios \(CRUDvm.passeios.count)")
                }

            }
            .onAppear(){
                notificationVM.requestNotificationPermission()
            }
        }
    }
}


//
//  CloudKitCRUDViewModel.swift
//  PushWithFoundation
//
//  Created by Filipi Romão on 21/10/25.
//


import CloudKit
import Combine
import Foundation

struct PasseioModel: Hashable {
    let name: String
    let record: CKRecord
    let data: Date
    let local: String

    func toCKRecord() -> CKRecord {
        let record = CKRecord(recordType: "Passeio")
        record["name"] = name as CKRecordValue
        record["data"] = data as CKRecordValue
        return record
    }
}

class CloudKitCRUDViewModel: ObservableObject {

    @Published var text: String = ""
    @Published var local: String = ""
    @Published var passeios: [String] = []

    func addItem() {
        let novoPasseio = CKRecord(recordType: "Passeios")
        novoPasseio["name"] = text
        novoPasseio["local"] = local
        let data = Date.now
        novoPasseio["data"] = data

        saveItem(record: novoPasseio)
    }

    func saveItem(record: CKRecord) {
        CKContainer.default().publicCloudDatabase.save(record) {
            returnedRecord,
            returnedError in
            print("record: \(returnedRecord)")

            DispatchQueue.main.async {
                self.text = ""
                self.local = ""
            }
        }
    }

}

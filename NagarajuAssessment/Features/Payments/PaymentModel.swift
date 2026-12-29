//
//  PaymentModel.swift
//  NagarajuAssessment
//
//  Created by Raju on 29/12/26.
//

import Foundation

struct PaymentModel: Codable, Identifiable {
    var id: Int
    var title: String
    var referenceNumber: String
    var dateLabel: String
    var amount: String
    var status: String
    var category: String
}

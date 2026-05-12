//
//  PostalCode.swift
//  Zubear_WatchFinalApp Watch App
//
//  Created by Zubear Nassimi on 2023-12-11.
//  student ID : 991 628 529

import Foundation

//created a new PostalCode file because dont need longitude and latitude. Target Membership not practical here

struct PostalCodeResponse: Codable {
    let places: [PostalCode]
}

struct PostalCode: Codable, Identifiable {
    let id = UUID()
    var postCode: String

    enum CodingKeys: String, CodingKey {
        case postCode = "post code"
    }
}

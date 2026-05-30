//
//  RuntimeClassInfo.swift
//  CocoaRuntimeKit
//
//  Created by Alejandro Beltrán on 5/30/26.
//

import Foundation

struct RuntimeClassInfo: Identifiable, Hashable {
    let id = UUID()
    let className: String
    let superclassName: String?
    let methods: [RuntimeMember]
    let properties: [RuntimeMember]
}

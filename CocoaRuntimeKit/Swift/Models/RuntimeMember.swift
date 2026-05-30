//
//  RuntimeMember.swift
//  CocoaRuntimeKit
//
//  Created by Alejandro Beltrán on 5/30/26.
//

import Foundation

struct RuntimeMember: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let kind: RuntimeMemberKind
}

enum RuntimeMemberKind: String, CaseIterable {
    case method = "Method"
    case property = "Property"
}

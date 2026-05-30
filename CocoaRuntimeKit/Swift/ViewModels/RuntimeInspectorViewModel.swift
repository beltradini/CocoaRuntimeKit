//
//  RuntimeInspectorViewModel.swift
//  CocoaRuntimeKit
//
//  Created by Alejandro Beltrán on 5/30/26.
//

import Foundation
import UIKit

@MainActor
final class RuntimeInspectorViewModel: ObservableObject {
    @Published private(set) var classInfo: RuntimeClassInfo?
    @Published private(set) var selectedClassName: String = "UIViewController"
    
    func inspectUIViewController() {
        inspect(UIViewController.self)
    }
    
    func inspectUIView() {
        inspect(UIView.self)
    }
    
    func inspectUILabel() {
        inspect(UILabel.self)
    }
    
    func inspectUIButton() {
        inspect(UIButton.self)
    }
    
    private func inspect(_ targetClass: AnyClass) {
        let className = RuntimeInspector.className(for: targetClass)
        let superclassName = RuntimeInspector.superclassName(for: targetClass)
        
        let methods = RuntimeInspector
            .methodNames(for: targetClass)
            .map {
                RuntimeMember(name: $0, kind: .method)
            }
            .sorted {
                $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending
            }
        
        let properties = RuntimeInspector
            .propertyNames(for: targetClass)
            .map {
                RuntimeMember(name: $0, kind: .property)
            }
            .sorted {
                $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending
            }
        
        selectedClassName = className
        
        classInfo = RuntimeClassInfo(
            className: className,
            superclassName: superclassName,
            methods: methods,
            properties: properties
        )
    }
}

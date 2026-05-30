# CocoaRuntimeKit

CocoaRuntimeKit is an iOS technical project focused on Objective-C runtime introspection, UIKit architecture, and Swift interoperability.

The project demonstrates how Objective-C legacy components can be inspected, extended, and consumed from modern Swift and SwiftUI codebases.

## Purpose

The goal of CocoaRuntimeKit is to showcase advanced iOS engineering fundamentals beyond standard SwiftUI development.

It focuses on:

- Objective-C fundamentals
- UIKit programmatic architecture
- Objective-C runtime introspection
- Swift and Objective-C interoperability
- ARC-safe memory management
- Clean bridging between legacy and modern Apple codebases

## Features

- Inspect Objective-C classes at runtime
- List methods, properties, protocols, and superclass information
- Use Objective-C services from Swift
- Bridge UIKit view controllers into SwiftUI
- Demonstrate block-based callbacks
- Apply nullability annotations for Swift-friendly Objective-C APIs
- Present runtime metadata in a modern SwiftUI dashboard

## Tech Stack

- Swift
- Objective-C
- SwiftUI
- UIKit
- Foundation
- Objective-C Runtime
- XCTest

## Architecture

CocoaRuntimeKit is organized into three main layers:

```text
Objective-C Core
    ↓
Swift Bridge Layer
    ↓
SwiftUI Presentation Layer

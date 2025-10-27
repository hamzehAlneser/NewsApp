//
//  DI.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

final class DI {
    static let shared = DI()
    private init() {}

    private var factories: [String: () -> Any] = [:]

    func register<T>(_ type: T.Type, factory: @escaping () -> T) {
        let key = String(describing: type)
        factories[key] = factory
    }

    func resolve<T>(_ type: T.Type) -> T {
        let key = String(describing: type)
        guard let factory = factories[key]?() as? T else {
            fatalError("No registered factory for type \(key)")
        }
        return factory
    }
}

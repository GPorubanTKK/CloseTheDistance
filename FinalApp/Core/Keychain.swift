import CoreFoundation
import SwiftUI

enum KeychainError: Error {
    case duplicate, notfound, other(OSStatus)
}

final class KeychainManager {
    static let shared = KeychainManager()
    
    private init() {}
    
    func save(_ cred: Data, name: String) throws {
        var query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: "com.porzac.ctd",
            kSecAttrAccount as String: name,
            kSecValueData as String: cred
        ]
        let status = SecItemAdd(query as CFDictionary, nil)
        if status == errSecDuplicateItem {
            query = [
                kSecClass as String: kSecClassGenericPassword,
                kSecAttrService as String: "com.porzac.ctd",
                kSecAttrAccount as String: "password"
            ]
            let attrs: [String: Any] = [kSecValueData as String: cred]
            let stat = SecItemUpdate(query as CFDictionary, attrs as CFDictionary)
            guard stat == errSecSuccess else {
                throw KeychainError.other(stat)
            }
        }
        guard status == errSecSuccess else {
            throw KeychainError.other(status)
        }
    }
    
    func read(name: String) throws -> Data {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: "com.porzac.ctd",
            kSecAttrAccount as String: name,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        switch status {
            case errSecItemNotFound:
                throw KeychainError.notfound
            case errSecSuccess:
                return item as! Data
            default:
                throw KeychainError.other(status)
        }
    }
}

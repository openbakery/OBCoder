//
//  Decoder.swift
//  OBFoundation
//
//  Created by Rene Pirringer on 18.12.18.
//  Copyright © 2018 Rene Pirringer. All rights reserved.
//

import Foundation

public protocol Decoder {

	typealias DecodeClosure<T> = (Decoder) -> T?

	func decode<T: Encodable>(type: T.Type) -> T?
	func decode<T>(forKey key: Key, closure: DecodeClosure<T>) -> T?
	func decoder(forKey key: Key) -> Decoder?
	func decodeArray<T>(forKey key: Key, closure: DecodeClosure<T>) -> [T]?
	func string(forKey key: Key) -> String?
	func bool(forKey key: Key) -> Bool?
	func integer(forKey key: Key) -> Int?
	func float(forKey key: Key) -> Float?
	func point(forKey key: Key) -> CGPoint?
	func stringArray(forKey key: Key) -> [String]?
	func intArray(forKey key: Key) -> [Int]?

	func string(forKey key: Key, default: String) -> String
	func bool(forKey key: Key, default: Bool) -> Bool
	func integer(forKey key: Key, default: Int) -> Int

	func date(forKey key: Key) -> Date?

	func dictionary(forKey key: Key) -> [String: Any]?

	var keys: [String] { get }
}

extension Decoder {

	public func decode<T>(forKey key: Key, closure: (Decoder) -> T?) -> T? {
		if let decoder = self.decoder(forKey: key) {
			return closure(decoder)
		}
		return nil
	}

	public func decode<T: Encodable>(forKey key: Key, type: T.Type) -> T? {
		if let decoder = self.decoder(forKey: key) {
			return T(decoder: decoder)
		}
		return nil
	}

	public func decodeArray<T: Encodable>(forKey key: Key, type: T.Type) -> [T]? {
		return self.decodeArray(forKey: key) { decoder in
			return T(decoder: decoder)
		}
	}

	public func decoder(forKeyPath path: String...) -> Decoder? {
		return self.decoder(forKeyPath: path)
	}

	public func decoder(forKeyPath keyPath: [String]) -> Decoder? {
		if let key = keyPath.first {
			let result = self.decoder(forKey: key)
			return result?.decoder(forKeyPath: Array(keyPath.dropFirst()))
		}
		return self
	}

	public func string(forKey key: Key, default defaultValue: String) -> String {
		if let result = self.string(forKey: key) {
			return result
		}
		return defaultValue
	}

	public func bool(forKey key: Key, default defaultValue: Bool) -> Bool {
		if let result = self.bool(forKey: key) {
			return result
		}
		return defaultValue
	}

	public func integer(forKey key: Key, default defaultValue: Int) -> Int {
		if let result = self.integer(forKey: key) {
			return result
		}
		return defaultValue
	}

	@available(iOS 10, *)
	public func date(forKey key: Key) -> Date? {
		if let stringValue = string(forKey: key) {
			let formatter = ISO8601DateFormatter()
			return formatter.date(from: stringValue)
		}
		return nil
	}


}

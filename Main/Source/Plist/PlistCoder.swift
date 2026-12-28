//
// Created by René Pirringer on 17.03.21.
// Copyright (c) 2021 Rene Pirringer. All rights reserved.
//

import Foundation

open class PlistCoder: OBCoder.Coder {

	var dictionary = [String: Any]()

	public var xmlString: String? {
		if let data = self.data {
			if let result = String(data: data, encoding: .utf8) {
				return result
			}
		}
		return nil
	}

	public var data: Data? {
		do {
			return try PropertyListSerialization.data(fromPropertyList: dictionary, format: PropertyListSerialization.PropertyListFormat.xml, options: 0)
		} catch {
			// nil is returned when the plist could not be created
		}
		return nil
	}

	public func encode(_ encodable: Encodable) {
		encodable.encode(with: self)
	}

	public func encode(_ string: String, forKey key: Key) {
		dictionary[key.rawValue] = string
	}

	public func encode(_ boolValue: Bool, forKey key: Key) {
		dictionary[key.rawValue] = boolValue
	}

	public func encode(_ number: Int, forKey key: Key) {
		dictionary[key.rawValue] = number
	}

	public func encode(_ number: Float, forKey key: Key) {
		dictionary[key.rawValue] = number
	}

	public func encode(_ point: CGPoint, forKey key: Key) {
		dictionary[key.rawValue] =
			[
				"class": "CGPoint",
				"x": point.x,
				"y": point.y
			] as [String: Any]
	}

	public func encode(_ encodable: Encodable, forKey key: Key) {
		let coder = PlistCoder()
		encodable.encode(with: coder)
		dictionary[key.rawValue] = coder.dictionary
	}

	public func encode(_ array: [String], forKey key: Key) {
		dictionary[key.rawValue] = array
	}

	public func encode(_ array: [Int], forKey key: Key) {
		dictionary[key.rawValue] = array
	}

	public func encode(_ array: [Encodable], forKey key: Key) {
		var dataArray = [Any]()
		for encodable in array {
			let coder = PlistCoder()
			encodable.encode(with: coder)
			dataArray.append(coder.dictionary)
		}
		self.dictionary[key.rawValue] = dataArray
	}

	public func encode(_ dict: [String: Any], forKey key: Key) {
		self.dictionary[key.rawValue] = dict
	}

	public func encode(objects: [AnyObject], forKey key: Key) {
	}

	public func encode(dictionary: [String: Encodable], forKey key: Key) {
		var encodedDictionary = [String: Any]()
		for (key, encodable) in dictionary {
			let coder = PlistCoder()
			encodable.encode(with: coder)
			encodedDictionary[key.rawValue] = coder.dictionary
		}
		self.dictionary[key.rawValue] = encodedDictionary
	}


}

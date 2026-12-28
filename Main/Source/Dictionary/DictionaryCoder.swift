//
//  DictionaryCoder.swift
//  OBFoundation
//
//  Created by Rene Pirringer on 18.12.18.
//  Copyright © 2018 Rene Pirringer. All rights reserved.
//

import Foundation

open class DictionaryCoder: OBCoder.Coder {

	public var dictionary = [String: Any]()

	public init() {
	}

	public func encode(_ encodeable: Encodable) {
		encodeable.encode(with: self)
	}

	public func encode(_ string: String, forKey key: Key) {
		self.dictionary[key.rawValue] = string
	}

	public func encode(_ boolValue: Bool, forKey key: Key) {
		self.dictionary[key.rawValue] = boolValue
	}

	public func encode(_ number: Int, forKey key: Key) {
		self.dictionary[key.rawValue] = number
	}

	public func encode(_ number: Float, forKey key: Key) {
		self.dictionary[key.rawValue] = number
	}

	public func encode(_ point: CGPoint, forKey key: Key) {

		self.dictionary[key.rawValue] = [
			"x": point.x,
			"y": point.y
		]

	}

	public func encode(_ encodeable: Encodable, forKey key: Key) {
		let coder = DictionaryCoder()
		encodeable.encode(with: coder)
		dictionary[key.rawValue] = coder.dictionary
	}

	public func encode(_ array: [String], forKey key: Key) {
		self.dictionary[key.rawValue] = array
	}

	public func encode(_ array: [Int], forKey key: Key) {
		self.dictionary[key.rawValue] = array
	}

	public func encode(_ array: [Encodable], forKey key: Key) {
		var dataArray = [Any]()
		for encodable in array {
			let coder = DictionaryCoder()
			encodable.encode(with: coder)
			dataArray.append(coder.dictionary)
		}
		self.dictionary[key.rawValue] = dataArray
	}

	public func encode(objects: [AnyObject], forKey key: Key) {
	}


	public func encode(dictionary: [String: Encodable], forKey key: Key) {
		var encodedDictionary = [String: Any]()
		for (key, encodable) in dictionary {
			let coder = DictionaryCoder()
			encodable.encode(with: coder)
			encodedDictionary[key.rawValue] = coder.dictionary
		}
		self.dictionary[key.rawValue] = encodedDictionary
	}



}

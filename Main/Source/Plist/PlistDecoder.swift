//
// Created by René Pirringer on 17.03.21.
// Copyright (c) 2021 Rene Pirringer. All rights reserved.
//

import Foundation

open class PlistDecoder: OBCoder.Decoder {
	

	let dictionary: [String: Any]

	public init(data: Data) throws {
			if let dictionary = try PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any] {
				self.dictionary = dictionary
			} else {
				self.dictionary = [:]
			}
	}

	init(dictionary: [String: Any]) {
		self.dictionary = dictionary
	}


	public func integer(forKey key: Key) -> Int? {
		if let value = dictionary[key.rawValue] as? Int {
			return value
		}
		return nil
	}

	public func float(forKey key: Key) -> Float? {
		if let value = dictionary[key.rawValue] as? NSNumber {
			return value.floatValue
		}
		if let value = dictionary[key.rawValue] as? Float {
			return value
		}
		return nil
	}


	public func bool(forKey key: Key) -> Bool? {
		if let value = dictionary[key.rawValue] as? Bool {
			return value
		}
		return nil
	}

	public func string(forKey key: Key) -> String? {
		if let value = dictionary[key.rawValue] as? String {
			return value
		}
		return nil
	}


	public func decode<T>(type: T.Type) -> T? where T: Encodable {
		return T(decoder: self)
	}

	public func decoder(forKey key: Key) -> (any Decoder)? {
		if let value = dictionary[key.rawValue] as? [String: AnyObject] {
			return PlistDecoder(dictionary: value)
		}
		return nil
	}

	public func decodeArray<T>(forKey key: Key, closure: (Decoder) -> T?) -> [T]? {
		if let dataArray = dictionary[key.rawValue] as? [[String : AnyObject]] {
			var resultArray = [T]()
			for dictionary in dataArray {
				let decoder = PlistDecoder(dictionary:dictionary)
				if let object = closure(decoder) {
					resultArray.append(object)
				}
			}
			return resultArray
		}
		return nil
	}

	public func point(forKey key: Key) -> CGPoint? {
		guard let pointDictionary =  self.dictionary[key.rawValue] as? [String: Any] else {
			return nil
		}
		guard let x = pointDictionary["x"] as? NSNumber else {
			return nil
		}
		guard let y = pointDictionary["y"] as? NSNumber else {
			return nil
		}
		return CGPoint(x: x.doubleValue, y: y.doubleValue)
	}

	public func stringArray(forKey key: Key) -> [String]? {
		if let result = self.dictionary[key.rawValue] as? [String] {
			return result
		}
		return nil
	}

	public func intArray(forKey key: Key) -> [Int]? {
		if let result = self.dictionary[key.rawValue] as? [Int] {
			return result
		}
		return nil
	}

	public func dictionary(forKey key: Key) -> [String : Any]? {
		if let result = self.dictionary[key.rawValue] as? [String: Any] {
			return result
		}
		return nil
	}

	public var keys : [String] {
		return Array(dictionary.keys)
	}
}

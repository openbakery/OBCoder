//
//  Key.swift
//  OBCoder
//
//  Created by René Pirringer on 28.12.26.
//

public protocol Key {

	var rawValue: String { get }

}


extension String: Key {
	public var rawValue: String { self }
}

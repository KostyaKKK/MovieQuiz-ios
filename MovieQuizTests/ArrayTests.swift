//
//  ArrayTests.swift
//  MovieQuiz
//
//  Created by Константин Кащеев on 18.08.2026.
//
import XCTest // не забывайте импортировать фреймворк для тестирования
@testable import MovieQuiz // импортируем наше приложение для тестирования

class ArrayTests: XCTestCase {
    func testGetValueInRange() throws {
       let array = [1, 2, 3, 4, 5]
        let value = array[safe: 2]
        XCTAssertNotNil(value)
        XCTAssertEqual(value, 2)
    }
    
    func testGetValueOutOfRange() throws {
        let array = [1, 2, 3, 4, 5]
        let value = array[safe: 20]
        XCTAssertNil(value)
    }
} 

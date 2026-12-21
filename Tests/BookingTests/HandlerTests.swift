import Foundation
import XCTest
import Booking

final class HandlerTests: XCTestCase {
    func testBoundaries() {
        for size in [0,1,8,9] {
            let input = Data("{\"guests\":\(size)}".utf8)
            XCTAssertEqual(handle(input).status, (1...8).contains(size) ? 200 : 422)
            XCTAssertEqual(handle(input), handle(input))
        }
        XCTAssertEqual(handle(Data()).status, 400)
    }
}

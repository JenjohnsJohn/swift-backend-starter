import Booking
import Foundation

let reply = handle(FileHandle.standardInput.readDataToEndOfFile())
print(String(decoding: try JSONEncoder().encode(reply), as: UTF8.self))

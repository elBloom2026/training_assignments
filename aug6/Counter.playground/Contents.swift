import UIKit

enum CounterError: Error {
    case invalidCreation(String)
}

class Counter {
    nonisolated(unsafe) static var objectCounter = 0
    
    init() throws {
        Counter.objectCounter = Counter.objectCounter + 1
        if Counter.objectCounter > 3 {
            throw CounterError.invalidCreation("More than 3 object creation")
        }
    }
}
do {
    let counter = try Counter()
    let counter2 = try Counter()
    let counter3 = try Counter()
    let counter4 = try Counter()
} catch {
    print(error)
}


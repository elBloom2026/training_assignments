// 1.1
let nums = [5, 2, 9, 1, 7]
var sortedNums = nums.sorted { (a: Int, b: Int) -> Bool in a > b}
sortedNums = nums.sorted { a, b in a > b}
sortedNums = nums.sorted { $0 > $1}
sortedNums = nums.sorted(by: >)
print(sortedNums)

// 1.2
func makeMultiplier(by: Int) -> (Int) -> Int {
    return { by * $0 }
}

let multiplyBy2 = makeMultiplier(by: 2)
let multiplyBy3 = makeMultiplier(by: 3)
print(multiplyBy2(5))
print(multiplyBy3(5))

//1.3

var closures: [() -> Void] = []
var i = 0
while i < 3 {
    closures.append({ [i] in
        print(i)
    })
    i += 1
}

for c in closures {
    c()
}

// 1.5
class Timer2 {
var tick: (() -> Void)?
var label = "T1"
func start() { tick = {[weak self] in
    guard let self else {return}
    print(self.label) } }
deinit { print("gone") }
}
var t: Timer2? = Timer2()
t?.start()
t?.tick?()
t = nil // does "gone" print?


// Module 2
struct Order {
let id: Int
let customer: String
let amount: Double
let items: [String]
let isPaid: Bool
}
let orders = [
Order(id: 1, customer: "Asha", amount: 1200, items: ["laptop", "mouse"], isPaid: true),
Order(id: 2, customer: "Ravi", amount: 300, items: ["keyboard"], isPaid: false),
Order(id: 3, customer: "Asha", amount: 850, items: ["monitor"], isPaid: true),
Order(id: 4, customer: "Meena", amount: 45, items: ["cable", "adapter"],isPaid: true),
Order(id: 5, customer: "Ravi", amount: 2400, items: ["desk", "chair"], isPaid: true),
]

// 2.1
print(orders.filter({$0.isPaid}).map(\.amount).reduce(0, +))

// 2.2
print(Set(orders.map(\.customer)).sorted(by: <))

// 2.3
print(orders.reduce(into: [String: Int]()) { dict, order in
    dict[order.customer, default: 0] += 1
})

// 2.4
print(orders.reduce(into: [String: Double]()) { dict, order in
    dict[order.customer, default: 0.0] += order.amount
}.max(by: { $0.value < $1.value})?.key ?? "None")

// 2.5
let input = ["12", "seven", "34", "-5", "9x"]
print(input.compactMap {Int($0)}.filter {$0 > 0}.reduce(0, +))


// Module 3

// 3.1, 3.2
protocol Shape {
    var area: Double { get }
    var name: String { get }
    func description() -> String
}

extension Shape {
    func description() -> String {
        return "Circle has area 12.57"
    }
}

struct Circle: Shape {
    let radius: Double
    let name = "Circle"
    
    var area: Double {
        return 2 * .pi * radius
    }
    
    func description() -> String {
        return "\(name) radius: \(radius) area is: \(area)"
    }
}

struct Rectangle: Shape {
    let width: Double
    let height: Double
    let name = "Rectangle"
    
    var area: Double {
        return width * height
    }
    
    func description() -> String {
        return "\(name) width: \(width) height: \(height) area is: \(area)"
    }
}

struct Triangle: Shape {
    let base: Double
    let height: Double
    let name = "Triangle"
    
    var area: Double {
        return 0.5 * base * height
    }
    
    func description() -> String {
        return "\(name) base: \(base) height: \(height) area is: \(area)"
    }
}

func main() {
    let circle = Circle(radius: 3)
    let rectangle = Rectangle(width: 4, height: 5)
    let triangle = Triangle(base: 3, height: 4)
    let shapes: [any Shape] = [circle, rectangle, triangle]
    var totalArea = 0.0
    for shape in shapes {
        print(shape.description())
        totalArea += shape.area
    }
    print("Total Area: \(totalArea)")
}

//main()

// 3.3
struct Money: Comparable, CustomStringConvertible, Equatable, Hashable {
    let paise: Int
    static func < (l: Money, r: Money) -> Bool { l.paise < r.paise }
    var description: String { "Rs.\(Double(paise) / 100)" }
}
let prices = [Money(paise: 4999), Money(paise: 129), Money(paise: 88000)]
print(prices.sorted()) // [Rs.1.29, Rs.49.99, Rs.880.0]
print(prices.max()!) // Rs.880.0
let pricesDict = [
    prices[0]: 1
]

print(pricesDict[prices[0]] ?? 0)

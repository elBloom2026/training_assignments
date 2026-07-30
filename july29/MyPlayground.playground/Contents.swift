import UIKit

func printRange() {
    for i in 1...100 {
        print(i)
    }
}

func printEvenNum() {
    for i in 1...100 {
        if i % 2 == 0 {
            print(i)
        }
    }
}

func reverseCounting(count: Int) {
    for i in 1...count {
        print(count + 1 - i)
    }
}

func multiplicationTable(num: Int) {
    var header: [Int] = Array(0...num)
    print(header)
    for i in 1...num {
        var row: [Int] = [i]
        for j in 1...num {
            row.append(i * j)
        }
        print(row)
    }
}

func fizzBuzz(num: Int) {
    var result: String = ""
    if num % 3 == 0 || num % 5 == 0 {
        if num % 3 == 0 {
            result = "Fizz"
        }
        if num % 5 == 0 {
            result.append("Buzz")
        }
    }
    else {
        result = "\(num)"
    }
    print(result)
}

func largestElement(array: [Int]) {
    var max: Int = 0
    for i in array {
        if i > max {
            max = i
        }
    }
    print(max)
}

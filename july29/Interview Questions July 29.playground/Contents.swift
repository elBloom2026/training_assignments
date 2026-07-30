import UIKit

// Interview questions

// 1. waht is diff b/w var and let
// var is for mutable values and let is immutable values
// 2. why swift is type safe language, expalin
// because it prevent unexpected behavior
// 3. what are optionals
// that a variable can either be holding some information or nil
// 4. what is optional binding
// to check if that an optinal var is nil or not
// 5. different ways to do optioanl binding
// 5.1 nil coalescing varName ?? "" // giving a default value if its nil
// 5.2. if let _varName = varName { do something}
// 5.3. guard let _varName = varName {return}
// 6. diff b/w if let and guard let and nil coalsing
// if let you will use when you need to do something with the value either if its holding something or not
// guard let is when you want to have an early exit ex: the user not signed in go to sign in
// nil coalescing is when you need a default fallback
// 7. waht is explict vs implict varibale declration
// let stringName: String = "" /you explicit say its String
// let stringName = "" / you implicit that this is a string by the ""
// 8. what are optioanls behind the scene
// its an enum that holds either none = nil or some(wrapped) = the value
// 9. what is enum
// when you have a fixed data that you need to store
// 10  diff b/w assoicated values and raw values
// raw values is when you explicit the data in the enum creation
// associated values is when you have the name of the enums that can hold values in creation with a certain type


 
//  Hands on Questions

// 1. Create an enum that represents the days of the week.
enum Days {
    case sunday
    case monday
    case tuesday
    case wednsday
    case thursday
    case friday
    case saturday
}
// 2. Desing Calander event enum
enum Calander {
    case day(Int)
    case month(Int)
    case year(Int)
}
// 3. fix issue in below code


let price: Double = 499
let tax = 49.5
let total = price + tax


// 4.  Choose the Correct Data Type

//username: String
//age: Int
//aalary: Double
//isLoggedIn: Bool
//rating: Float



struct Employee {
    let id: Int
    let name: String
    let age: Int
    let department: String
    var salary: Double
    let skills: [String]
    let manager: String?
}

var employees = [
    Employee(id: 1,
             name: "John",
             age: 25,
             department: "iOS",
             salary: 75000,
             skills: ["Swift", "UIKit"],
             manager: "David"),

    Employee(id: 2,
             name: "Emma",
             age: 31,
             department: "Android",
             salary: 85000,
             skills: ["Kotlin", "Compose"],
             manager: nil),

    Employee(id: 3,
             name: "Mike",
             age: 29,
             department: "iOS",
             salary: 90000,
             skills: ["SwiftUI", "Combine"],
             manager: "David"),

    Employee(id: 4,
             name: "Sophia",
             age: 35,
             department: "Backend",
             salary: 120000,
             skills: ["Java", "Spring"],
             manager: "Kevin"),

    Employee(id: 5,
             name: "Chris",
             age: 27,
             department: "iOS",
             salary: 80000,
             skills: ["Swift", "CoreData"],
             manager: nil)
]

//1.Get all employee names.
let emplyeeNames = employees.map(\.name)
print(emplyeeNames)

//2.Increase every salary by 10%.
let increasedSalary = employees.map {
    Employee(id: $0.id, name: $0.name, age: $0.age, department: $0.department, salary: $0.salary * 1.1, skills: $0.skills, manager: $0.manager)
}
print(increasedSalary)
let salariesIncresed = employees.map { $0.salary * 1.1 }
print(salariesIncresed)

//3.Find all iOS developers.
let iosDev = employees.filter { $0.department == "iOS" }
print(iosDev.map(\.name))

//4.Find employees older than 30.
let olderThan30 = employees.filter { $0.age > 30 }
print(olderThan30.map(\.name))

//5.Calculate total salary of all employees.
var totalSalaries = employees.reduce(0) { $0 + $1.salary }
print(totalSalaries)
totalSalaries = employees.map(\.salary).reduce(0, +)
print(totalSalaries)

//6.Calculate average salary.
let averageSalary = totalSalaries / Double(employees.count)
print(averageSalary)

//7.Sort employees by salary (highest first).
employees.sort { $0.salary > $1.salary }
print(employees.map(\.name))

let sortedEmployees = employees.sorted { $0.salary > $1.salary }
print(sortedEmployees.map(\.name))

//8.Get all managers.
let managers = Set(employees.compactMap { $0.manager })
print(managers)

//9.Get every skill from every employee.
let allSkills = Set(employees.flatMap(\.skills))
print(allSkills)

//10.Count how many employees work in iOS.
let isIosDev = employees.filter { $0.department == "iOS" }.count
print(isIosDev)

//11.Find the highest-paid employee.
let highestEmployee = sortedEmployees.max { $0.salary < $1.salary }
print(highestEmployee!.name)

class Student {
    let id: Int
    let name: String
    var mark: Float
    
    init(id: Int, name: String, mark: Float) {
        self.id = id
        self.name = name
        self.mark = mark
    }
    
    func printStudent() {
        print("\(id) \(name) \(mark)")
    }
}

class StudentClass {
    var students: [Student]
    
    init(students: [Student]) {
        self.students = students
    }
    
    func addStudent(name: String, mark: Float) {
        let id = students.count + 1
        let student = Student(id: id, name: name, mark: mark)
        self.students.append(student)
    }
    
    //    func displayStudents() {
    //        for student in students {
    //            student.printStudent()
    //        }
    //    }
    
    func searchById(id: Int) -> Student? {
        for student in students {
            if student.id == id {
                return student
            }
        }
        return nil
    }
    
    func updateMark(id: Int, newMark: Float) {
        if let index = students.firstIndex(where: { $0.id == id }) {
            students[index].mark = newMark
        }
    }
    
    func removeStudent(id: Int) {
        students.removeAll(where: { $0.id == id })
    }
    
    func calculateAverageMarks() -> Float {
        return students.map(\.mark).reduce(0, +) / Float(students.count)
    }
    
    func getMaxMark() -> Student? {
        let maxMark = students.max(by: { $0.mark < $1.mark })
        return maxMark
    }
}

class Main {
    let studentClass = StudentClass(students: [])
    var inputIndex = 0
    
    func main() {
        repeat {
            displayMenu()
            if let input = inputReadLine(), let choice = Int(input) {
                switch choice {
                case 1:
                    addStudent()
                case 2:
                    displayStudents()
                case 3:
                    searchStudent()
                case 4:
                    updateMark()
                case 5:
                    removeStudent()
                case 6:
                    avgMarks()
                case 7:
                    topInClass()
                default:
                    return
                }
            } else {
                print("Invalid input. Please enter a valid integer.")
            }
        } while true
        
    }
    
    func inputReadLine() -> String? {
        let inputs = [
            "1",
            "Max",
            "40",
            "1",
            "John",
            "92",
            "1",
            "Marvin",
            "67",
            "1",
            "Lauren",
            "99",
            "1",
            "David",
            "100",
            "2",
            "3",
            "100",
            "3",
            "2",
            "4",
            "3",
            "82",
            "5",
            "0",
            "6",
            "7",
            "2",
            "0"
        ]
        
        let input = inputs[inputIndex]
        inputIndex += 1
        return input
        
    }
    
    func addStudent() {
        print("Enter Student Name: ", terminator: "")
        let name = inputReadLine() ?? ""
        print("Enter Student Mark: ", terminator: "")
        let line = inputReadLine()
        let mark = Float(line ?? "") ?? 0
        studentClass.addStudent(name: name, mark: mark)
    }
    
    func displayStudents() {
        for student in studentClass.students {
            student.printStudent()
        }
    }
    
    func searchStudent() -> Student? {
        print("Enter ID: ", terminator: "")
        let id = Int(inputReadLine() ?? "") ?? -1
        if let student = studentClass.searchById(id: id) {
            student.printStudent()
            return student
        } else {
            print("Student not found")
        }
        return nil
    }
    
    func updateMark() {
        if let student = searchStudent() {
            print("Current mark: \(student.mark)")
            print("Enter new mark: ", terminator: "")
            let mark = Float(inputReadLine() ?? "") ?? 0
            studentClass.updateMark(id: student.id, newMark: mark)
            
        }
    }
    
    func removeStudent() {
        print("Enter Student ID to remove")
        studentClass.removeStudent(id: Int(inputReadLine() ?? "") ?? -1)
    }
    
    func avgMarks() {
        let avgMarks = studentClass.calculateAverageMarks()
        print("Average marks in this class is: \(avgMarks)")
    }
    
    func topInClass() {
        print("Top student in class: ", terminator: "")
        studentClass.getMaxMark()?.printStudent()
    }
    func displayMenu() {
        print("Welcome to Student Managment System")
        print("Please choose from the menu [0-7]")
        print("1. Add Student")
        print("2. Display all students")
        print("3. Search Student")
        print("4. Update mark")
        print("5. Remove a Student")
        print("6. Avg marks")
        print("7. Top in class")
        print("0. Exit")
    }
    
}


let main = Main()
main.main()

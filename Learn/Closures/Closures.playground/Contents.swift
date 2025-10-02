import UIKit

struct Student {
    var name: String
    var testScore: Int
    
}

let students = [
    Student(name: "Alex", testScore: 4),
    Student(name: "Leila", testScore: 6),
    Student(name: "Max", testScore: 10),
    Student(name: "John", testScore: 2),
    Student(name: "Mayla", testScore: 7)
]

var topStudentFilter: (Student) -> Bool = { student in
    return student.testScore > 6
}


func topStudentFilterF(student: Student) -> Bool {
    return student.testScore > 6
}

let topStudents = students.filter { return $0.testScore > 6 }
let studentRanking = students.sorted { $0.testScore > $1.testScore }

//for i in topStudents {
//    print(i.name)
//}
//


let driving = {
    print("I am driving in my car")
}

let driving2 = { (place: String) in
    print("I am going to \(place) in my car")
}

//driving2("London")

func pay(user: String, amount: Int) {
    
}

let payment = { (user: String, amount: Int) in
    
}

let drivingWithReturn = { (place: String) -> String in
    return "I am going to \(place) in my car"
}

let message = drivingWithReturn("London")

let payment2 = { (user: String) in
    print("Paying \(user)")
}

let payment3 = { (user: String) -> Bool in
   print("Paying \(user)")
    return true
}

let payment4 = { () -> Bool in
    print("Paying")
    return true
}



let drivingProccess = {
    print("I am driving")
}

func travel(action: () -> Void) {
    print("I am in the car")
    action()
    print("I arrived")
}

//travel {
//    print("I am driving")
//}

func animate(duration: Double, animations: () -> Void) {
    print("Starting \(duration) sec animation")
    animations()
}

//animate(duration: 3) {
//    print("Image")
//}

func travel2(action: (String) -> Void) {
    print("I am in the car")
    action("London")
    print("I arrived")
}
//
//travel2 { (place: String) in
//    print("I am going to \(place) in my car")
//}

let changeSpeed = { (speed: Int) in
    print("Changing speed to \(speed) kph")
}

func buildCar(name: String, engine: (Int) -> Void) {
    
}


func travel3(action: (String) -> String) {
    print("I am in the car")
   let description = action("London")
    print(description)
    print("I arrived")
}

//travel3 {
//    "I am going to \($0) in my car"
//}

func travel4(action: (String, Int) -> String) {
    print("I am in the car")
   let description = action("London", 77)
    print(description)
    print("I arrived")
}

//travel4 {
//    "I am going to \($0) at \($1) in my car"
//}

func travel5() -> (String) -> Void {
    var counter = 1
    return {
        print("\(counter). I am going to \($0)")
        counter += 1
    }
}
let result = travel5()

result("London")


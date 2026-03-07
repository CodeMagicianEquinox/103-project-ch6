import UIKit

class Dog {
    
    // Attributes
    var name: String
    var breed: String
    var age: Int
    var owner: String
    
    // Initializer
    init(name: String, breed: String, age:Int, owner: String){
        self.name = name
        self.breed = breed
        self.age = age
        self.owner = owner
        
    }
}


// 1. Create a new Dog

let dog1 = Dog(name:"Tito" , breed:"chihuahua", age:5, owner:"Tommy")

// To print
let dogsName: [String] = ["Tito", "Walter", "Rocky"]

//Create a list of objects
let dogs: [Dog] = [
    Dog(name: "Walter", breed: "Mixed", age:7, owner:"Fernanda"),
    Dog(name:"Tito" , breed:"chihuahua", age:5, owner:"Tommy")
    //commas are used to separate elements into an array        ^
]

// print(arrayName[position].value) --> this is how you get positions and values
print(dogsName[1])

print(dogs[1].name)

// the age of the first dog in my dogs array
print(dogs[0].age)

// the breed of the second dog in my dogs array
print(dogs[1].breed)


//Avergae age of dogs in the array
func averageAge(dogs: [Dog]) -> Double { // function receives an array of dogs
    
    var totalAge = 0
    
    for dog in dogs {
     
        totalAge += dog.age // will add and give equal of total dog age
    }
        
        return Double(totalAge) / Double(dogs.count) //
    }
    
    
// Call the function

let result = averageAge(dogs: dogs)

print(result)
    


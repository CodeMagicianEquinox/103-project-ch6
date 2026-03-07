import UIKit

class Pet {
    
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
    
    
    // Method (Behavior)
    
}


// 1. Create a new object (A Pet)
let myPet = Pet(name:"Walter" , breed:"Mixed", age:7 , owner:"Fernanda")
// you access an attribute my using the . and the attribute type like in the below code:
print(myPet.name)


// 2. Changing values - use the below to give the dog a new owner. Assign a new owner like this:
myPet.owner = "Kate"
print(myPet.owner)

import UIKit
// 1. - CREATE/INITIALIZE
var fruitsArray: [String] = ["Apple", "Watermelon", "Tomato", "Cucumber"]
var fruitsSet: Set<String> = ["Apple", "Watermelon", "Tomato", "Cucumber"]
var fruitsDictionary: [String:String] = ["Apple": "Red", "Watermelon": "Green", "Tomato": "Red", "Cucumber": "Green"]

print ("--- CREATE ---")
print("Array:", fruitsArray)
print("Set:", fruitsSet)
print("Dictionary:", fruitsDictionary)

// 2. ADD ELEMENTS
// Array -> Append or Insert
fruitsArray.append("Mango")

// Set -> Insert
fruitsSet.insert("Mango")

// Dictionary -> assign new key-value
fruitsDictionary["GREEN"] = "Mango"

print ("--- ADD ---")
print("Array:", fruitsArray)
print("Set:", fruitsSet)
print("Dictionary:", fruitsDictionary)


// 3. REMOVE
print("\n--- REMOVE ---")
// Array -> remove by position
fruitsArray.remove(at: 0)

//Set -> remove element by name
fruitsSet.remove("Watermelon")

// Dictionary -> remove by key
fruitsDictionary.removeValue(forKey: "Green")

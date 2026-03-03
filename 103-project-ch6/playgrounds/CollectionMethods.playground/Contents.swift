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

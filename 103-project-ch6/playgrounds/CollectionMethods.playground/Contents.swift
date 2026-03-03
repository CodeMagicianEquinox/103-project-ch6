import UIKit
// 1. - CREATE/INITIALIZE
var fruitsArray: [String] = ["Apple", "Watermelon", "Tomato", "Cucumber"]
var fruitsSet: Set<String> = ["Apple", "Watermelon", "Tomato", "Cucumber"]
var fruitsDictionary: [String:String] = ["Apple": "Red", "Watermelon": "Green", "Tomato": "Red", "Cucumber": "Green"]

print ("\n--- CREATE ---")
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

print ("\n--- ADD ---")
print("Array:", fruitsArray)
print("Set:", fruitsSet)
print("Dictionary:", fruitsDictionary)


// 3. REMOVE
// Array -> remove by position
fruitsArray.remove(at: 0)

//Set -> remove element by name
fruitsSet.remove("Watermelon")

// Dictionary -> remove by key
fruitsDictionary.removeValue(forKey: "Green")

print("\n--- REMOVE ---")
print("Array:", fruitsArray)
print("Set:", fruitsSet)
print("Dictionary:", fruitsDictionary)

// 4. SEARCH/CHECK ELEMENT

print("\n--- SEARCH ---")
print("Array contains Apple?: \(fruitsArray.contains("Apple"))")
print("Set contains Apple?: \(fruitsSet.contains("Apple"))")
print("Dictionary has a key RED?: \(fruitsDictionary.keys.contains("RED"))")

// 5 . SORTING
print("\n--- SORTING ---")
print("Array sorted ascendings:", fruitsArray.sorted(by: >))
print("Set sorted: ", fruitsSet.sorted())

let sortedByKey = fruitsDictionary.sorted {$0.key < $1.key }
print(sortedByKey)

// 6. CLEAR ALL
// removeAll()
fruitsArray.removeAll()
print(fruitsArray)


import UIKit
print("---ARRAY---")
print("""
1. Ordered
2. Allow duplicates
3. Every item has a position (index)
""")
var emptyArray: [Int] = [] //Empty array
// different between simple value and an array is inserting the square brackets --> []

var gradesArray: [Double] = [66.78, 99.10, 80.55] //seperate each indentified value with a comma
var namesArray: [String] = ["Tim", "Ashley", "Reggie"]

print("This is an empty array -> \(emptyArray)")
print("This is the array of grades -> \(gradesArray)")

print("\n--- SET ---")
print("""
    1. Unordered
    2. NO duplicates
    3. No unique position / NO index
    """)

//Below is how you explain a SET
var emptySet = Set<Int>()

var gradesSet: Set<Double> = []

print("This is the set of grades \(gradesSet)")

print("\n--- DICTIONARY ---")
print("""
    1. Unordered 
    2. Key must be unique
    3. K/V pairs (Key:Value)
    """)

var emptyDictionary: [String:Int] = [:]

var gradesDictionary: [String:Double] = ["Tim":100, "Sosa":30, "DjDrama":77]


//1 - Arrays
//2 - Set
//3 - Dictionaries
//4 - Arrays

var studentRego: [String] = ["Jim Bob", "Sally Sue", "RickSanchez"]
// print(studentRego)

var uniqueIDs: Set<Int> = [102, 101, 202]
print("This is the unique IDs \(uniqueIDs)")

// var gradesDictionary: [String:Double] = ["Tim":100, "Sammy":30, "Dj Drama":77]
// print (gradesDictionary)

// var semesterCourse: [String] = ["PYSCH 101", "Intro to Chemistry", "PYSCH 101", "Advanced Aeronatuics"]
// print("The courses for the semester are")

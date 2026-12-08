// 1. Create / switch to database
use collegedb

// 2. Explicitly create collection
db.createCollection("student")

// 3. Insert single document
db.student.insertOne({
  roll_no: 1,
  name: "Rahul",
  age: 22,
  course: "MSc DS",
  marks: 85
})

// 4. Insert multiple documents
db.student.insertMany([
  { roll_no: 2, name: "Sneha", age: 21, course: "MSc DS", marks: 92 },
  { roll_no: 3, name: "Amit",  age: 23, course: "MSc CS", marks: 74 },
  { roll_no: 4, name: "Meera", age: 22, course: "MSc DS", marks: 65 }
])

// 5. Retrieve all documents
db.student.find()

// 6. Retrieve with filter & conditional operators ($gt, $in, $and)
db.student.find({ course: "MSc DS" })
db.student.find({ marks: { $gt: 80 } })
db.student.find({ age: { $in: [21, 22] }, marks: { $gte: 70 } })

// 7. Projection (show only name and marks, hide _id)
db.student.find({}, { _id: 0, name: 1, marks: 1 })

// 8. Update and delete
db.student.updateOne({ roll_no: 3 }, { $set: { marks: 80 } })
db.student.deleteOne({ roll_no: 4 })

// 9. Basic aggregation (average marks per course)
db.student.aggregate([
  { $group: { _id: "$course", avg_marks: { $avg: "$marks" } } }
])

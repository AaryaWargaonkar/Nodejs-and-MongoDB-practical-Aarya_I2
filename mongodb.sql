use Lib_DB
switched to db Lib_DB
db.createCollection("books")
{ ok: 1 }
db.books.insertMany([{title:"Harry Potter",author:"JK Rowling",genre:"Fantasy",published_year:2000,copies:20},
                {title:"The Count of Monte Cristo",author:"Alexandre Dumas",genre:"Classic",published_year:1950,copies:30},
               {title:"East Of Eden",author:"John Steinbeck",genre:"Classic",published_year:1981,copies:40},
               {title:"Normal People",author:"Sally Rooney",genre:"Romance",published_year:2015,copies:35},
               {title:"The Hunger Games",author:"Suzanne Collins",genre:"Dystopian",published_year:2000,copies:50},
              ])
{
 acknowledged: true,
 insertedIds: {
   '0': ObjectId('6a55a785163e5474b9d9fe97'),
   '1': ObjectId('6a55a785163e5474b9d9fe98'),
   '2': ObjectId('6a55a785163e5474b9d9fe99'),
   '3': ObjectId('6a55a785163e5474b9d9fe9a'),
   '4': ObjectId('6a55a785163e5474b9d9fe9b')
 }
}
db.books.find()
{
 _id: ObjectId('6a55a785163e5474b9d9fe97'),
 title: 'Harry Potter',
 author: 'JK Rowling',
 genre: 'Fantasy',
 published_year: 2000,
 copies: 20
}
{
 _id: ObjectId('6a55a785163e5474b9d9fe98'),
 title: 'The Count of Monte Cristo',
 author: 'Alexandre Dumas',
 genre: 'Classic',
 published_year: 1950,
 copies: 30
}
{
 _id: ObjectId('6a55a785163e5474b9d9fe99'),
 title: 'East Of Eden',
 author: 'John Steinbeck',
 genre: 'Classic',
 published_year: 1981,
 copies: 40
}
{
 _id: ObjectId('6a55a785163e5474b9d9fe9a'),
 title: 'Normal People',
 author: 'Sally Rooney',
 genre: 'Romance',
 published_year: 2015,
 copies: 35
}
{
 _id: ObjectId('6a55a785163e5474b9d9fe9b'),
 title: 'The Hunger Games',
 author: 'Suzanne Collins',
 genre: 'Dystopian',
 published_year: 2000,
 copies: 50
}
db.books.findOne({published_year:{$gt:2000}})
{
 _id: ObjectId('6a55a785163e5474b9d9fe9a'),
 title: 'Normal People',
 author: 'Sally Rooney',
 genre: 'Romance',
 published_year: 2015,
 copies: 35
}
db.books.findOne({author:"JK Rowling"})
{
 _id: ObjectId('6a55a785163e5474b9d9fe97'),
 title: 'Harry Potter',
 author: 'JK Rowling',
 genre: 'Fantasy',
 published_year: 2000,
 copies: 20
}
db.books.deleteMany({copies:0})
{
 acknowledged: true,
 deletedCount: 0
}
db.books.updateOne({title:"Harry Potter"},{$set:{copies:{$inc:1}}})
{
 acknowledged: true,
 insertedId: null,
 matchedCount: 1,
 modifiedCount: 1,
 upsertedCount: 0
}
db.books.updateMany({copies:{$gt:0}},{$inc:{copies:-1}})
{
 acknowledged: true,
 insertedId: null,
 matchedCount: 5,
 modifiedCount: 5,
 upsertedCount: 0
}
db.books.find()
{
 _id: ObjectId('6a55ac82163e5474b9d9fe9c'),
 title: 'Harry Potter',
 author: 'JK Rowling',
 genre: 'Fantasy',
 published_year: 2000,
 copies: 19
}
{
 _id: ObjectId('6a55ac82163e5474b9d9fe9d'),
 title: 'The Count of Monte Cristo',
 author: 'Alexandre Dumas',
 genre: 'Classic',
 published_year: 1950,
 copies: 29
}
{
 _id: ObjectId('6a55ac82163e5474b9d9fe9e'),
 title: 'East Of Eden',
 author: 'John Steinbeck',
 genre: 'Classic',
 published_year: 1981,
 copies: 39
}
{
 _id: ObjectId('6a55ac82163e5474b9d9fe9f'),
 title: 'Normal People',
 author: 'Sally Rooney',
 genre: 'Romance',
 published_year: 2015,
 copies: 34
}
{
 _id: ObjectId('6a55ac82163e5474b9d9fea0'),
 title: 'The Hunger Games',
 author: 'Suzanne Collins',
 genre: 'Dystopian',
 published_year: 2000,
 copies: 49
}
db.books.deleteOne({_id:ObjectId('6a55ac82163e5474b9d9fea0')})



 const fs = require('fs');
 const data = "\t update "


// fs.readFile("./msg.txt", (err,data)=>{
//     if (err) {
//         console.log(err);
//     } else {
//         console.log(data.toString());
//     }
// })

// fs.writeFile("./msg.txt",data,(err)=>{
//     if (err) {
//         console.log(err);
//     } else {
//         console.log("file written");
//     }
// })

// fs.appendFile("./msg.txt",data, (err)=>{
//     if (err) {
//         console.log(err);
//     } else {
//         console.log("data appended...");
//     }
// })

fs.unlink("./msg.txt",(err)=>{
    if (err) {
        console.log(err);
    }
    else{
        console.log("file deleted...");
    }
})


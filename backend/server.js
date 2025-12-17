const express=require("express");
const multer=require("multer");
const cors=require("cors");
const app=express();
app.use(cors());
const storage=multer.diskStorage({
destination:"./upload_images",
filename:(r,f,c)=>c(null,Date.now()+"-"+f.originalname)
});
const upload=multer({storage});
app.post("/upload",upload.array("images"),(req,res)=>res.json({ok:true}));
app.listen(3000,()=>console.log("Server running"));

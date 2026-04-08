<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>IK Gaming</title>

<style>
body{
  margin:0;
  font-family:Arial;
  background:#0f172a;
  color:white;
}

#bg{
  position:fixed;
  top:0;
  left:0;
  width:100%;
  height:100%;
  z-index:0;
}

.container, header{
  position:relative;
  z-index:1;
}

header{
  position:fixed;
  top:0;
  width:100%;
  background:#0077B6;
  padding:15px;
  text-align:center;
  font-weight:bold;
}

.container{
  max-width:650px;
  margin:auto;
  padding:90px 15px;
}

.post-box{
  background:#1e293b;
  padding:15px;
  border-radius:12px;
}

textarea{
  width:100%;
  height:90px;
  margin-top:10px;
  padding:10px;
  border:none;
  border-radius:10px;
  background:#0f172a;
  color:white;
  resize:none;
}

/* FILE INPUT */
input[type="file"]{
  margin-top:10px;
  color:white;
}

button{
  margin-top:10px;
  width:100%;
  padding:12px;
  border:none;
  border-radius:10px;
  background:#38bdf8;
  font-weight:bold;
  cursor:pointer;
}

.post{
  background:#1e293b;
  padding:15px;
  border-radius:12px;
  margin-top:15px;
}

.post img{
  width:100%;
  border-radius:10px;
  margin-top:10px;
}

.meta{
  font-size:12px;
  color:#94a3b8;
  margin-top:8px;
}
</style>
</head>

<body>

<canvas id="bg"></canvas>

<header>IK Gaming 🎮</header>

<div class="container">

  <div class="post-box">
    <h3>اكتب منشور + صورة</h3>

    <textarea id="text" placeholder="اكتب هنا..."></textarea>

    <!-- 📸 اختيار صورة -->
    <input type="file" id="img" accept="image/*">

    <button onclick="addPost()">نشر 🚀</button>
  </div>

  <div id="posts"></div>

</div>

<script>

/* POSTS */
let posts = JSON.parse(localStorage.getItem("ik_posts")) || [];

function save(){
  localStorage.setItem("ik_posts", JSON.stringify(posts));
}

function addPost(){
  let text = document.getElementById("text").value;
  let file = document.getElementById("img").files[0];

  if(!text.trim() && !file) return;

  let reader = new FileReader();

  reader.onload = function(){

    posts.unshift({
      text,
      image: reader.result || null,
      time: new Date().toLocaleString()
    });

    save();
    render();

    document.getElementById("text").value="";
    document.getElementById("img").value="";
  }

  if(file){
    reader.readAsDataURL(file);
  } else {
    reader.onload();
  }
}

function render(){
  let box = document.getElementById("posts");
  box.innerHTML="";

  posts.forEach(p=>{
    box.innerHTML += `
      <div class="post">
        <div>${p.text}</div>

        ${p.image ? `<img src="${p.image}">` : ""}

        <div class="meta">🕒 ${p.time}</div>
      </div>
    `;
  });
}

render();

/* BACKGROUND */
const canvas = document.getElementById("bg");
const ctx = canvas.getContext("2d");

function resize(){
  canvas.width = window.innerWidth;
  canvas.height = window.innerHeight;
}
resize();

let particles=[];

for(let i=0;i<50;i++){
  particles.push({
    x:Math.random()*canvas.width,
    y:Math.random()*canvas.height,
    r:Math.random()*2+1,
    dx:(Math.random()-0.5)*0.8,
    dy:(Math.random()-0.5)*0.8
  });
}

function animate(){
  ctx.clearRect(0,0,canvas.width,canvas.height);

  for(let p of particles){
    p.x += p.dx;
    p.y += p.dy;

    if(p.x<0||p.x>canvas.width) p.dx*=-1;
    if(p.y<0||p.y>canvas.height) p.dy*=-1;

    ctx.fillStyle="rgba(56,189,248,0.6)";
    ctx.beginPath();
    ctx.arc(p.x,p.y,p.r,0,Math.PI*2);
    ctx.fill();
  }

  requestAnimationFrame(animate);
}

animate();

window.addEventListener("resize",resize);

</script>

</body>
</html>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>For Divyani ❤️</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: 'Poppins', sans-serif;
}

body{
    background: linear-gradient(135deg,#ff758c,#ff7eb3);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    overflow:hidden;
}

.container{
    background:white;
    padding:40px;
    border-radius:20px;
    max-width:700px;
    text-align:center;
    box-shadow:0 10px 30px rgba(0,0,0,0.2);
}

h1{
    color:#ff4d6d;
    margin-bottom:20px;
}

#message{
    font-size:1.2rem;
    line-height:1.8;
    color:#444;
    min-height:250px;
}

.buttons{
    margin-top:30px;
}

button{
    border:none;
    padding:15px 30px;
    margin:10px;
    font-size:18px;
    border-radius:50px;
    cursor:pointer;
    transition:.3s;
}

.yes{
    background:#ff4d6d;
    color:white;
}

.no{
    background:#ddd;
}

.yes:hover{
    transform:scale(1.1);
}

.hidden{
    display:none;
}

.heart{
    position:absolute;
    color:red;
    font-size:25px;
    animation: float 4s linear infinite;
}

@keyframes float{
    from{
        transform:translateY(100vh);
        opacity:1;
    }
    to{
        transform:translateY(-100vh);
        opacity:0;
    }
}
</style>
</head>

<body>

<div class="container">

<h1>❤️ For Divyani ❤️</h1>

<div id="message"></div>

<div class="buttons hidden" id="btns">
    <button class="yes" onclick="accepted()">YES ❤️</button>
    <button class="no" id="noBtn">NO 🙈</button>
</div>

</div>

<script>

const text = `Divyani,

People say some questions can change everything.

So here's mine...

Out of all the stories you could be part of,

would you like to be the most beautiful chapter of mine?

Not just for a moment,
not just for a season,

but for all the smiles, memories, and adventures yet to come.

❤️ Will you be my girlfriend? ❤️`;

let i=0;

function typeWriter(){
    if(i < text.length){
        document.getElementById("message").innerHTML += text.charAt(i);
        i++;
        setTimeout(typeWriter,40);
    }else{
        document.getElementById("btns").classList.remove("hidden");
    }
}

typeWriter();

const noBtn=document.getElementById("noBtn");

noBtn.addEventListener("mouseover",()=>{
    noBtn.style.position="absolute";
    noBtn.style.left=Math.random()*80+"%";
    noBtn.style.top=Math.random()*80+"%";
});

function accepted(){

document.querySelector(".container").innerHTML=`
<h1>🎉 SHE SAID YES 🎉</h1>

<p style="font-size:22px;line-height:1.8;color:#444;">
You just made me the happiest person alive. ❤️<br><br>

Thank you, Divyani.<br><br>

From the moment you came into my life,
you made ordinary days feel special.<br><br>

Here's to new memories,
countless smiles,
and a beautiful story that starts today. ❤️<br><br>

Forever Yours,<br>
<b>Arjit ❤️</b>
</p>
`;

setInterval(createHeart,200);
}

function createHeart(){
    const heart=document.createElement("div");
    heart.classList.add("heart");
    heart.innerHTML="❤️";

    heart.style.left=Math.random()*100+"vw";

    document.body.appendChild(heart);

    setTimeout(()=>{
        heart.remove();
    },4000);
}

</script>

</body>
</html>

<!DOCTYPE html>
<html>
<head>
<title>Instagram HD DP Downloader</title>

<style>
body{
font-family:Arial;
text-align:center;
padding:50px;
background:#fafafa;
}

input{
padding:10px;
width:250px;
}

button{
padding:10px 20px;
background:#E1306C;
color:white;
border:none;
cursor:pointer;
}

.error{
color:red;
margin-top:10px;
}

img{
margin-top:20px;
width:300px;
border-radius:10px;
}
</style>

</head>

<body>

<h2>Instagram HD Profile Downloader</h2>

<input id="username" placeholder="Enter username or profile URL">

<br><br>

<button onclick="getDP()">Get Profile Picture</button>

<div id="error" class="error"></div>
<div id="result"></div>

<script>

function extractUsername(input){

try{

input=input.trim();

if(input.includes("instagram.com")){
let parts=input.split("/");
return parts.filter(Boolean).pop();
}

return input;

}catch{
return null;
}

}

function validateUsername(username){

const regex=/^[a-zA-Z0-9._]{1,30}$/;

return regex.test(username);

}

async function getDP(){

document.getElementById("error").innerText="";
document.getElementById("result").innerHTML="";

let input=document.getElementById("username").value;

let username=extractUsername(input);

if(!username || !validateUsername(username)){

document.getElementById("error").innerText="Invalid Instagram username.";

return;

}

let url="https://www.instagram.com/api/v1/users/web_profile_info/?username="+encodeURIComponent(username);

try{

let response=await fetch(url,{
headers:{
"x-ig-app-id":"936619743392459"
}
});

let data=await response.json();

let img=data.data.user.profile_pic_url_hd;

document.getElementById("result").innerHTML=
`
<img src="${img}">
<br><br>
<a href="${img}" download>
<button>Download HD</button>
</a>
`;

}catch(e){

document.getElementById("error").innerText="Failed to fetch profile picture.";

}

}

</script>

</body>
</html>

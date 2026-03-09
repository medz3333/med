<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<title>MyWallet</title>

<style>

body{
font-family:Arial;
background:#f1f4f8;
margin:0;
}

.navbar{
background:#1e88e5;
color:white;
padding:15px;
}

.navbar button{
margin-left:10px;
padding:8px;
border:none;
background:white;
cursor:pointer;
}

.container{
padding:40px;
}

.balance{
font-size:45px;
margin:20px 0;
}

.card{
width:350px;
margin:120px auto;
background:white;
padding:40px;
border-radius:10px;
box-shadow:0 10px 30px rgba(0,0,0,0.1);
text-align:center;
}

input{
width:100%;
padding:12px;
margin:10px 0;
border:1px solid #ddd;
border-radius:5px;
}

button{
padding:12px;
background:#1e88e5;
border:none;
color:white;
border-radius:5px;
cursor:pointer;
}

.page{
display:none;
}

.active{
display:block;
}

table{
width:100%;
background:white;
border-radius:8px;
padding:20px;
}

td{
padding:10px;
}

</style>

</head>

<body>

<!-- LOGIN -->

<div id="login" class="card active">

<h1>MyWallet</h1>

<input type="email" placeholder="Email">
<input type="password" placeholder="Mot de passe">

<button onclick="login()">Connexion</button>

</div>

<!-- NAVBAR -->

<div id="navbar" class="navbar" style="display:none">

MyWallet

<button onclick="showPage('dashboard')">Dashboard</button>
<button onclick="showPage('send')">Envoyer</button>
<button onclick="showPage('receive')">Recevoir</button>
<button onclick="showPage('history')">Transactions</button>

</div>

<!-- DASHBOARD -->

<div id="dashboard" class="container page">

<h2>Solde actuel</h2>

<div class="balance">2450 €</div>

<p>Bienvenue sur ton compte MyWallet.</p>

</div>

<!-- SEND -->

<div id="send" class="container page">

<h2>Envoyer de l'argent</h2>

<input type="email" placeholder="Email du destinataire">

<input type="number" placeholder="Montant">

<button onclick="sendMoney()">Envoyer</button>

</div>

<!-- RECEIVE -->

<div id="receive" class="container page">

<h2>Recevoir de l'argent</h2>

<p>Ton identifiant :</p>

<h3>user@mywallet.com</h3>

</div>

<!-- HISTORY -->

<div id="history" class="container page">

<h2>Historique des transactions</h2>

<table>

<tr>
<td>+200€</td>
<td>Reçu</td>
<td>Aujourd'hui</td>
</tr>

<tr>
<td>-40€</td>
<td>Envoyé</td>
<td>Hier</td>
</tr>

<tr>
<td>+500€</td>
<td>Reçu</td>
<td>3 jours</td>
</tr>

</table>

</div>

<script>

function login(){

document.getElementById("login").style.display="none";
document.getElementById("navbar").style.display="block";

showPage("dashboard");

}

function showPage(page){

let pages=document.querySelectorAll(".page");

pages.forEach(p=>p.classList.remove("active"));

document.getElementById(page).classList.add("active");

}

function sendMoney(){

alert("Transaction envoyée");

}

</script>

</body>
</html>

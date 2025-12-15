<%-- 
    Document   : estudiante
    Created on : 15 nov. 2025, 23:12:00
    Author     : hp
--%>
<%-- 
    Document   : estudiante
    Created on : 15 nov. 2025, 23:12:00
    Author     : hp
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Estudiante - Dashboard Elegante</title>
<script src="https://cdn.tailwindcss.com"></script>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
    body {
        font-family: 'Inter', sans-serif;
        color: #ffffff;
        overflow-x: hidden;
        margin: 0;
        padding: 0;
    }

    /* Fondo estrellado verde oscuro */
    #starCanvas {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        z-index: -1;
        background: linear-gradient(135deg, #0f3b2f, #194b37, #1f5c40);
    }

    /* Sidebar */
    .sidebar {
        width: 90px;
        background: rgba(20, 50, 40, 0.9);
        position: fixed;
        top: 0;
        bottom: 0;
        display: flex;
        flex-direction: column;
        align-items: center;
        padding-top: 25px;
        border-top-right-radius: 30px;
        border-bottom-right-radius: 30px;
        z-index: 100;
    }
    .sidebar .icon-btn {
        margin: 25px 0;
        position: relative;
        cursor: pointer;
        transition: transform 0.3s, box-shadow 0.3s;
        width: 50px;
        height: 50px;
        display: flex;
        justify-content: center;
        align-items: center;
        border-radius: 50%;
        background: rgba(30,80,60,0.6);
        z-index: 10;
    }
    .sidebar .icon-btn:hover {
        transform: scale(1.15);
        background: rgba(50,150,100,0.85);
        box-shadow: 0 0 15px rgba(114,200,138,0.5);
    }
    .sidebar .tooltip {
        position: absolute;
        left: 100px;
        top: 50%;
        transform: translateY(-50%);
        background: rgba(50,150,100,0.95);
        color: #fff;
        padding: 6px 14px;
        border-radius: 12px;
        font-size: 14px;
        white-space: nowrap;
        opacity: 0;
        transition: opacity 0.3s;
        pointer-events: none;
        z-index: 200;
    }
    .sidebar .icon-btn:hover .tooltip {
        opacity: 1;
    }

    /* Header */
    .header {
        margin-left: 120px;
        padding: 50px 30px 25px 30px;
        text-align: center;
    }
    .header h1 {
        font-size: 32px;
        font-weight: 700;
        margin-bottom: 8px;
        color: #aef0c6;
    }
    .header p {
        font-size: 16px;
        color: #b8f5d3;
    }

    /* Main content */
    .main {
        margin-left: 120px;
        padding: 20px 30px;
        display: flex;
        flex-direction: row;
        gap: 25px;
    }

    /* Vertical Cards */
    .vertical-cards {
        display: flex;
        flex-direction: column;
        gap: 25px;
        width: 30%;
    }
    .card {
        background: rgba(20, 60, 50, 0.85);
        border-radius: 30px 10px 30px 10px;
        padding: 25px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.4);
        transition: transform 0.3s, box-shadow 0.3s;
        clip-path: polygon(0 0, 100% 0, 100% 85%, 85% 100%, 0 100%);
    }
    .card:hover {
        transform: translateY(-7px) rotate(-1deg);
        box-shadow: 0 20px 40px rgba(0,0,0,0.55);
    }
    .card-title {
        font-size: 20px;
        font-weight: 600;
        margin-bottom: 12px;
        color: #72C88A;
    }
    .card-content {
        font-size: 16px;
        color: #d1f7e3;
    }

    /* Activities */
    .activities {
        flex: 1;
        display: flex;
        flex-direction: column;
        gap: 25px;
    }
    .activity {
        background: rgba(30, 70, 55, 0.85);
        padding: 18px 22px;
        border-radius: 20px 5px 20px 5px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        box-shadow: 0 10px 25px rgba(0,0,0,0.35);
        transition: transform 0.3s, box-shadow 0.3s, rotate 0.3s;
    }
    .activity:hover {
        transform: translateY(-4px) rotate(0.5deg);
        box-shadow: 0 14px 30px rgba(0,0,0,0.45);
    }
    .activity .desc {
        font-size: 15px;
        color: #c8f5d6;
    }
    .activity .date {
        font-size: 13px;
        color: #8cf2b1;
    }

    /* Subir documento: múltiples cuadros */
    .upload-cards {
        display: flex;
        flex-direction: column;
        gap: 20px;
        margin-top: 25px;
    }
    .upload-card {
        background: rgba(30, 80, 60, 0.75);
        border-radius: 25px 10px 25px 10px;
        padding: 22px;
        box-shadow: 0 12px 28px rgba(0,0,0,0.45);
        transition: transform 0.3s, box-shadow 0.3s;
        clip-path: polygon(0 0, 100% 0, 100% 85%, 85% 100%, 0 100%);
    }
    .upload-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 16px 36px rgba(0,0,0,0.5);
    }
    .upload-card input, .upload-card textarea {
        width: 100%;
        padding: 12px;
        margin-top: 5px;
        margin-bottom: 15px;
        border-radius: 12px;
        background: rgba(20,60,50,0.6);
        border: 1px solid rgba(120,200,150,0.35);
        color: #d1f7e3;
    }
    .upload-card input::placeholder, .upload-card textarea::placeholder {
        color: #a5f3d1;
    }
    .upload-btn {
        width: 100%;
        padding: 13px;
        background: rgba(50,150,100,0.95);
        color: #fff;
        border-radius: 14px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 1px;
        cursor: pointer;
        transition: background 0.3s, box-shadow 0.3s, transform 0.3s;
    }
    .upload-btn:hover {
        background: rgba(60,180,120,0.95);
        box-shadow: 0 0 20px rgba(114,200,138,0.45);
        transform: translateY(-2px);
    }

    /* Footer cerrar sesión */
    .footer {
        position: fixed;
        bottom: 25px;
        left: 120px;
        right: 30px;
        text-align: right;
    }
    .logout-btn {
        background: rgba(50,150,100,0.85);
        color: #fff;
        border-radius: 16px;
        padding: 12px 20px;
        font-weight: 600;
        cursor: pointer;
        transition: background 0.3s, box-shadow 0.3s, transform 0.3s;
    }
    .logout-btn:hover {
        background: rgba(60,180,120,0.95);
        box-shadow: 0 0 18px rgba(114,200,138,0.45);
        transform: translateY(-2px);
    }

</style>
</head>
<body>

<!-- Fondo estrellado -->
<canvas id="starCanvas"></canvas>

<!-- Sidebar -->
<div class="sidebar">
    <div class="icon-btn">
        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-green-300" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 7h18M3 12h18M3 17h18"/>
        </svg>
        <div class="tooltip">Mi historial de entregas</div>
    </div>
    <div class="icon-btn">
        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-green-300" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4h16v16H4z"/>
        </svg>
        <div class="tooltip">Subir nuevo trabajo</div>
    </div>
    <div class="icon-btn">
        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-green-300" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-6h6v6m-3-9v3"/>
        </svg>
        <div class="tooltip">Mis evaluaciones</div>
    </div>
</div>

<!-- Header -->
<div class="header">
    <h1>Barzola Caso Jeremy</h1>
    <p>Estudiante de la carrera Ingeniería de Sistemas y Cómputo</p>
</div>

<!-- Main Content -->
<div class="main">

    <!-- Vertical Cards -->
    <div class="vertical-cards">
        <div class="card">
            <div class="card-title">Estado de Tesis</div>
            <div class="card-content">En Revisión</div>
        </div>
        <div class="card">
            <div class="card-title">Progreso</div>
            <div class="card-content">75%</div>
        </div>
        <div class="card">
            <div class="card-title">Días Restantes</div>
            <div class="card-content">45 días</div>
        </div>
    </div>

    <!-- Activities y Upload Cards -->
    <div class="activities">
        <div class="activity">
            <div class="desc">Comentarios recibidos del tutor</div>
            <div class="date">Hace 2 días</div>
        </div>
        <div class="activity">
            <div class="desc">Documento actualizado</div>
            <div class="date">Hace 5 días</div>
        </div>
        <div class="activity">
            <div class="desc">Reunión programada</div>
            <div class="date">Hace 1 semana</div>
        </div>


<!-- Footer -->
<div class="footer">
    <button class="logout-btn" onclick="logout()">Cerrar Sesión</button>
</div>

<script>
function logout() {
    window.location.href = 'login.jsp';
}

// Fondo estrellado animado
const canvas = document.getElementById('starCanvas');
const ctx = canvas.getContext('2d');

let stars = [];
let width = canvas.width = window.innerWidth;
let height = canvas.height = window.innerHeight;

for(let i=0;i<200;i++){
    stars.push({
        x: Math.random()*width,
        y: Math.random()*height,
        r: Math.random()*1.2+0.3,
        speed: Math.random()*0.3+0.05,
        alpha: Math.random()
    });
}

function animateStars(){
    ctx.clearRect(0,0,width,height);
    for(let i=0;i<stars.length;i++){
        let s = stars[i];
        ctx.beginPath();
        ctx.arc(s.x,s.y,s.r,0,Math.PI*2);
        ctx.fillStyle = `rgba(255,255,255,${s.alpha})`;
        ctx.fill();
        s.y -= s.speed;
        s.alpha += (Math.random()-0.5)*0.02;
        if(s.alpha < 0) s.alpha = 0;
        if(s.alpha > 1) s.alpha = 1;
        if(s.y < 0) s.y = height;
    }
    requestAnimationFrame(animateStars);
}

animateStars();
window.addEventListener('resize', () => {
    width = canvas.width = window.innerWidth;
    height = canvas.height = window.innerHeight;
});
</script>

</body>
</html>

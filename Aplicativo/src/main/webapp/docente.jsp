<%-- 
    Document   : docente
    Created on : 15 nov. 2025, 23:11:01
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
        background: linear-gradient(135deg, #0b2e1f, #0f3b2f, #14412f);
    }

    /* Sidebar */
    .sidebar {
        width: 110px;
        background: rgba(10, 30, 20, 0.95);
        position: fixed;
        top: 0;
        bottom: 0;
        display: flex;
        flex-direction: column;
        align-items: center;
        padding-top: 30px;
        border-top-right-radius: 30px;
        border-bottom-right-radius: 30px;
        z-index: 100;
    }
    .sidebar .icon-btn {
        margin: 25px 0;
        position: relative;
        cursor: pointer;
        transition: transform 0.3s, box-shadow 0.3s;
        width: 60px;
        height: 60px;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        border-radius: 50%;
        background: rgba(15,50,35,0.6);
        z-index: 10;
    }
    .sidebar .icon-btn:hover {
        transform: scale(1.15);
        background: rgba(20,80,50,0.85);
        box-shadow: 0 0 15px rgba(80,200,140,0.5);
    }
    .sidebar .tooltip {
        position: absolute;
        left: 120px;
        top: 50%;
        transform: translateY(-50%);
        background: rgba(20,80,50,0.95);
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
    .metric-title {
        font-size: 12px;
        margin-bottom: 4px;
        color: #a5f3d1;
        font-weight: 600;
        text-align: center;
    }

    /* Header */
    .header {
        margin-left: 140px;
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
        margin-left: 140px;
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
        background: rgba(10, 40, 30, 0.85);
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
        background: rgba(15, 50, 40, 0.85);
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

    /* Footer cerrar sesión */
    .footer {
        position: fixed;
        bottom: 25px;
        left: 140px;
        right: 30px;
        text-align: right;
    }
    .logout-btn {
        background: rgba(20,80,50,0.85);
        color: #fff;
        border-radius: 16px;
        padding: 12px 20px;
        font-weight: 600;
        cursor: pointer;
        transition: background 0.3s, box-shadow 0.3s, transform 0.3s;
    }
    .logout-btn:hover {
        background: rgba(30,110,70,0.95);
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
    <!-- Tesis Asignadas -->
    <div class="icon-btn">
        <div class="metric-title">Asignadas</div>
        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-green-300" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
        </svg>
        <div class="tooltip">Tesis Asignadas</div>
    </div>

    <!-- Pendientes -->
    <div class="icon-btn">
        <div class="metric-title">Pendientes</div>
        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-green-300" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3"/>
        </svg>
        <div class="tooltip">Tesis Pendientes</div>
    </div>

    <!-- Revisadas -->
    <div class="icon-btn">
        <div class="metric-title">Revisadas</div>
        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-green-300" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
        </svg>
        <div class="tooltip">Tesis Revisadas</div>
    </div>

    <!-- Alumnos -->
    <div class="icon-btn">
        <div class="metric-title">Alumnos</div>
        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-green-300" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 12h14M12 5v14"/>
        </svg>
        <div class="tooltip">Alumnos</div>
    </div>
</div>

<!-- Header -->
<div class="header">
    <h1>ING. Brus Torres</h1>
    <p>Docente de la Facultad de Ingeniería</p>
</div>

<!-- Main Content -->
<div class="main" style="display:grid; grid-template-columns: repeat(auto-fit, minmax(350px, 1fr)); gap:40px; justify-items:center; padding:30px 50px;">

    <!-- Vertical Metrics Cards -->
    <div class="metrics-cards" style="display:flex; flex-direction:column; gap:35px; width:100%; align-items:center;">
        <div class="card" style="width:350px; height:160px; clip-path: polygon(10% 0%, 100% 0%, 90% 100%, 0% 100%); display:flex; flex-direction:column; justify-content:center; align-items:center;">
            <div class="card-title">Estado de Tesis</div>
            <div class="card-content">En Revisión</div>
        </div>
        <div class="card" style="width:350px; height:160px; clip-path: polygon(0 0, 90% 0%, 100% 100%, 10% 100%); display:flex; flex-direction:column; justify-content:center; align-items:center;">
            <div class="card-title">Progreso</div>
            <div class="card-content">75%</div>
        </div>
        <div class="card" style="width:350px; height:160px; clip-path: polygon(0 0, 100% 0, 90% 100%, 0 100%); display:flex; flex-direction:column; justify-content:center; align-items:center;">
            <div class="card-title">Días Restantes</div>
            <div class="card-content">45 días</div>
        </div>
    </div>

    <!-- Academic Options Cards -->
    <div class="options-cards" style="display:grid; grid-template-columns: repeat(auto-fit, minmax(350px, 1fr)); gap:30px; width:100%; justify-items:center;">
        <div class="card" style="width:350px; height:160px; clip-path: polygon(5% 0%, 95% 0%, 100% 100%, 0% 100%); display:flex; flex-direction:column; justify-content:center; align-items:center;">
            <div class="card-title">Programar Reunión</div>
            <div class="card-content">Coordina reuniones con los alumnos.</div>
        </div>
        <div class="card" style="width:350px; height:160px; clip-path: polygon(0 0, 100% 0, 95% 100%, 5% 100%); display:flex; flex-direction:column; justify-content:center; align-items:center;">
            <div class="card-title">Evaluar Trabajo</div>
            <div class="card-content">Revisa y asigna notas de las tesis.</div>
        </div>
        <div class="card" style="width:350px; height:160px; clip-path: polygon(0 0, 100% 0, 90% 100%, 10% 100%); display:flex; flex-direction:column; justify-content:center; align-items:center;">
            <div class="card-title">Generar Reporte</div>
            <div class="card-content">Obtén información de los avances.</div>
        </div>
    </div>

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


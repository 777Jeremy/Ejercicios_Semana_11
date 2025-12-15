<%-- 
    Document   : index
    Created on : 15 nov. 2025, 22:49:30
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login - Sistema de Gestión de Tesis</title>
    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: #020b2c; /* Azul muy oscuro */
            overflow: hidden;
        }

        /* Estrellas */
        .star {
            width: 1.5px;
            height: 1.5px;
            background: white;
            position: absolute;
            border-radius: 50%;
            opacity: 0.6;
            animation: blink linear infinite, floatStar linear infinite;
        }

        @keyframes blink {
            0%, 100% { opacity: 0.2; }
            50% { opacity: 0.9; }
        }

        @keyframes floatStar {
            0% { transform: translate(0,0); }
            50% { transform: translate(5px, -10px); }
            100% { transform: translate(0,0); }
        }

        .card {
            background: rgba(25, 50, 90, 0.85);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.1);
            animation: fadeIn 0.8s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Estilo para select y input */
        .custom-select, .custom-input {
            background-color: #000000 !important;
            color: #ffffff !important;
        }

        .custom-input::placeholder {
            color: #94a3b8; /* Azul grisáceo */
        }

        /* Opciones del select con fondo negro */
        select option {
            background-color: #000000; /* Fondo negro */
            color: #ffffff;            /* Texto blanco */
        }

        /* Forzar que select muestre siempre fondo negro y texto blanco */
        select.custom-select {
            -webkit-appearance: none;
            -moz-appearance: none;
            appearance: none;
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center px-4 relative">

    <!-- Estrellas generadas -->
    <script>
        const starCount = 250; // Más estrellas
        for(let i = 0; i < starCount; i++){
            let star = document.createElement("div");
            star.classList.add("star");
            star.style.top = Math.random()*100 + "%";
            star.style.left = Math.random()*100 + "%";
            let size = 1 + Math.random()*2;
            star.style.width = size + "px";
            star.style.height = size + "px";
            star.style.animationDuration = (2 + Math.random()*4) + "s";
            star.style.animationDelay = Math.random()*5 + "s";
            document.body.appendChild(star);
        }
    </script>

    <div class="card w-full max-w-md rounded-2xl shadow-xl p-10 text-center">

        <!-- Título Universidad -->
        <h1 class="text-lg font-semibold text-white mb-4">Universidad Peruana Los Andes</h1>

        <!-- Logo más grande -->
        <img src="${pageContext.request.contextPath}/img/LOGO.png" class="w-36 mx-auto mb-6">

        <!-- Iniciar Sesión -->
        <h2 class="text-xl font-bold text-white mb-6">Iniciar Sesión</h2>

        <!-- FORMULARIO -->
        <form onsubmit="login(event)" class="space-y-5">

            <!-- ROL -->
            <div>
                <label class="text-white font-semibold">Rol</label>
                <select id="rol" class="w-full mt-1 px-4 py-3 rounded-xl custom-select border border-white/30 focus:ring-2 focus:ring-blue-400 focus:outline-none">
                    <option value="" disabled selected>Selecciona tu rol</option>
                    <option value="admin">Administrador</option>
                    <option value="docente">Docente</option>
                    <option value="alumno">Alumno</option>
                </select>
            </div>

            <!-- CORREO -->
            <div>
                <label class="text-white font-semibold">Correo Institucional</label>
                <input type="email" id="email"
                       class="w-full mt-1 px-4 py-3 rounded-xl custom-input border border-white/30 focus:ring-2 focus:ring-blue-400 focus:outline-none"
                       placeholder="usuario@upla.edu.pe" required>
            </div>

            <!-- CONTRASEÑA -->
            <div>
                <label class="text-white font-semibold">Contraseña</label>
                <input type="password" id="password"
                       class="w-full mt-1 px-4 py-3 rounded-xl custom-input border border-white/30 focus:ring-2 focus:ring-blue-400 focus:outline-none"
                       placeholder="••••••••" required>
            </div>

            <!-- BOTÓN -->
            <button class="w-full bg-blue-800 hover:bg-blue-900 text-white py-3 rounded-xl shadow-lg transition-all font-semibold text-lg">
                Iniciar Sesión
            </button>

        </form>

        <!-- PIE -->
        <p class="text-center text-blue-300 text-xs mt-6">
            © 2025 Universidad Peruana Los Andes
        </p>

    </div>

    <script>
        function login(e) {
            e.preventDefault();

            const rol = document.getElementById("rol").value;
            const email = document.getElementById("email").value;
            const pass = document.getElementById("password").value;

            if (!rol) {
                alert("Por favor selecciona tu rol.");
                return;
            }

            if (rol === "admin" && email === "admin@upla.edu.pe" && pass === "admin123") {
                window.location.href = "admin.jsp";
            }
            else if (rol === "docente" && email === "docente@upla.edu.pe" && pass === "docente123") {
                window.location.href = "docente.jsp";
            }
            else if (rol === "alumno" && email === "alumno@upla.edu.pe" && pass === "alumno123") {
                window.location.href = "estudiante.jsp";
            }
            else {
                alert("❌ Tus Credenciales son incorrectas.");
            }
        }
    </script>

</body>
</html>



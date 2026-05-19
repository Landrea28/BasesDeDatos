<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
 <meta charset="UTF-8" />
 <meta name="viewport" content="width=device-width, initial-scale=1.0" />
 <title>Verduras de Temporada – FrescaTemporada</title>
 <style>
 *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
 :root {
 --verde-oscuro: #2d6a4f; --verde-medio: #40916c;
 --verde-claro: #74c69d; --crema: #f8f4e3;
 --naranja: #e76f51; --gris-suave: #f1f5f1;
 --sombra: 0 4px 18px rgba(0,0,0,.10); --radio: 12px;
 }
 body { font-family: 'Segoe UI', Arial, sans-serif; background: var(--crema); color: #1b1b1b; line-height: 1.6; }

 header { background: var(--verde-oscuro); position: sticky; top: 0; z-index: 100; box-shadow: var(--sombra); }
 .navbar { max-width: 1200px; margin: 0 auto; padding: 0 2rem; display: flex; align-items: center; justify-content: space-between; height: 70px; }
 .logo { display: flex; align-items: center; gap: .55rem; text-decoration: none; }
 .logo-icon { font-size: 2rem; }
 .logo-text { font-size: 1.4rem; font-weight: 700; color: #fff; }
 .logo-text span { color: var(--verde-claro); }
 nav ul { list-style: none; display: flex; gap: .2rem; }
 nav ul li a { display: block; padding: .5rem 1rem; border-radius: 8px; text-decoration: none; color: #e0f2e9; font-size: .95rem; font-weight: 500; transition: background .2s; }
 nav ul li a:hover, nav ul li a.active { background: var(--verde-medio); color: #fff; }
 .nav-sesion { display: flex; align-items: center; gap: .6rem; flex-shrink: 0; }
 .btn-login-nav { display: inline-flex; align-items: center; gap: .4rem; background: var(--naranja); color: #fff; padding: .42rem 1rem; border-radius: 999px; text-decoration: none; font-size: .85rem; font-weight: 700; transition: background .2s; white-space: nowrap; }
 .btn-login-nav:hover { background: #c75a3e; }
 .nav-usuario { display: none; align-items: center; gap: .5rem; color: #e0f2e9; font-size: .85rem; }
 .nav-usuario.visible { display: flex; }
 .nav-avatar { width: 30px; height: 30px; background: var(--verde-claro); border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: .85rem; font-weight: 700; color: var(--verde-oscuro); }
 .nav-salir { background: transparent; border: 1px solid #74c69d; color: #e0f2e9; border-radius: 999px; padding: .25rem .7rem; font-size: .78rem; font-family: inherit; cursor: pointer; transition: background .2s; }
 .nav-salir:hover { background: var(--verde-medio); }

 .page-hero {
 background: linear-gradient(135deg, #b7e4c7 0%, #95d5b2 100%);
 padding: 3.5rem 2rem; text-align: center;
 }
 .page-hero .icono-grande { font-size: 4rem; margin-bottom: .5rem; }
 .page-hero h1 { font-size: 2.4rem; color: var(--verde-oscuro); margin-bottom: .75rem; }
 .page-hero p { max-width: 650px; margin: 0 auto; font-size: 1.05rem; color: #1b4332; }

 .descripcion { max-width: 900px; margin: 3rem auto; padding: 2.5rem; background: #fff; border-radius: var(--radio); box-shadow: var(--sombra); }
 .descripcion h2 { color: var(--verde-oscuro); font-size: 1.5rem; margin-bottom: 1rem; }
 .descripcion p { color: #555; margin-bottom: 1rem; }
 .descripcion ul { padding-left: 1.5rem; color: #555; }
 .descripcion ul li { margin-bottom: .5rem; }

 /* TABLA DE VERDURAS */
 .tabla-seccion { max-width: 1100px; margin: 0 auto 4rem; padding: 0 2rem; }
 .tabla-seccion h2 { font-size: 1.7rem; color: var(--verde-oscuro); margin-bottom: .4rem; }
 .tabla-seccion .sub { color: #666; margin-bottom: 1.5rem; }

 table { width: 100%; border-collapse: collapse; background: #fff; border-radius: var(--radio); overflow: hidden; box-shadow: var(--sombra); }
 thead tr { background: var(--verde-oscuro); color: #fff; }
 thead th { padding: .9rem 1.2rem; text-align: left; font-size: .9rem; font-weight: 600; }
 tbody tr:nth-child(even) { background: #f6fbf8; }
 tbody tr:hover { background: #e8f5ee; }
 tbody td { padding: .8rem 1.2rem; font-size: .9rem; color: #444; border-bottom: 1px solid #e0ede6; }
 .badge-mes { display: inline-block; background: var(--verde-claro); color: var(--verde-oscuro); border-radius: 999px; padding: .15rem .65rem; font-size: .75rem; font-weight: 700; margin: .1rem; }
 .badge-ahora { background: #f4a261; color: #fff; }

 /* CATEGORÍAS */
 .categorias { background: var(--gris-suave); padding: 4rem 2rem; }
 .categorias h2 { text-align: center; font-size: 1.7rem; color: var(--verde-oscuro); margin-bottom: 2rem; }
 .cat-grid { max-width: 1100px; margin: 0 auto; display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1.2rem; }
 .cat-card { background: #fff; border-radius: var(--radio); padding: 1.5rem; text-align: center; box-shadow: var(--sombra); border-top: 4px solid var(--verde-medio); }
 .cat-card .emoji { font-size: 2.5rem; margin-bottom: .5rem; }
 .cat-card h3 { color: var(--verde-oscuro); font-size: .95rem; margin-bottom: .3rem; }
 .cat-card p { font-size: .82rem; color: #666; }

 footer { background: var(--verde-oscuro); color: #cce5d6; text-align: center; padding: 2rem 1rem; margin-top: 3rem; font-size: .9rem; }
 footer strong { color: #fff; }

 /* ── HAMBURGUESA / MENÚ MÓVIL ── */
 .hamburger {
 display: none; background: none; border: none; cursor: pointer;
 flex-direction: column; gap: 5px; padding: .45rem; border-radius: 6px;
 transition: background .2s; align-items: center;
 }
 .hamburger:hover { background: rgba(255,255,255,.12); }
 .hamburger span {
 display: block; width: 24px; height: 3px; background: #fff;
 border-radius: 2px; transition: transform .3s, opacity .3s;
 }
 .hamburger.abierto span:nth-child(1) { transform: translateY(8px) rotate(45deg); }
 .hamburger.abierto span:nth-child(2) { opacity: 0; }
 .hamburger.abierto span:nth-child(3) { transform: translateY(-8px) rotate(-45deg); }
 .nav-mobile {
 display: none; position: fixed;
 top: 0; left: 0; right: 0; bottom: 0; z-index: 299;
 }
 .nav-mobile.visible { display: block; }
 .nav-mobile-backdrop {
 position: absolute; top: 0; left: 0; right: 0; bottom: 0;
 background: rgba(0,0,0,.52);
 }
 .nav-mobile-panel {
 position: absolute; top: 0; left: 0;
 width: 270px; height: 100%; overflow-y: auto;
 background: var(--verde-oscuro);
 padding: 1.4rem 1.1rem;
 box-shadow: 4px 0 20px rgba(0,0,0,.3);
 }
 .nav-mobile-logo {
 display: flex; align-items: center; gap: .55rem;
 text-decoration: none;
 padding-bottom: 1rem; margin-bottom: .7rem;
 border-bottom: 1px solid rgba(255,255,255,.18);
 }
 .nav-mobile-logo .mi { font-size: 1.55rem; }
 .nav-mobile-logo .mt { font-size: 1.05rem; font-weight: 700; color: #fff; }
 .nav-mobile-logo .mt span { color: var(--verde-claro); }
 .nav-mobile-panel a {
 display: block; padding: .7rem .9rem; margin-bottom: .1rem;
 color: #e0f2e9; text-decoration: none;
 border-radius: 8px; font-size: .93rem; font-weight: 500;
 transition: background .2s;
 }
 .nav-mobile-panel a:hover, .nav-mobile-panel a.active {
 background: var(--verde-medio); color: #fff;
 }
 @media (max-width: 768px) {
 .page-hero h1 { font-size: 1.8rem; }
 table { font-size: .79rem; }
 nav { display: none; }
 .hamburger { display: flex; }
 .navbar { padding: 0 1rem; }
 .nav-sesion .btn-login-nav { font-size: .78rem; padding: .32rem .65rem; }
 .nav-sesion #navNombre { display: none; }
 }
 @media (max-width: 480px) {
 .page-hero h1 { font-size: 1.5rem; }
 .cat-grid { grid-template-columns: repeat(2, 1fr); }
 table thead th:last-child, table tbody td:last-child { display: none; }
 }
 </style>
</head>
<body>

 <header>
 <div class="navbar">
 <a href="index.jsp" class="logo" title="FrescaTemporada – Ir al inicio">
 <span class="logo-icon"></span>
 <span class="logo-text">Fresca<span>Temporada</span></span>
 </a>
 <button class="hamburger" onclick="toggleMenu()" title="Abrir menú de navegación" aria-label="Abrir menú de navegación">
 <span></span><span></span><span></span>
 </button>
 <nav>
 <ul>
 <li><a href="index.jsp" title="Inicio – Página principal de FrescaTemporada">Inicio</a></li>
 <li><a href="frutas.html" title="Frutas – Calendario de frutas de temporada por mes">Frutas</a></li>
 <li><a href="verduras.html" class="active" title="Verduras – Guía de hortalizas de temporada">Verduras</a></li>
 <li><a href="nutricion.html" title="Nutrición – Vitaminas, minerales y beneficios para la salud">Nutrición</a></li>
 <li><a href="sostenible.html" title="Consumo Sostenible – Consejos para reducir el desperdicio y comprar local">Consumo Sostenible</a></li>
 <li><a href="recetas.html" title="Recetas – Platos deliciosos con ingredientes de temporada">Recetas</a></li>
 </ul>
 </nav>
 <div class="nav-sesion">
 <div class="nav-usuario" id="navUsuario"><div class="nav-avatar" id="navAvatar">U</div><span id="navNombre"></span><button class="nav-salir" onclick="navCerrarSesion()" title="Cerrar sesión – Salir de tu cuenta">Salir</button></div>
 <a href="login.html" class="btn-login-nav" id="btnIniciarSesion" title="Iniciar sesión – Acceder o crear tu cuenta"> Iniciar sesión</a>
 </div>
 </div>
 </header>

 <!-- ── MENÚ MÓVIL ── -->
 <div class="nav-mobile" id="navMobile">
 <div class="nav-mobile-backdrop" onclick="cerrarMenu()"></div>
 <div class="nav-mobile-panel">
 <a href="index.jsp" class="nav-mobile-logo" title="FrescaTemporada – Ir al inicio">
 <span class="mi"></span>
 <span class="mt">Fresca<span>Temporada</span></span>
 </a>
 <a href="index.jsp" title="Inicio – Página principal de FrescaTemporada"> Inicio</a>
 <a href="frutas.html" title="Frutas – Calendario de frutas de temporada por mes"> Frutas</a>
 <a href="verduras.html" class="active" title="Verduras – Guía de hortalizas de temporada"> Verduras</a>
 <a href="nutricion.html" title="Nutrición – Vitaminas, minerales y beneficios para la salud"> Nutrición</a>
 <a href="sostenible.html" title="Consumo Sostenible – Consejos para un consumo responsable"> Consumo Sostenible</a>
 <a href="recetas.html" title="Recetas – Platos deliciosos con ingredientes de temporada"> Recetas</a>
 <a href="login.html" title="Mi cuenta – Iniciar sesión o crear una cuenta nueva"> Mi Cuenta</a>
 </div>
 </div>

 <script>(function(){var s=JSON.parse(sessionStorage.getItem('ft_sesion')||localStorage.getItem('ft_sesion')||'null');if(s){document.getElementById('navUsuario').classList.add('visible');var btn=document.getElementById('btnIniciarSesion');btn.textContent=' Mi Dashboard';btn.href='dashboard.html';document.getElementById('navNombre').textContent=s.nombre||s.usuario;document.getElementById('navAvatar').textContent=(s.nombre||s.usuario).charAt(0).toUpperCase();}})();function navCerrarSesion(){sessionStorage.removeItem('ft_sesion');localStorage.removeItem('ft_sesion');location.reload();}function toggleMenu(){var b=document.querySelector('.hamburger');var p=document.getElementById('navMobile');b.classList.toggle('abierto');p.classList.toggle('visible');document.body.style.overflow=p.classList.contains('visible')?'hidden':'';}function cerrarMenu(){document.querySelector('.hamburger').classList.remove('abierto');document.getElementById('navMobile').classList.remove('visible');document.body.style.overflow='';}</script>

 <div class="page-hero">
 <div class="icono-grande"></div>
 <h1>Verduras de Temporada</h1>
 <p>
 Guía completa de hortalizas y verduras disponibles en cada época del año.
 Aprende a elegir los mejores productos locales, frescos y llenos de nutrientes.
 </p>
 </div>

 <div class="descripcion">
 <h2>¿Qué encontrarás en esta sección?</h2>
 <p>
 <strong>Verduras de Temporada</strong> es tu guía para identificar qué hortalizas
 y vegetales se cultivan de forma natural durante cada mes. Aquí encontrarás:
 </p>
 <ul>
 <li>Un listado completo de verduras organizadas por mes de disponibilidad óptima.</li>
 <li>Categorías de verduras: hoja verde, raíces, crucíferas, bulbos y más.</li>
 <li>Consejos de selección: cómo elegir el mejor ejemplar en el mercado.</li>
 <li>Información sobre almacenamiento correcto para conservar frescura y nutrientes.</li>
 <li>Comparativa de valor nutricional por tipo de verdura para orientar tu elección.</li>
 </ul>
 <p style="margin-top:.5rem;">
 Consumir verduras de temporada garantiza que el producto llegó a tu mesa
 en su estado natural, sin cámaras de maduración artificial ni viajes
 transcontinentales que reducen su calidad y valor nutritivo.
 </p>
 </div>

 <!-- TABLA -->
 <div class="tabla-seccion">
 <h2> Verduras por mes</h2>
 <p class="sub">Consulta la disponibilidad de cada verdura a lo largo del año. <strong>Negro negrita = disponible este mes (Marzo)</strong></p>
 <table>
 <thead>
 <tr>
 <th>Verdura</th>
 <th>Temporada principal</th>
 <th>Meses disponibles</th>
 <th>Nota de consumo</th>
 </tr>
 </thead>
 <tbody>
 <tr>
 <td> Espinaca</td>
 <td><strong>Invierno–Primavera</strong></td>
 <td>
 <span class="badge-mes">Ene</span><span class="badge-mes">Feb</span>
 <span class="badge-mes badge-ahora">Mar</span><span class="badge-mes">Abr</span>
 <span class="badge-mes">Nov</span><span class="badge-mes">Dic</span>
 </td>
 <td>Ricas en hierro y ácido fólico</td>
 </tr>
 <tr>
 <td> Zanahoria</td>
 <td><strong>Todo el año</strong></td>
 <td>
 <span class="badge-mes badge-ahora">Mar</span><span class="badge-mes">Todo el año</span>
 </td>
 <td>Pico de dulzor en meses fríos</td>
 </tr>
 <tr>
 <td> Puerro</td>
 <td><strong>Otoño–Invierno</strong></td>
 <td>
 <span class="badge-mes">Oct</span><span class="badge-mes">Nov</span>
 <span class="badge-mes">Dic</span><span class="badge-mes">Ene</span>
 <span class="badge-mes">Feb</span><span class="badge-mes badge-ahora">Mar</span>
 </td>
 <td>Sabor suave, ideal en sopas</td>
 </tr>
 <tr>
 <td> Alcachofa</td>
 <td><strong>Primavera</strong></td>
 <td>
 <span class="badge-mes badge-ahora">Mar</span><span class="badge-mes">Abr</span>
 <span class="badge-mes">May</span>
 </td>
 <td>Depurativa y antioxidante</td>
 </tr>
 <tr>
 <td> Brócoli</td>
 <td><strong>Otoño–Primavera</strong></td>
 <td>
 <span class="badge-mes">Sep</span><span class="badge-mes">Oct</span>
 <span class="badge-mes">Nov</span><span class="badge-mes">Dic</span>
 <span class="badge-mes badge-ahora">Mar</span><span class="badge-mes">Abr</span>
 </td>
 <td>Alto en vitamina C y K</td>
 </tr>
 <tr>
 <td> Acelga</td>
 <td><strong>Primavera–Otoño</strong></td>
 <td>
 <span class="badge-mes badge-ahora">Mar</span><span class="badge-mes">Abr</span>
 <span class="badge-mes">May</span><span class="badge-mes">Sep</span>
 <span class="badge-mes">Oct</span>
 </td>
 <td>Fuente de magnesio y vitamina A</td>
 </tr>
 <tr>
 <td> Tomate</td>
 <td><strong>Verano</strong></td>
 <td>
 <span class="badge-mes">Jun</span><span class="badge-mes">Jul</span>
 <span class="badge-mes">Ago</span><span class="badge-mes">Sep</span>
 </td>
 <td>Rico en licopeno y vitamina C</td>
 </tr>
 <tr>
 <td> Pimiento</td>
 <td><strong>Verano–Otoño</strong></td>
 <td>
 <span class="badge-mes">Jul</span><span class="badge-mes">Ago</span>
 <span class="badge-mes">Sep</span><span class="badge-mes">Oct</span>
 </td>
 <td>Gran fuente de vitamina C</td>
 </tr>
 <tr>
 <td> Ajo</td>
 <td><strong>Primavera–Verano</strong></td>
 <td>
 <span class="badge-mes">May</span><span class="badge-mes">Jun</span>
 <span class="badge-mes">Jul</span>
 </td>
 <td>Propiedades antimicrobianas</td>
 </tr>
 <tr>
 <td> Calabacín</td>
 <td><strong>Verano</strong></td>
 <td>
 <span class="badge-mes">Jun</span><span class="badge-mes">Jul</span>
 <span class="badge-mes">Ago</span>
 </td>
 <td>Bajo en calorías, alto en agua</td>
 </tr>
 </tbody>
 </table>
 </div>

 <!-- CATEGORÍAS -->
 <section class="categorias">
 <h2>Categorías de verduras</h2>
 <div class="cat-grid">
 <div class="cat-card">
 <div class="emoji"></div>
 <h3>Hojas verdes</h3>
 <p>Espinaca, acelga, lechuga. Ricas en hierro, calcio y vitaminas.</p>
 </div>
 <div class="cat-card">
 <div class="emoji"></div>
 <h3>Raíces y tubérculos</h3>
 <p>Zanahoria, remolacha, rábano. Gran aporte de hidratos y minerales.</p>
 </div>
 <div class="cat-card">
 <div class="emoji"></div>
 <h3>Crucíferas</h3>
 <p>Brócoli, coliflor, col. Propiedades anticancerígenas y depurativas.</p>
 </div>
 <div class="cat-card">
 <div class="emoji"></div>
 <h3>Bulbos</h3>
 <p>Cebolla, ajo, puerro. Antioxidantes naturales y refuerzo inmune.</p>
 </div>
 <div class="cat-card">
 <div class="emoji"></div>
 <h3>Frutos-verdura</h3>
 <p>Tomate, pimiento, calabacín. Alto contenido en vitamina C y licopeno.</p>
 </div>
 </div>
 </section>

 <footer>
 <p><strong>FrescaTemporada</strong> — Come mejor, vive mejor </p>
 <p style="margin-top:.4rem; font-size:.8rem;">Proyecto académico · Diseño de Interfaces de Usuario · 2026</p>
 </footer>

</body>
</html>


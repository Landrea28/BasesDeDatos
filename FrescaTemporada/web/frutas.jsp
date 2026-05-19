<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
 <meta charset="UTF-8" />
 <meta name="viewport" content="width=device-width, initial-scale=1.0" />
 <title>Frutas de Temporada – FrescaTemporada</title>
 <style>
 *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
 :root {
 --verde-oscuro: #2d6a4f; --verde-medio: #40916c;
 --verde-claro: #74c69d; --crema: #f8f4e3;
 --naranja: #e76f51; --gris-suave: #f1f5f1;
 --sombra: 0 4px 18px rgba(0,0,0,.10); --radio: 12px;
 }
 body { font-family: 'Segoe UI', Arial, sans-serif; background: var(--crema); color: #1b1b1b; line-height: 1.6; }

 /* NAV */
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

 /* HERO SECCIÓN */
 .page-hero {
 background: linear-gradient(135deg, #d8f3dc 0%, #b7e4c7 100%);
 padding: 3.5rem 2rem;
 text-align: center;
 }
 .page-hero .icono-grande { font-size: 4rem; margin-bottom: .5rem; }
 .page-hero h1 { font-size: 2.4rem; color: var(--verde-oscuro); margin-bottom: .75rem; }
 .page-hero p { max-width: 650px; margin: 0 auto; font-size: 1.05rem; color: #3a5a40; }

 /* DESCRIPCIÓN */
 .descripcion {
 max-width: 900px; margin: 3rem auto; padding: 0 2rem;
 background: #fff; border-radius: var(--radio);
 box-shadow: var(--sombra); padding: 2.5rem;
 }
 .descripcion h2 { color: var(--verde-oscuro); font-size: 1.5rem; margin-bottom: 1rem; }
 .descripcion p { color: #555; margin-bottom: 1rem; font-size: 1rem; }
 .descripcion ul { padding-left: 1.5rem; color: #555; }
 .descripcion ul li { margin-bottom: .5rem; }

 /* CALENDARIO */
 .calendario { max-width: 1100px; margin: 0 auto 4rem; padding: 0 2rem; }
 .calendario h2 { font-size: 1.7rem; color: var(--verde-oscuro); margin-bottom: .4rem; }
 .calendario .sub { color: #666; margin-bottom: 2rem; }

 .mes-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1.2rem; }
 .mes-card {
 background: #fff; border-radius: var(--radio); padding: 1.2rem;
 box-shadow: var(--sombra); border-top: 4px solid var(--verde-medio);
 }
 .mes-card h3 { font-size: .95rem; color: var(--verde-oscuro); margin-bottom: .7rem; font-weight: 700; }
 .mes-card h3.activo { color: var(--naranja); }
 .chips { display: flex; flex-wrap: wrap; gap: .4rem; }
 .chip {
 background: var(--gris-suave); border: 1px solid #d0e8d8; border-radius: 999px;
 padding: .25rem .7rem; font-size: .78rem; color: var(--verde-oscuro); font-weight: 500;
 }
 .chip.destacado { background: #fff3cd; border-color: #f9c74f; color: #7d5a00; }

 /* DESTACADOS */
 .destacados { background: var(--gris-suave); padding: 4rem 2rem; }
 .destacados h2 { text-align: center; font-size: 1.7rem; color: var(--verde-oscuro); margin-bottom: .4rem; }
 .destacados .sub { text-align: center; color: #666; margin-bottom: 2rem; }
 .frutas-grid { max-width: 1100px; margin: 0 auto; display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1.5rem; }
 .fruta-card {
 background: #fff; border-radius: var(--radio); padding: 1.8rem 1.2rem;
 text-align: center; box-shadow: var(--sombra); transition: transform .2s;
 }
 .fruta-card:hover { transform: translateY(-5px); }
 .fruta-card .emoji { font-size: 3rem; margin-bottom: .5rem; }
 .fruta-card h3 { color: var(--verde-oscuro); font-size: 1rem; margin-bottom: .4rem; }
 .fruta-card p { font-size: .85rem; color: #666; }
 .tag-mes { display: inline-block; background: var(--verde-claro); color: var(--verde-oscuro); border-radius: 999px; padding: .15rem .7rem; font-size: .75rem; font-weight: 700; margin-top: .5rem; }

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
 .mes-grid { grid-template-columns: repeat(2, 1fr); }
 nav { display: none; }
 .hamburger { display: flex; }
 .navbar { padding: 0 1rem; }
 .nav-sesion .btn-login-nav { font-size: .78rem; padding: .32rem .65rem; }
 .nav-sesion #navNombre { display: none; }
 }
 @media (max-width: 480px) {
 .page-hero h1 { font-size: 1.5rem; }
 .mes-grid { grid-template-columns: 1fr; }
 .frutas-grid { grid-template-columns: repeat(2, 1fr); }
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
 <li><a href="frutas.html" class="active" title="Frutas – Calendario de frutas de temporada por mes">Frutas</a></li>
 <li><a href="verduras.html" title="Verduras – Guía de hortalizas de temporada">Verduras</a></li>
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
 <a href="frutas.html" class="active" title="Frutas – Calendario de frutas de temporada por mes"> Frutas</a>
 <a href="verduras.html" title="Verduras – Guía de hortalizas de temporada"> Verduras</a>
 <a href="nutricion.html" title="Nutrición – Vitaminas, minerales y beneficios para la salud"> Nutrición</a>
 <a href="sostenible.html" title="Consumo Sostenible – Consejos para un consumo responsable"> Consumo Sostenible</a>
 <a href="recetas.html" title="Recetas – Platos deliciosos con ingredientes de temporada"> Recetas</a>
 <a href="login.html" title="Mi cuenta – Iniciar sesión o crear una cuenta nueva"> Mi Cuenta</a>
 </div>
 </div>

 <script>(function(){var s=JSON.parse(sessionStorage.getItem('ft_sesion')||localStorage.getItem('ft_sesion')||'null');if(s){document.getElementById('navUsuario').classList.add('visible');var btn=document.getElementById('btnIniciarSesion');btn.textContent=' Mi Dashboard';btn.href='dashboard.html';document.getElementById('navNombre').textContent=s.nombre||s.usuario;document.getElementById('navAvatar').textContent=(s.nombre||s.usuario).charAt(0).toUpperCase();}})();function navCerrarSesion(){sessionStorage.removeItem('ft_sesion');localStorage.removeItem('ft_sesion');location.reload();}function toggleMenu(){var b=document.querySelector('.hamburger');var p=document.getElementById('navMobile');b.classList.toggle('abierto');p.classList.toggle('visible');document.body.style.overflow=p.classList.contains('visible')?'hidden':'';}function cerrarMenu(){document.querySelector('.hamburger').classList.remove('abierto');document.getElementById('navMobile').classList.remove('visible');document.body.style.overflow='';}</script>

 <!-- HERO -->
 <div class="page-hero">
 <div class="icono-grande"></div>
 <h1>Frutas de Temporada</h1>
 <p>
 Conoce qué frutas están en su punto máximo de madurez, sabor y valor nutritivo
 en cada mes del año. Comprar fruta de temporada es más económico, más sabroso
 y mucho más sostenible para el planeta.
 </p>
 </div>

 <!-- DESCRIPCIÓN DE LA SECCIÓN -->
 <div class="descripcion">
 <h2>¿De qué trata esta sección?</h2>
 <p>
 En <strong>Frutas de Temporada</strong> encontrarás un calendario mensual con
 las frutas que se producen de forma natural durante cada época del año en tu
 región. Esta información te ayuda a:
 </p>
 <ul>
 <li>Elegir frutas en su mejor estado nutricional, con mayor concentración de vitaminas y antioxidantes.</li>
 <li>Ahorrar dinero: la fruta de temporada abunda en el mercado y su precio baja considerablemente.</li>
 <li>Apoyar a los productores locales y reducir la huella de carbono del transporte.</li>
 <li>Disfrutar de sabores más intensos y texturas óptimas al comer la fruta en su momento justo.</li>
 <li>Variar tu dieta a lo largo del año de manera natural y equilibrada.</li>
 </ul>
 </div>

 <!-- CALENDARIO POR MESES -->
 <div class="calendario">
 <h2> Calendario anual de frutas</h2>
 <p class="sub">Las frutas marcadas en amarillo corresponden al mes de <strong>Marzo</strong> (temporada actual)</p>
 <div class="mes-grid">

 <div class="mes-card">
 <h3>Enero</h3>
 <div class="chips">
 <span class="chip">Naranja</span><span class="chip">Mandarina</span>
 <span class="chip">Pera</span><span class="chip">Kiwi</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Febrero</h3>
 <div class="chips">
 <span class="chip">Fresa</span><span class="chip">Naranja</span>
 <span class="chip">Limón</span><span class="chip">Aguacate</span>
 </div>
 </div>

 <div class="mes-card">
 <h3 class="activo">Marzo Ahora</h3>
 <div class="chips">
 <span class="chip destacado">Fresa</span><span class="chip destacado">Naranja</span>
 <span class="chip destacado">Kiwi</span><span class="chip destacado">Limón</span>
 <span class="chip destacado">Mandarina</span><span class="chip destacado">Aguacate</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Abril</h3>
 <div class="chips">
 <span class="chip">Fresa</span><span class="chip">Cereza</span>
 <span class="chip">Níspero</span><span class="chip">Mango</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Mayo</h3>
 <div class="chips">
 <span class="chip">Cereza</span><span class="chip">Albaricoque</span>
 <span class="chip">Níspero</span><span class="chip">Sandía</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Junio</h3>
 <div class="chips">
 <span class="chip">Albaricoque</span><span class="chip">Melocotón</span>
 <span class="chip">Sandía</span><span class="chip">Higo</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Julio</h3>
 <div class="chips">
 <span class="chip">Melocotón</span><span class="chip">Frambuesa</span>
 <span class="chip">Ciruela</span><span class="chip">Higo</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Agosto</h3>
 <div class="chips">
 <span class="chip">Uva</span><span class="chip">Higo</span>
 <span class="chip">Pera</span><span class="chip">Sandía</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Septiembre</h3>
 <div class="chips">
 <span class="chip">Uva</span><span class="chip">Manzana</span>
 <span class="chip">Pera</span><span class="chip">Granada</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Octubre</h3>
 <div class="chips">
 <span class="chip">Manzana</span><span class="chip">Membrillo</span>
 <span class="chip">Caqui</span><span class="chip">Granada</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Noviembre</h3>
 <div class="chips">
 <span class="chip">Naranja</span><span class="chip">Mandarina</span>
 <span class="chip">Caqui</span><span class="chip">Kiwi</span>
 </div>
 </div>

 <div class="mes-card">
 <h3>Diciembre</h3>
 <div class="chips">
 <span class="chip">Naranja</span><span class="chip">Mandarina</span>
 <span class="chip">Pera</span><span class="chip">Uva</span>
 </div>
 </div>

 </div>
 </div>

 <!-- FRUTAS DESTACADAS DEL MES -->
 <section class="destacados">
 <h2> Frutas destacadas este mes</h2>
 <p class="sub">Las mejores opciones para consumir en Marzo</p>
 <div class="frutas-grid">

 <div class="fruta-card">
 <div class="emoji"></div>
 <h3>Fresa</h3>
 <p>Rica en vitamina C, ácido fólico y antioxidantes. Perfecta para ensaladas y postres.</p>
 <span class="tag-mes">Marzo – Mayo</span>
 </div>

 <div class="fruta-card">
 <div class="emoji"></div>
 <h3>Naranja</h3>
 <p>Fuente principal de vitamina C. Ideal para jugos naturales y consumo directo.</p>
 <span class="tag-mes">Nov – Abril</span>
 </div>

 <div class="fruta-card">
 <div class="emoji"></div>
 <h3>Kiwi</h3>
 <p>Alto contenido de vitaminas C y E. Excelente para el sistema inmune y la piel.</p>
 <span class="tag-mes">Ene – Abril</span>
 </div>

 <div class="fruta-card">
 <div class="emoji"></div>
 <h3>Limón</h3>
 <p>Potente fuente de vitamina C y flavonoides. Usos culinarios y medicinales ampios.</p>
 <span class="tag-mes">Todo el año</span>
 </div>

 <div class="fruta-card">
 <div class="emoji"></div>
 <h3>Aguacate</h3>
 <p>Repleto de grasas saludables (omega-9), potasio y vitaminas del grupo B.</p>
 <span class="tag-mes">Feb – Abril</span>
 </div>

 </div>
 </section>

 <footer>
 <p><strong>FrescaTemporada</strong> — Come mejor, vive mejor </p>
 <p style="margin-top:.4rem; font-size:.8rem;">Proyecto académico · Diseño de Interfaces de Usuario · 2026</p>
 </footer>

</body>
</html>


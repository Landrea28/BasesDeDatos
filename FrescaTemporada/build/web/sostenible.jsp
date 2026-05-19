<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
 <meta charset="UTF-8" />
 <meta name="viewport" content="width=device-width, initial-scale=1.0" />
 <title>Consumo Sostenible – FrescaTemporada</title>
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
 background: linear-gradient(135deg, #d8f3dc 0%, #52b788 100%);
 padding: 3.5rem 2rem; text-align: center;
 }
 .page-hero .icono-grande { font-size: 4rem; margin-bottom: .5rem; }
 .page-hero h1 { font-size: 2.4rem; color: #1b4332; margin-bottom: .75rem; }
 .page-hero p { max-width: 650px; margin: 0 auto; font-size: 1.05rem; color: #1b4332; }

 .descripcion { max-width: 900px; margin: 3rem auto; padding: 2.5rem; background: #fff; border-radius: var(--radio); box-shadow: var(--sombra); }
 .descripcion h2 { color: var(--verde-oscuro); font-size: 1.5rem; margin-bottom: 1rem; }
 .descripcion p { color: #555; margin-bottom: 1rem; }
 .descripcion ul { padding-left: 1.5rem; color: #555; }
 .descripcion ul li { margin-bottom: .5rem; }

 /* CONSEJOS */
 .consejos { max-width: 1100px; margin: 0 auto 4rem; padding: 0 2rem; }
 .consejos h2 { font-size: 1.7rem; color: var(--verde-oscuro); margin-bottom: .4rem; }
 .consejos .sub { color: #666; margin-bottom: 2rem; }
 .consejos-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 1.4rem; }
 .consejo-card {
 background: #fff; border-radius: var(--radio); padding: 1.8rem 1.5rem;
 box-shadow: var(--sombra); border-left: 5px solid var(--verde-medio);
 }
 .consejo-card .num { font-size: 2rem; font-weight: 900; color: var(--verde-claro); line-height: 1; margin-bottom: .4rem; }
 .consejo-card h3 { font-size: 1rem; color: var(--verde-oscuro); margin-bottom: .5rem; }
 .consejo-card p { font-size: .88rem; color: #666; }

 /* IMPACTO */
 .impacto { background: var(--verde-oscuro); padding: 4rem 2rem; color: #fff; }
 .impacto h2 { text-align: center; font-size: 1.7rem; margin-bottom: .4rem; }
 .impacto .sub { text-align: center; color: var(--verde-claro); margin-bottom: 2rem; }
 .stats-grid { max-width: 900px; margin: 0 auto; display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1.5rem; }
 .stat { background: rgba(255,255,255,.1); border-radius: var(--radio); padding: 1.5rem; text-align: center; }
 .stat .numero { font-size: 2.5rem; font-weight: 900; color: var(--verde-claro); }
 .stat p { font-size: .88rem; color: #cce5d6; margin-top: .3rem; }

 /* ACCIONES */
 .acciones { background: var(--gris-suave); padding: 4rem 2rem; }
 .acciones h2 { text-align: center; font-size: 1.7rem; color: var(--verde-oscuro); margin-bottom: 2rem; }
 .acc-grid { max-width: 1100px; margin: 0 auto; display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 1.2rem; }
 .acc-card { background: #fff; border-radius: var(--radio); padding: 1.5rem; text-align: center; box-shadow: var(--sombra); }
 .acc-card .emoji { font-size: 2.4rem; margin-bottom: .5rem; }
 .acc-card h3 { font-size: .95rem; color: var(--verde-oscuro); margin-bottom: .3rem; }
 .acc-card p { font-size: .82rem; color: #666; }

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
 .consejos-grid { grid-template-columns: repeat(2, 1fr); }
 nav { display: none; }
 .hamburger { display: flex; }
 .navbar { padding: 0 1rem; }
 .nav-sesion .btn-login-nav { font-size: .78rem; padding: .32rem .65rem; }
 .nav-sesion #navNombre { display: none; }
 }
 @media (max-width: 480px) {
 .page-hero h1 { font-size: 1.5rem; }
 .consejos-grid { grid-template-columns: 1fr; }
 .acc-grid { grid-template-columns: repeat(2, 1fr); }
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
 <li><a href="verduras.html" title="Verduras – Guía de hortalizas de temporada">Verduras</a></li>
 <li><a href="nutricion.html" title="Nutrición – Vitaminas, minerales y beneficios para la salud">Nutrición</a></li>
 <li><a href="sostenible.html" class="active" title="Consumo Sostenible – Consejos para reducir el desperdicio y comprar local">Consumo Sostenible</a></li>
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
 <a href="verduras.html" title="Verduras – Guía de hortalizas de temporada"> Verduras</a>
 <a href="nutricion.html" title="Nutrición – Vitaminas, minerales y beneficios para la salud"> Nutrición</a>
 <a href="sostenible.html" class="active" title="Consumo Sostenible – Consejos para un consumo responsable"> Consumo Sostenible</a>
 <a href="recetas.html" title="Recetas – Platos deliciosos con ingredientes de temporada"> Recetas</a>
 <a href="login.html" title="Mi cuenta – Iniciar sesión o crear una cuenta nueva"> Mi Cuenta</a>
 </div>
 </div>

 <script>(function(){var s=JSON.parse(sessionStorage.getItem('ft_sesion')||localStorage.getItem('ft_sesion')||'null');if(s){document.getElementById('navUsuario').classList.add('visible');var btn=document.getElementById('btnIniciarSesion');btn.textContent=' Mi Dashboard';btn.href='dashboard.html';document.getElementById('navNombre').textContent=s.nombre||s.usuario;document.getElementById('navAvatar').textContent=(s.nombre||s.usuario).charAt(0).toUpperCase();}})();function navCerrarSesion(){sessionStorage.removeItem('ft_sesion');localStorage.removeItem('ft_sesion');location.reload();}function toggleMenu(){var b=document.querySelector('.hamburger');var p=document.getElementById('navMobile');b.classList.toggle('abierto');p.classList.toggle('visible');document.body.style.overflow=p.classList.contains('visible')?'hidden':'';}function cerrarMenu(){document.querySelector('.hamburger').classList.remove('abierto');document.getElementById('navMobile').classList.remove('visible');document.body.style.overflow='';}</script>

 <div class="page-hero">
 <div class="icono-grande"></div>
 <h1>Consumo Sostenible</h1>
 <p>
 Pequeñas decisiones de compra y consumo pueden generar un gran impacto en el
 medioambiente. Aprende a alimentarte bien sin comprometer el planeta.
 </p>
 </div>

 <div class="descripcion">
 <h2>¿Por qué es importante esta sección?</h2>
 <p>
 El sistema agroalimentario representa cerca del <strong>26% de las emisiones
 globales de CO₂</strong>. Elegir qué, dónde y cómo compramos los alimentos tiene
 consecuencias directas sobre el clima, el agua y la biodiversidad.
 </p>
 <p>
 En <strong>Consumo Sostenible</strong> encontrarás:
 </p>
 <ul>
 <li>Consejos prácticos para reducir el desperdicio de frutas y verduras en el hogar.</li>
 <li>Guía para comprar en mercados locales y de temporada reduciendo la huella de carbono.</li>
 <li>Cómo el consumo de productos de temporada beneficia a los agricultores locales.</li>
 <li>Técnicas de conservación y aprovechamiento total del alimento (hojas, tallos, cáscaras).</li>
 <li>Indicadores del impacto ambiental de tus hábitos alimenticios y cómo mejorarlos.</li>
 </ul>
 </div>

 <!-- CONSEJOS PRÁCTICOS -->
 <div class="consejos">
 <h2> 6 Consejos esenciales</h2>
 <p class="sub">Acciones concretas que puedes aplicar desde hoy mismo</p>
 <div class="consejos-grid">

 <div class="consejo-card">
 <div class="num">01</div>
 <h3>Compra lo que necesitas</h3>
 <p>Planifica tus comidas semanalmente antes de ir al mercado. Evita la compra impulsiva que lleva al desperdicio de alimentos.</p>
 </div>

 <div class="consejo-card">
 <div class="num">02</div>
 <h3>Elige productos locales</h3>
 <p>Los alimentos locales recorren menos kilómetros hasta tu mesa, reduciendo las emisiones de transporte y apoyando a productores cercanos.</p>
 </div>

 <div class="consejo-card">
 <div class="num">03</div>
 <h3>Consume la temporada</h3>
 <p>Las frutas y verduras fuera de temporada requieren invernaderos con alta energía o vuelos de carga internacional para llegar a ti.</p>
 </div>

 <div class="consejo-card">
 <div class="num">04</div>
 <h3>Aprovecha todo el alimento</h3>
 <p>Las hojas de zanahoria, los tallos de brócoli y las cáscaras de manzana son nutritivos. Úsalos en caldos, smoothies o compost.</p>
 </div>

 <div class="consejo-card">
 <div class="num">05</div>
 <h3>Almacena correctamente</h3>
 <p>Conoce qué va en la nevera y qué no. Un mal almacenamiento es la primera causa de desperdicio doméstico de frutas y verduras.</p>
 </div>

 <div class="consejo-card">
 <div class="num">06</div>
 <h3>Prefiere envase mínimo</h3>
 <p>Compra a granel cuando sea posible. El exceso de envases plásticos en frutas y verduras genera millones de toneladas de residuos anuales.</p>
 </div>

 </div>
 </div>

 <!-- DATOS DE IMPACTO -->
 <section class="impacto">
 <h2> El impacto en números</h2>
 <p class="sub">Lo que genera nuestro sistema alimentario actual</p>
 <div class="stats-grid">
 <div class="stat">
 <div class="numero">1/3</div>
 <p>De todos los alimentos producidos en el mundo se desperdicia cada año</p>
 </div>
 <div class="stat">
 <div class="numero">8%</div>
 <p>De las emisiones globales provienen del desperdicio de alimentos</p>
 </div>
 <div class="stat">
 <div class="numero">50%</div>
 <p>Menos emisiones genera consumir productos de temporada vs. importados</p>
 </div>
 <div class="stat">
 <div class="numero">70%</div>
 <p>Del agua dulce mundial se usa en agricultura</p>
 </div>
 </div>
 </section>

 <!-- ACCIONES DEL CONSUMIDOR -->
 <section class="acciones">
 <h2> Cómo actuar en el día a día</h2>
 <div class="acc-grid">
 <div class="acc-card"><div class="emoji"></div><h3>Mercados de barrio</h3><p>Prioriza tiendas locales y mercados de productores frente a supermercados con producto de importación.</p></div>
 <div class="acc-card"><div class="emoji"></div><h3>Encurtir y conservar</h3><p>Encurtidos, mermeladas y deshidratados permiten conservar excedentes de temporada durante meses.</p></div>
 <div class="acc-card"><div class="emoji"></div><h3>Huerto en casa</h3><p>Incluso una maceta de hierbas aromáticas o tomates cherry reduce tu huella y te conecta con el alimento.</p></div>
 <div class="acc-card"><div class="emoji"></div><h3>Compra de proximidad</h3><p>Desplázate andando o en bici al mercado cuando sea posible. Cada trayecto en coche suma emisiones.</p></div>
 <div class="acc-card"><div class="emoji"></div><h3>Compost doméstico</h3><p>Transforma los restos orgánicos en abono. Reduce hasta un 30% los residuos del hogar.</p></div>
 </div>
 </section>

 <footer>
 <p><strong>FrescaTemporada</strong> — Come mejor, vive mejor </p>
 <p style="margin-top:.4rem; font-size:.8rem;">Proyecto académico · Diseño de Interfaces de Usuario · 2026</p>
 </footer>

</body>
</html>


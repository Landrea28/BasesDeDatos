const fs = require('fs');

const emojis = ['🥗', '🍹', '🥣', '🥦', '🍰', '🥘'];

function fixRecipes(filePath) {
    let content = fs.readFileSync(filePath, 'utf8');
    
    const fixedBlock = `<div class="recetas-grid">
 <div class="receta-card"><div class="receta-imagen">🥗</div><div class="receta-body"><div class="receta-meta"><span class="meta-tag"> 15 min</span><span class="meta-tag"> 2 personas</span><span class="dificultad facil">Fácil</span></div><h3>Ensalada de fresas con espinaca y aguacate</h3><p>Combinación fresca y nutritiva con tres superalimentos de temporada en un solo plato.</p><div class="ingredientes"><strong>Ingredientes:</strong> Fresas · Espinaca baby · Aguacate · Nueces · Vinagreta de limón</div></div></div>
 <div class="receta-card"><div class="receta-imagen">🍹</div><div class="receta-body"><div class="receta-meta"><span class="meta-tag"> 5 min</span><span class="meta-tag"> 1 persona</span><span class="dificultad facil">Fácil</span></div><h3>Smoothie verde de kiwi y espinaca</h3><p>Bebida energizante cargada de vitamina C, hierro y clorofila. Perfecta para empezar el día.</p><div class="ingredientes"><strong>Ingredientes:</strong> Kiwi · Espinaca · Plátano · Limón · Agua de coco</div></div></div>
 <div class="receta-card"><div class="receta-imagen">🥣</div><div class="receta-body"><div class="receta-meta"><span class="meta-tag"> 30 min</span><span class="meta-tag"> 4 personas</span><span class="dificultad facil">Fácil</span></div><h3>Crema de zanahoria y puerro</h3><p>Sopa reconfortante y depurativa con dos verduras estrella de la temporada.</p><div class="ingredientes"><strong>Ingredientes:</strong> Zanahoria · Puerro · Caldo vegetal · Jengibre · Aceite de oliva</div></div></div>
 <div class="receta-card"><div class="receta-imagen">🥦</div><div class="receta-body"><div class="receta-meta"><span class="meta-tag"> 25 min</span><span class="meta-tag"> 2 personas</span><span class="dificultad medio">Medio</span></div><h3>Brócoli al horno con limón y ajo</h3><p>Receta antioxidante que transforma el brócoli en un snack crujiente e irresistible.</p><div class="ingredientes"><strong>Ingredientes:</strong> Brócoli · Ajo · Limón · Parmesano · Aceite de oliva</div></div></div>
 <div class="receta-card"><div class="receta-imagen">🍰</div><div class="receta-body"><div class="receta-meta"><span class="meta-tag"> 20 min</span><span class="meta-tag"> 4 personas</span><span class="dificultad facil">Fácil</span></div><h3>Tarta de fresas sin horno</h3><p>Postre fresco, ligero y sin azúcar añadida. Aprovecha las fresas en su mejor momento.</p><div class="ingredientes"><strong>Ingredientes:</strong> Fresas · Yogur griego · Avena · Dátiles · Ralladura de limón</div></div></div>
 <div class="receta-card"><div class="receta-imagen">🥘</div><div class="receta-body"><div class="receta-meta"><span class="meta-tag"> 40 min</span><span class="meta-tag"> 2 personas</span><span class="dificultad medio">Medio</span></div><h3>Alcachofas rellenas de acelga y queso</h3><p>Plato principal sofisticado y depurativo. Las alcachofas de marzo son las más tiernas del año.</p><div class="ingredientes"><strong>Ingredientes:</strong> Alcachofa · Acelga · Queso ricotta · Nuez moscada · Limón</div></div></div>
 </div>`;

    const regex = /<div class="recetas-grid">[\s\S]*?Alcachofa.*?<\/div><\/div><\/div>\s*<\/div>/;
    
    if (regex.test(content)) {
        let newContent = content.replace(regex, fixedBlock);
        fs.writeFileSync(filePath, newContent, 'utf8');
        console.log('Updated', filePath);
    } else {
        console.log('Could not match recetas-grid in', filePath);
    }
}

fixRecipes('web/dashboard.jsp');
fixRecipes('web/recetas.jsp');
const fs = require('fs');
let d = fs.readFileSync('web/dashboard.jsp', 'utf8');
let r = fs.readFileSync('web/recetas.jsp', 'utf8');

console.log('dashboard:', (d.match(/<div class="receta-imagen"><\/div>/g) || []).length);
console.log('recetas:', (r.match(/<div class="receta-imagen"><\/div>/g) || []).length);
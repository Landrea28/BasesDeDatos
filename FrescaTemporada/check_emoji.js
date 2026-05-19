const fs = require('fs');
let r = fs.readFileSync('web/recetas.jsp', 'utf8');
let idx = r.indexOf('<div class="receta-imagen">');
console.log(r.substring(idx, idx + 40));
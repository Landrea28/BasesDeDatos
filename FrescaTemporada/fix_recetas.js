const fs = require('fs');
let content = fs.readFileSync('web/recetas.jsp', 'utf8');

const emojis = ['🥗', '🍹', '🥣', '🥦', '🍰', '🥘'];
let count = 0;

let newContent = content.replace(/<div class="receta-imagen"><\/div>/g, (match) => {
    let replacement = `<div class="receta-imagen">${emojis[count]}</div>`;
    count++;
    return replacement;
});

fs.writeFileSync('web/recetas.jsp', newContent, 'utf8');
console.log('Updated recetas.jsp, replaced ' + count + ' images.');
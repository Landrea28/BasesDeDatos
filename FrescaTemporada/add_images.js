const fs = require('fs');

const imgTags = [
    `<img src="https://cdn.kiwilimon.com/recetaimagen/26254/29538.jpg" style="width: 100%; height: 100%; object-fit: cover;" alt="Ensalada">`,
    `<img src="https://i.pinimg.com/originals/31/1d/5e/311d5e79a73680c105c36dc50a0ac231.jpg" style="width: 100%; height: 100%; object-fit: cover;" alt="Smoothie">`,
    `<img src="https://thf.bing.com/th/id/OSK.e91828498dd843779cf379f4c0268cd4?w=424&h=424&c=7&rs=1&qlt=90&pcl=000000&o=6&pid=16.1" style="width: 100%; height: 100%; object-fit: cover;" alt="Crema de zanahoria">`,
    `<img src="https://www.manzanaroja.eu/wp-content/uploads/2023/09/brocoli-al-horno-crujiente.jpg" style="width: 100%; height: 100%; object-fit: cover;" alt="Brócoli">`,
    `<img src="https://thf.bing.com/th/id/OSK.242c7705a04171c834df4b9895f5f345?w=424&h=424&c=7&rs=1&qlt=90&pcl=000000&o=6&pid=16.1" style="width: 100%; height: 100%; object-fit: cover;" alt="Tarta">`,
    `<img src="https://content-cocina.lecturas.com/medio/2018/07/19/alcachofas-rellenas-de-carne_14c9ee7f_600x600.jpg" style="width: 100%; height: 100%; object-fit: cover;" alt="Alcachofas">`
];

function processFile(filePath) {
    let content = fs.readFileSync(filePath, 'utf8');
    
    let i = 0;
    let newContent = content.replace(/<div class="receta-imagen">.*?<\/div>/g, (match) => {
        if (i < imgTags.length) {
            let res = `<div class="receta-imagen">${imgTags[i]}</div>`;
            i++;
            return res;
        }
        return match;
    });

    fs.writeFileSync(filePath, newContent, 'utf8');
    console.log(`Updated ${filePath}, replaced ${i} tags.`);
}

processFile('web/dashboard.jsp');
processFile('web/recetas.jsp');
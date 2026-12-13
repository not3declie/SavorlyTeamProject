const productInput = document.getElementById('product');
const select = document.getElementById('products');
const weightInput = document.getElementById('weight');
const addBtn = document.getElementById('addBtn');
const findBtn = document.getElementById('findBtn');
const productStatus = document.getElementById('productStatus');
const retry = document.getElementById('retryProducts');
const list = document.getElementById('list');
const empty = document.getElementById('empty');
const message = document.getElementById('message');
const totals = document.querySelectorAll('.totals b');
const results = document.createElement('div');
results.className = 'results';
message.after(results);
let products = [];
const myProducts = new Map();
const normalize = s => s.toLocaleLowerCase('uk').trim();
const grams = n => Number(n.toFixed(2));
async function getJson(url) {
    const response = await fetch(url);
    if (!response.ok) throw new Error('HTTP ' + response.status);
    const data = await response.json();
    if (!Array.isArray(data)) throw new Error('Expected array');
    return data;
}
function filterProducts() {
    const query = normalize(productInput.value);
    const previous = select.value;
    const matches = products.filter(p => normalize(p.name).includes(query));
    select.replaceChildren();
    for (const p of matches) select.add(new Option(p.name, String(p.id)));
    select.value = previous;
    if (matches.length === 1) select.selectedIndex = 0;
    select.disabled = matches.length === 0;
    addBtn.disabled = !select.value;
    productStatus.textContent = matches.length ? `Знайдено продуктів: ${matches.length}` : 'Продуктів не знайдено.';
}
async function loadProducts() {
    retry.hidden = true;
    productStatus.textContent = 'Завантаження продуктів...';
    try {
        products = await getJson('/api/products');
        products.sort((a,b) => a.name.localeCompare(b.name,'uk'));
        filterProducts();
    } catch (error) {
        console.error(error);
        productStatus.textContent = 'Не вдалося завантажити продукти: ' + error.message;
        retry.hidden = false;
    }
}
productInput.addEventListener('input', filterProducts);
select.addEventListener('change', () => { addBtn.disabled = !select.value; });
retry.addEventListener('click', loadProducts);
function renderList() {
    list.replaceChildren();
    results.replaceChildren();
    message.textContent = '';
    empty.hidden = myProducts.size > 0;
    findBtn.disabled = myProducts.size === 0;
    const sums = [0,0,0,0];
    for (const [id,item] of myProducts) {
        const li = document.createElement('li');
        li.textContent = `${item.product.name} — ${grams(item.weight)} г`;
        const del = document.createElement('button');
        del.textContent = '✕';
        del.setAttribute('aria-label', 'Видалити ' + item.product.name);
        del.onclick = () => { myProducts.delete(id); renderList(); };
        li.append(del); list.append(li);
        ['calories','protein','fat','carbs'].forEach((key,i) => sums[i] += Number(item.product[key])*item.weight/100);
    }
    totals.forEach((el,i) => el.textContent = sums[i].toFixed(1));
}
addBtn.onclick = () => {
    const product = products.find(p => String(p.id) === select.value);
    const weight = Number(weightInput.value);
    if (!product || !Number.isFinite(weight) || weight <= 0 || !weightInput.checkValidity()) {
        message.textContent = 'Обери продукт та введи коректну кількість.'; return;
    }
    const id = String(product.id);
    myProducts.set(id, {product, weight: weight + (myProducts.get(id)?.weight || 0)});
    productInput.value = ''; weightInput.value = '100';
    select.selectedIndex = -1; filterProducts(); renderList();
};
findBtn.onclick = async () => {
    findBtn.disabled = true;
    results.replaceChildren(); message.textContent = 'Шукаємо рецепти...';
    const available = new Map([...myProducts].map(([id,item]) => [id,item.weight]));
    try {
        const recipes = await getJson('/api/recipes');
        const matches = recipes.map(recipe => {
            const needed = recipe.ingredients.filter(i => !i.optional);
            const missing = needed.map(i => ({name:i.product.name, weight: Math.max(0, Number(i.quantityGrams) - (available.get(String(i.product.id)) || 0))})).filter(i => i.weight > 0);
            const overlap = needed.some(i => available.has(String(i.product.id)));
            return {recipe, missing, total:needed.length, have:needed.length-missing.length, overlap};
        }).filter(m => m.total && m.overlap).sort((a,b) => b.have/b.total-a.have/a.total);
        message.textContent = matches.length ? `Знайдено рецептів: ${matches.length}` : 'Рецептів з цими продуктами не знайдено.';
        for (const m of matches) {
            const card = document.createElement('div'); card.className = 'recipe-card';
            const title = document.createElement('h3'); title.textContent = m.recipe.name; card.append(title);
            const info = document.createElement('p'); info.className = 'recipe-info'; info.textContent = `${Math.round(m.have/m.total*100)}% · ${m.have} з ${m.total} інгредієнтів у достатній кількості · ${m.recipe.cookingTime} хв`; card.append(info);
            const missing = document.createElement('p'); missing.textContent = m.missing.length ? 'Бракує: '+m.missing.map(i=>`${i.name} — ${grams(i.weight)} г`).join(', ') : 'Усі необхідні продукти є!'; card.append(missing);
            const desc = document.createElement('p'); desc.textContent = m.recipe.description; card.append(desc); results.append(card);
        }
    } catch(error) { console.error(error); message.textContent = 'Не вдалося завантажити рецепти: '+error.message; }
    finally { findBtn.disabled = myProducts.size === 0; }
};
loadProducts();

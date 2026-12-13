const knownProducts = ["яйця", "молоко", "борошно", "цукор", "сіль", "картопля", "цибуля", "морква", "помідори", "огірки", "курка", "сир", "масло", "рис", "гречка", "макарони", "часник", "яблука"];

const productInput = document.getElementById("product");
const weightInput = document.getElementById("weight");
const datalist = document.getElementById("products");
const list = document.getElementById("list");
const empty = document.getElementById("empty");
const message = document.getElementById("message");
const totals = document.querySelectorAll(".totals b");
const found = {};
const myProducts = [];

const results = document.createElement("div");
results.className = "results";
message.after(results);

function fillList(names) {
  datalist.innerHTML = "";
  for (const name of names) {
    const option = document.createElement("option");
    option.value = name;
    datalist.appendChild(option);
  }
}

fetch("/api/products")
  .then(function (r) { return r.json(); })
  .then(function (products) {
    const names = [];
    products.forEach(function (p) {
      found[p.name.toLowerCase()] = p;
      names.push(p.name);
    });
    fillList(names);
  })
  .catch(function () { fillList(knownProducts); });

function updateTotals() {
  let kcal = 0, protein = 0, fat = 0, carbs = 0;
  myProducts.forEach(function (item) {
    const p = item.product;
    if (!p) return;
    const k = item.weight / 100;
    kcal += Number(p.calories) * k;
    protein += Number(p.protein) * k;
    fat += Number(p.fat) * k;
    carbs += Number(p.carbs) * k;
  });
  totals[0].textContent = kcal.toFixed(1);
  totals[1].textContent = protein.toFixed(1);
  totals[2].textContent = fat.toFixed(1);
  totals[3].textContent = carbs.toFixed(1);
}

function showList() {
  list.innerHTML = "";
  empty.style.display = myProducts.length === 0 ? "block" : "none";
  myProducts.forEach(function (item, index) {
    const li = document.createElement("li");
    li.textContent = item.name + " — " + item.weight + " г";
    const del = document.createElement("button");
    del.textContent = "✕";
    del.onclick = function () {
      myProducts.splice(index, 1);
      showList();
    };
    li.appendChild(del);
    list.appendChild(li);
  });
  updateTotals();
}

document.getElementById("addBtn").onclick = function () {
  const name = productInput.value.trim();
  if (name === "") return;
  const weight = Number(weightInput.value) || 100;
  myProducts.push({ name: name, weight: weight, product: found[name.toLowerCase()] });
  productInput.value = "";
  weightInput.value = "100";
  message.textContent = "";
  showList();
};

function showRecipes(recipes, mine) {
  const matches = [];
  recipes.forEach(function (recipe) {
    const needed = recipe.ingredients.filter(function (ing) { return !ing.optional; });
    if (needed.length === 0) return;
    const have = needed.filter(function (ing) {
      return mine.includes(ing.product.name.toLowerCase());
    });
    if (have.length === 0) return;
    const missing = needed
      .filter(function (ing) { return !mine.includes(ing.product.name.toLowerCase()); })
      .map(function (ing) { return ing.product.name; });
    matches.push({ recipe: recipe, have: have.length, total: needed.length, missing: missing });
  });

  matches.sort(function (a, b) { return b.have / b.total - a.have / a.total; });

  results.innerHTML = "";
  if (matches.length === 0) {
    message.textContent = "Рецептів з цими продуктами не знайдено.";
    return;
  }
  message.textContent = "Знайдено рецептів: " + matches.length;

  matches.forEach(function (m) {
    const card = document.createElement("div");
    card.className = "recipe-card";

    const title = document.createElement("h3");
    title.textContent = m.recipe.name;
    card.appendChild(title);

    const info = document.createElement("p");
    info.className = "recipe-info";
    let infoText = "Є " + m.have + " з " + m.total + " інгредієнтів";
    if (m.recipe.cookingTime) infoText += " · " + m.recipe.cookingTime + " хв";
    info.textContent = infoText;
    card.appendChild(info);

    if (m.missing.length > 0) {
      const miss = document.createElement("p");
      miss.textContent = "Бракує: " + m.missing.join(", ");
      card.appendChild(miss);
    }

    if (m.recipe.description) {
      const desc = document.createElement("p");
      desc.textContent = m.recipe.description;
      card.appendChild(desc);
    }

    results.appendChild(card);
  });
}

document.getElementById("findBtn").onclick = function () {
  results.innerHTML = "";
  if (myProducts.length === 0) {
    message.textContent = "Спочатку додай хоча б один продукт.";
    return;
  }
  const saved = myProducts.map(function (item) {
    return { name: item.name, weight: item.weight };
  });
  localStorage.setItem("savorlyProducts", JSON.stringify(saved));
  message.textContent =
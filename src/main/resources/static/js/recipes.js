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

document.getElementById("findBtn").onclick = function () {
  if (myProducts.length === 0) {
    message.textContent = "Спочатку додай хоча б один продукт.";
    return;
  }
  const saved = myProducts.map(function (item) {
    return { name: item.name, weight: item.weight };
  });
  localStorage.setItem("savorlyProducts", JSON.stringify(saved));
  message.textContent = "Продукти збережено. Пошук рецептів підключимо наступним кроком.";
};
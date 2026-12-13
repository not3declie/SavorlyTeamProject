const knownProducts = ["яйця", "молоко", "борошно", "цукор", "сіль", "картопля", "цибуля", "морква", "помідори", "огірки", "курка", "сир", "масло", "рис", "гречка", "макарони", "часник", "яблука"];

const productInput = document.getElementById("product");
const weightInput = document.getElementById("weight");
const datalist = document.getElementById("products");
const list = document.getElementById("list");
const empty = document.getElementById("empty");
const message = document.getElementById("message");
const myProducts = [];

for (const name of knownProducts) {
  const option = document.createElement("option");
  option.value = name;
  datalist.appendChild(option);
}

function showList() {
  list.innerHTML = "";
  empty.style.display = myProducts.length === 0 ? "block" : "none";
  myProducts.forEach(function (item, index) {
    const li = document.createElement("li");
    li.textContent = item.name + (item.weight ? " — " + item.weight + " г" : "");
    const del = document.createElement("button");
    del.textContent = "✕";
    del.onclick = function () {
      myProducts.splice(index, 1);
      showList();
    };
    li.appendChild(del);
    list.appendChild(li);
  });
}

document.getElementById("addBtn").onclick = function () {
  const name = productInput.value.trim();
  if (name === "") return;
  myProducts.push({ name: name, weight: weightInput.value });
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
  localStorage.setItem("savorlyProducts", JSON.stringify(myProducts));
  message.textContent = "Продукти збережено. Пошук рецептів підключимо до бази даних.";
};
const $ = id => document.getElementById(id);
async function load() {
  try {
    const response = await fetch('/api/auth/me',{cache:'no-store'});
    if(response.status === 401) {location.replace('/auth');return;}
    if(!response.ok) throw new Error('Не вдалося завантажити профіль.');
    const user = await response.json();
    $('username').textContent = user.username;
    $('email').textContent = user.email;
    $('created').textContent = new Date(user.createdAt).toLocaleDateString('uk-UA');
    $('logout').disabled = false;
    await loadFavorites();
  } catch(error) { $('message').textContent = error.message; }
}
$('logout').onclick = async () => {
  $('logout').disabled = true;
  try {
    const r = await fetch('/api/auth/csrf',{cache:'no-store'});
    if(!r.ok) throw new Error('Не вдалося отримати CSRF-токен.');
    const csrf = await r.json();
    const response = await fetch('/api/auth/logout',{method:'POST',headers:{[csrf.headerName]:csrf.token}});
    if(!response.ok) throw new Error('Не вдалося вийти.');
    location.assign('/');
  } catch(error) { $('message').textContent = error.message; $('logout').disabled = false; }
};
async function loadFavorites(){
  try{
    const r=await fetch('/api/favorites',{cache:'no-store'});
    if(r.status===401){location.replace('/auth');return;}
    if(!r.ok)throw Error('Не вдалося завантажити улюблені.');
    const recipes=await r.json();if(!Array.isArray(recipes))throw Error('Некоректна відповідь.');
    const list=$('favoritesList');list.replaceChildren();
    $('favoritesMessage').textContent=recipes.length?`Збережено рецептів: ${recipes.length}`:'У тебе ще немає улюблених рецептів.';
    for(const recipe of recipes){
      const row=document.createElement('div');row.className='favorite-row';
      const info=document.createElement('div'),a=document.createElement('a'),meta=document.createElement('small'),b=document.createElement('button');
      a.href='/recipes?id='+encodeURIComponent(recipe.id);a.textContent=recipe.name;
      meta.textContent=[recipe.cookingTime!=null?recipe.cookingTime+' хв':'',recipe.taste].filter(Boolean).join(' · ');
      b.type='button';b.textContent='Видалити';b.setAttribute('aria-label','Видалити '+recipe.name);
      b.onclick=async()=>{b.disabled=true;try{const c=await fetch('/api/auth/csrf',{cache:'no-store'});if(!c.ok)throw Error('Не вдалося отримати CSRF-токен.');const csrf=await c.json();const res=await fetch('/api/favorites/'+encodeURIComponent(recipe.id),{method:'DELETE',headers:{[csrf.headerName]:csrf.token}});if(res.status===401){location.replace('/auth');return;}if(!res.ok)throw Error('Не вдалося видалити рецепт.');await loadFavorites();}catch(e){$('favoritesMessage').textContent=e.message;b.disabled=false;}};
      info.append(a,meta);row.append(info,b);list.append(row);
    }
  }catch(e){$('favoritesMessage').textContent=e.message;}
}
load();

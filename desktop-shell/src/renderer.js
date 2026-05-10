function login(){document.getElementById('login').hidden=true;document.getElementById('desktop').hidden=false;document.getElementById('startup').play().catch(()=>{});} window.login=login;
window.launch=(app)=>{alert(app+' launcher hooked.');};
setInterval(()=>{document.getElementById('cpu').textContent=(Math.random()*100).toFixed(1);},1200);

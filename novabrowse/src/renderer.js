const { ipcRenderer } = require('electron');
const view = document.getElementById('view');
const url = document.getElementById('url');
const historyList = [];
function normalize(u){return /^https?:/.test(u)?u:`https://duckduckgo.com/?q=${encodeURIComponent(u)}`}
window.openURL=()=>{const n=normalize(url.value||'example.com');view.src=n;historyList.push(n);localStorage.setItem('history',JSON.stringify(historyList));};
window.goBack=()=>view.contentWindow?.history.back(); window.goForward=()=>view.contentWindow?.history.forward(); window.reloadPage=()=>view.contentWindow?.location.reload();
window.newWindow=()=>ipcRenderer.send('new-window');
// startup animation hook
document.body.animate([{opacity:0,transform:'scale(0.98)'},{opacity:1,transform:'scale(1)'}],{duration:700,easing:'ease-out'});

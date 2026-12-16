<!DOCTYPE html>
<html lang="pt-PT">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="theme-color" content="#090b10">
<title>Top 5 Jogadores</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Barlow+Condensed:wght@600;700;800;900&family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
<style>
:root{color-scheme:dark;--bg:#090b10;--panel:#12151d;--panel2:#191d27;--ink:#f7f7fb;--muted:#a4a8b5;--orange:#ff7900;--gold:#ffbd45;--line:#292e3a;--green:#4bd39b;--red:#ff7770}
*{box-sizing:border-box}
body{margin:0;min-height:100vh;background:radial-gradient(ellipse at 50% -20%,#38200d 0,transparent 42%),var(--bg);color:var(--ink);font:600 15px/1.5 Nunito,system-ui,sans-serif}
button,input,select{font:inherit}
button{border:0;cursor:pointer;transition:transform .18s,filter .18s,background .18s}
button:active{transform:scale(.97)}
button:focus-visible,input:focus-visible,select:focus-visible{outline:3px solid var(--gold);outline-offset:3px}
.wrap{width:min(100% - 28px,760px);margin:auto;padding:22px 0 42px}
header{display:flex;align-items:center;justify-content:space-between;gap:12px;margin-bottom:22px}
.brand{display:flex;align-items:center;gap:10px;text-decoration:none;color:var(--ink)}
.crown{font-size:34px;filter:drop-shadow(0 0 12px #ff790077)}
.brand-name{font:900 27px/.9 "Barlow Condensed",sans-serif;letter-spacing:.4px;text-transform:uppercase}
.brand-name span{color:var(--orange)}
.auth{background:transparent;border:1px solid #55402e;color:var(--ink);border-radius:999px;padding:10px 16px;font-weight:900}
.auth:hover,.secondary:hover{border-color:var(--orange);color:var(--gold)}
.hero{text-align:center;padding:20px 12px 24px}
.eyebrow{color:var(--gold);font-size:12px;font-weight:900;letter-spacing:2.5px;text-transform:uppercase}
h1,h2,h3{margin:0;font-family:"Barlow Condensed",Impact,sans-serif;text-transform:uppercase}
.hero h1{font-size:clamp(42px,10vw,68px);line-height:.95;margin:8px 0}
.hero h1 span{color:var(--orange)}
.hero p{color:var(--muted);margin:12px auto 0;max-width:500px}
.country-bar{display:flex;align-items:center;justify-content:space-between;gap:12px;background:linear-gradient(120deg,#1b1e27,#11141b);border:1px solid var(--line);border-radius:16px;padding:12px 14px;margin:0 0 16px}
.country-info{display:flex;align-items:center;gap:10px;min-width:0}
.flag{font-size:25px}
.country-info small{display:block;color:var(--muted);font-size:11px;text-transform:uppercase;letter-spacing:1px}
.country-info strong{font-size:14px}
.secondary{background:#20242e;border:1px solid #383e4c;color:var(--ink);border-radius:10px;padding:9px 12px;font-weight:900;white-space:nowrap}
.nav{display:grid;grid-template-columns:repeat(3,1fr);gap:8px;padding:7px;background:#11141b;border:1px solid var(--line);border-radius:14px;margin-bottom:16px}
.nav button{background:transparent;color:var(--muted);padding:11px 5px;border-radius:10px;font-weight:900;font-size:13px}
.nav button.on{background:linear-gradient(135deg,var(--orange),#ff9d18);color:#17100a;box-shadow:0 5px 18px #ff790033}
.game-row,.scope-row{display:flex;gap:8px;flex-wrap:wrap;margin:12px 0}
.pill{background:#171b24;border:1px solid var(--line);color:var(--muted);border-radius:999px;padding:9px 15px;font-weight:900}
.pill.on{background:#33200f;border-color:var(--orange);color:var(--gold)}
.section-title{display:flex;align-items:end;justify-content:space-between;gap:12px;margin:20px 0 12px}
.section-title h2{font-size:29px;letter-spacing:.5px}
.section-title p{margin:0;color:var(--muted);font-size:12px}
.player{display:flex;align-items:center;gap:12px;background:linear-gradient(110deg,#171b24,#11141b);border:1px solid var(--line);border-radius:15px;padding:13px 14px;margin-bottom:9px}
.player:first-of-type{border-color:#a96b21;box-shadow:inset 3px 0 var(--gold)}
.pos{width:34px;height:34px;display:grid;place-items:center;border-radius:10px;background:#242a35;font:800 22px "Barlow Condensed",sans-serif;color:var(--gold)}
.player-name{flex:1;min-width:0;font-weight:900;overflow-wrap:anywhere}
.player-name small{display:block;color:var(--muted);font-size:12px;font-weight:700}
.score{text-align:right;font-weight:900;white-space:nowrap}
.score small{display:block;color:var(--muted);font-size:11px}
.up{color:var(--green)}.down{color:var(--red)}
.new{background:#ffbd45;color:#211405;padding:3px 8px;border-radius:7px;font-size:11px}
.card{background:linear-gradient(135deg,#191d27,#11141b);border:1px solid var(--line);border-radius:16px;padding:17px;margin:12px 0}
.card h2{font-size:27px;margin-bottom:5px}
.muted{color:var(--muted)}
.primary{background:linear-gradient(110deg,#ff7900,#ffad22);color:#1c1005;border-radius:11px;padding:11px 17px;font-weight:1000;box-shadow:0 6px 18px #ff790033}
.primary:hover{filter:brightness(1.1);transform:translateY(-1px)}
input,select{width:100%;padding:12px 13px;border-radius:10px;border:1px solid #3a404e;background:#0d1016;color:var(--ink);margin:6px 0 10px}
.row{display:flex;gap:8px;flex-wrap:wrap;align-items:center}
.row>*{flex:1}
.comment{border-top:1px solid var(--line);padding:10px 0;overflow-wrap:anywhere}
.message{color:var(--gold);font-weight:800;min-height:24px;margin:10px 2px}
.empty{text-align:center;padding:28px 14px;border:1px dashed #44404a;border-radius:14px;color:var(--muted);margin:12px 0}
footer{border-top:1px solid var(--line);margin-top:30px;padding-top:18px;display:flex;justify-content:center;gap:18px;flex-wrap:wrap;color:var(--muted);font-size:12px}
.overlay{position:fixed;inset:0;z-index:5;display:grid;place-items:center;padding:18px;background:#050609ed;backdrop-filter:blur(10px)}
.country-modal{width:min(100%,520px);background:linear-gradient(145deg,#1b1e27,#0d1016);border:1px solid #8b4b17;border-radius:22px;padding:22px;box-shadow:0 0 55px #ff790022}
.modal-top{text-align:center;margin-bottom:18px}
.modal-top .crown{font-size:42px}
.modal-top h2{font-size:36px}
.modal-top p{color:var(--muted);margin:5px 0}
.country-grid{display:grid;grid-template-columns:1fr 1fr;gap:9px}
.country-option{display:flex;align-items:center;gap:10px;text-align:left;background:#171b24;border:1px solid #343a47;color:var(--ink);border-radius:12px;padding:12px;font-weight:900}
.country-option.selected{border:2px solid var(--orange);background:#302012;color:var(--gold)}
.country-option .flag{font-size:23px}
.modal-actions{margin-top:16px}
.modal-actions button{width:100%;padding:14px}
.hidden{display:none!important}
@media(min-width:650px){.wrap{padding-top:30px}.hero{padding:34px 12px}.player{padding:15px 18px}.nav button{font-size:14px}}
@media(max-width:380px){.brand-name{font-size:23px}.country-grid{grid-template-columns:1fr}.nav button{font-size:12px}.wrap{width:min(100% - 20px,760px)}}
</style>
</head>
<body>
<div class="wrap">
<header>
  <a class="brand" href="#" aria-label="Top 5 Jogadores"><span class="crown">♛</span><span class="brand-name">TOP <span>5</span><br>JOGADORES</span></a>
  <button class="auth" id="auth">Entrar</button>
</header>
<section class="hero">
  <div class="eyebrow">A tua comunidade de gaming</div>
  <h1>TOP <span>5</span> JOGADORES</h1>
  <p>Descobre os melhores, acompanha os rankings e participa na comunidade.</p>
</section>
<div class="country-bar">
  <div class="country-info"><span class="flag" id="countryFlag">🌍</span><div><small>Região selecionada</small><strong id="countryName">Escolhe o teu país</strong></div></div>
  <button class="secondary" id="changeCountry">Mudar país</button>
</div>
<nav class="nav">
  <button data-t="rank" class="on">🏆 Ranking</button>
  <button data-t="desafios">⚔️ Desafios</button>
  <button data-t="votos">⭐ Melhor do mês</button>
</nav>
<div id="v"></div>
<p class="message" id="msg" role="status" aria-live="polite"></p>
<footer><span>🏆 Rankings</span><span>⚡ Comunidade</span><span>🛡️ Top 5 Jogadores</span></footer>
</div>

<div class="overlay hidden" id="countryOverlay" role="dialog" aria-modal="true" aria-labelledby="countryTitle">
  <div class="country-modal">
    <div class="modal-top"><div class="crown">♛</div><div class="eyebrow">Personaliza a tua experiência</div><h2 id="countryTitle">Escolhe o teu país</h2><p>Vamos mostrar a região que escolheste nos rankings.</p></div>
    <div class="country-grid" id="countryGrid"></div>
    <div class="modal-actions"><button class="primary" id="continueCountry">Continuar →</button></div>
  </div>
</div>

<script type="module">
import {initializeApp} from "https://www.gstatic.com/firebasejs/10.14.1/firebase-app.js";
import {getAuth,onAuthStateChanged,createUserWithEmailAndPassword,signInWithEmailAndPassword,signOut} from "https://www.gstatic.com/firebasejs/10.14.1/firebase-auth.js";
import {getFirestore,doc,getDoc,setDoc,deleteDoc,addDoc,collection,getDocs,query,orderBy,limit,where,serverTimestamp} from "https://www.gstatic.com/firebasejs/10.14.1/firebase-firestore.js";

const app=initializeApp({
  apiKey:"AIzaSyBWI04GyKtwHo8nqa_URXJVodBwzwBRTL8",
  authDomain:"best-ranking.firebaseapp.com",
  projectId:"best-ranking",
  storageBucket:"best-ranking.firebasestorage.app",
  messagingSenderId:"991945668316",
  appId:"1:991945668316:web:35d2c1369d4e635fdb2619"
});
const auth=getAuth(app),db=getFirestore(app);
const J={cr:"Clash Royale",coc:"Clash of Clans"};
const COUNTRIES=[
  {id:"cv",name:"Cabo Verde",flag:"🇨🇻"},{id:"pt",name:"Portugal",flag:"🇵🇹"},
  {id:"br",name:"Brasil",flag:"🇧🇷"},{id:"ao",name:"Angola",flag:"🇦🇴"},
  {id:"mz",name:"Moçambique",flag:"🇲🇿"},{id:"gw",name:"Guiné-Bissau",flag:"🇬🇼"},
  {id:"stp",name:"São Tomé e Príncipe",flag:"🇸🇹"},{id:"other",name:"Outro país",flag:"🌍"}
];
const MES=new Date().toISOString().slice(0,7);
const EX={
 "cr-g":[["Nexus_BR",9120,2],["IceWizardX",9055,-1],["KingOfLog",8990,-1],["ZapMaster",8940,"n"],["PekkaLord",8901,1]],
 "cr-pt":[["Tuga_Rei",7710,0],["LisboaWiz",7655,1],["PortoGolem",7640,-1],["AlgarveBolt",7590,"n"],["MinhoMk",7552,-1]],
 "coc-g":[["DragonRider",6820,1],["WarBase_77",6790,-1],["ThLegend",6755,0],["GemFarmer",6702,2],["BarbKing",6688,"n"]],
 "coc-pt":[["TugaChief",5920,0],["CoimbraCoC",5870,2],["BragaWar",5844,-1],["FaroTH",5801,-1],["ViseuPro",5760,"n"]]
};
const S={tab:"rank",g:"cr",scope:"g",country:localStorage.getItem("top5-country")||"",user:null,selectedCountry:""};
const $=s=>document.querySelector(s);
const E=s=>String(s).replace(/[&<>"]/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;"}[c]));
const country=()=>COUNTRIES.find(x=>x.id===S.country)||COUNTRIES[0];
const msg=t=>{$("#msg").textContent=t||""};
const nome=()=>S.user?.email?.split("@")[0]||"Jogador";
const dl=d=>d==="n"?'<span class="new">NOVO</span>':d>0?`<span class="up">▲ ${d}</span>`:d<0?`<span class="down">▼ ${-d}</span>`:'<span class="muted">—</span>';
const erro=e=>({"auth/email-already-in-use":"Este e-mail já tem conta. Toca em Entrar.","auth/invalid-credential":"E-mail ou senha incorretos.","auth/invalid-email":"E-mail inválido.","auth/weak-password":"A senha precisa de pelo menos 6 caracteres.","permission-denied":"Sem permissão. Verifica as regras do Firestore."}[e.code]||"Ocorreu um erro. Tenta outra vez.");

function showCountryPicker(){
  S.selectedCountry=S.country||"cv";
  $("#countryGrid").innerHTML=COUNTRIES.map(c=>`<button class="country-option ${S.selectedCountry===c.id?"selected":""}" data-country="${c.id}"><span class="flag">${c.flag}</span><span>${E(c.name)}</span></button>`).join("");
  $("#countryOverlay").classList.remove("hidden");
}
function updateCountryBar(){
  const c=country();$("#countryFlag").textContent=c.flag;$("#countryName").textContent=c.name;
}
async function lista(){
  const key=S.g+"-"+(S.scope==="g"?"g":(S.country==="pt"?"l":S.country));
  try{
    const d=await getDoc(doc(db,"rankings",key));
    if(d.exists()&&d.data().players?.length)return{p:d.data().players.slice(0,5).map(x=>[x.nome,x.trofeus,x.variacao]),real:true};
  }catch(e){}
  if(S.scope==="g")return{p:EX[S.g+"-g"]||[],real:false};
  if(S.country==="pt")return{p:EX[S.g+"-pt"]||[],real:false};
  return{p:[],real:false};
}
const pedeLogin=()=>{msg("Entra na tua conta para fazer isto.");return false};
async function render(){
  updateCountryBar();
  $("#auth").textContent=S.user?"Sair ("+nome()+")":"Entrar";
  const v=$("#v");let h="";
  if(S.tab==="rank"){
    const L=await lista();
    h+='<div class="game-row">'+Object.keys(J).map(k=>`<button data-g="${k}" class="pill ${S.g===k?"on":""}">${J[k]}</button>`).join("")+'</div>';
    h+=`<div class="scope-row"><button data-s="g" class="pill ${S.scope==="g"?"on":""}">🌍 Mundial</button><button data-s="c" class="pill ${S.scope==="c"?"on":""}">📍 ${E(country().name)}</button></div>`;
    h+=`<div class="section-title"><div><div class="eyebrow">Classificação</div><h2>${S.scope==="g"?"Ranking mundial":"Ranking nacional"}</h2></div><p>TOP 5</p></div>`;
    if(L.p.length)h+=L.p.map((p,i)=>`<div class="player"><div class="pos">${i+1}</div><div class="player-name">${E(p[0])}<small>${Number(p[1]).toLocaleString("pt-PT")} troféus</small></div><div class="score">${dl(p[2])}<small>posição</small></div></div>`).join("");
    else h+='<div class="empty">🌍<br><strong>Ranking em preparação</strong><br>Esta região ainda não tem jogadores publicados. Volta em breve!</div>';
    if(!L.real&&L.p.length)h+='<p class="muted" style="font-size:12px">Dados demonstrativos. Os rankings oficiais ainda serão ligados às fontes de dados do jogo.</p>';
  }
  if(S.tab==="desafios"){
    const ref=collection(db,"torneios","fim-de-semana","inscricoes");let n=0,eu=false;
    try{const q=await getDocs(ref);n=q.size;eu=!!S.user&&q.docs.some(d=>d.id===S.user.uid)}catch(e){}
    h+=`<div class="card"><div class="eyebrow">Evento da comunidade</div><h2>Torneio de fim de semana</h2><p>Clash Royale · Eliminatórias</p><p class="muted">Sábado às 18:00 · Inscritos: ${n}</p><button class="primary" id="ins">${eu?"Cancelar inscrição":"Inscrever-me"}</button></div>`;
  }
  if(S.tab==="votos"){
    const L=await lista();let counts={},comments=[];
    try{(await getDocs(query(collection(db,"votos"),where("mes","==",MES)))).forEach(d=>{const j=d.data().jogador;counts[j]=(counts[j]||0)+1})}catch(e){}
    try{(await getDocs(query(collection(db,"comentarios"),orderBy("criado","desc"),limit(20)))).forEach(d=>comments.push(d.data()))}catch(e){}
    h+=`<div class="section-title"><div><div class="eyebrow">A comunidade decide</div><h2>Melhor do mês</h2></div><p>${MES}</p></div><p class="muted">Escolhe o teu jogador favorito. Um voto por mês.</p>`;
    h+=L.p.length?L.p.map(p=>`<div class="player"><div class="player-name">${E(p[0])}<small>${counts[p[0]]||0} votos</small></div><button class="primary" data-v="${E(p[0])}">Votar</button></div>`).join(""):'<div class="empty">Ainda não há jogadores disponíveis para votação nesta região.</div>';
    h+='<div class="card"><h2>Comentários</h2>'+(comments.length?comments.map(x=>`<div class="comment"><b>${E(x.nome||"Jogador")}</b><br>${E(x.texto||"")}</div>`).join(""):'<p class="muted">Ainda não há comentários.</p>')+'<div class="row"><input id="ct" placeholder="Escreve um comentário" maxlength="200"><button class="primary" id="cb">Comentar</button></div></div>';
  }
  v.innerHTML=h;
}
function formLogin(){
  $("#v").innerHTML='<div class="card"><div class="eyebrow">Bem-vindo de volta</div><h2>Entrar na conta</h2><p class="muted">Usa o teu e-mail e uma senha com 6 ou mais caracteres.</p><input id="em" type="email" placeholder="E-mail" autocomplete="email"><input id="pw" type="password" placeholder="Senha" autocomplete="current-password"><div class="row"><button class="primary" id="entrar">Entrar</button><button class="secondary" id="criar">Criar conta</button><button class="secondary" id="voltar">Voltar</button></div></div>';
}
document.addEventListener("click",async e=>{
  const b=e.target.closest("button");if(!b)return;msg("");
  try{
    if(b.dataset.country){S.selectedCountry=b.dataset.country;$("#countryGrid").querySelectorAll("button").forEach(x=>x.classList.toggle("selected",x===b));return}
    if(b.id==="changeCountry"){showCountryPicker();return}
    if(b.id==="continueCountry"){S.country=S.selectedCountry||"cv";localStorage.setItem("top5-country",S.country);$("#countryOverlay").classList.add("hidden");await render();return}
    if(b.dataset.t){S.tab=b.dataset.t;document.querySelectorAll(".nav button").forEach(x=>x.classList.toggle("on",x===b))}
    else if(b.dataset.g)S.g=b.dataset.g;
    else if(b.dataset.s)S.scope=b.dataset.s;
    else if(b.id==="auth"){if(S.user){await signOut(auth);return}formLogin();return}
    else if(b.id==="voltar"){await render();return}
    else if(b.id==="entrar"){await signInWithEmailAndPassword(auth,$("#em").value.trim(),$("#pw").value);return}
    else if(b.id==="criar"){await createUserWithEmailAndPassword(auth,$("#em").value.trim(),$("#pw").value);return}
    else if(b.id==="ins"){
      if(!S.user)return pedeLogin();
      const r=doc(db,"torneios","fim-de-semana","inscricoes",S.user.uid);
      if((await getDoc(r)).exists())await deleteDoc(r);else await setDoc(r,{uid:S.user.uid,nome:nome(),criado:serverTimestamp()});
    }else if(b.dataset.v){
      if(!S.user)return pedeLogin();
      await setDoc(doc(db,"votos",S.user.uid+"_"+MES),{uid:S.user.uid,mes:MES,jogador:b.dataset.v,criado:serverTimestamp()});msg("Voto registado. Obrigado!");
    }else if(b.id==="cb"){
      if(!S.user)return pedeLogin();
      const t=$("#ct").value.trim();if(!t)return;
      await addDoc(collection(db,"comentarios"),{uid:S.user.uid,nome:nome(),texto:t,criado:serverTimestamp()});
    }
  }catch(err){msg(erro(err));if(b.id==="entrar"||b.id==="criar")return}
  await render();
});
onAuthStateChanged(auth,u=>{S.user=u;render()});
if(!S.country){S.country="cv";showCountryPicker()}else{updateCountryBar()}
render();
</script>
</body>
</html>

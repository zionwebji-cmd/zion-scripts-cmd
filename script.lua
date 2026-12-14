<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Zion Multimarcas — Catálogo</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600&display=swap" rel="stylesheet">
<style>
:root{
  --bg:#070707; --card:#121212; --line:#232323;
  --gold:#d4af37; --gold-bright:#f0c96b;
  --gold-soft:rgba(212,175,55,.18);
  --ivory:#f5efe0; --text:#efefef; --muted:#8a8a8a;
}
*{margin:0;padding:0;box-sizing:border-box;-webkit-tap-highlight-color:transparent;}
body{
  font-family:'Inter',sans-serif;background:var(--bg);color:var(--text);
  max-width:560px;margin:0 auto;min-height:100vh;padding-bottom:60px;
  border-left:1px solid #161616;border-right:1px solid #161616;
}
.brand{text-align:center;padding:1.4rem 1rem .9rem;border-bottom:1px solid var(--line);background:var(--bg);}
.brand h1{font-family:'Playfair Display',serif;font-weight:500;font-size:1.55rem;letter-spacing:7px;color:var(--gold);text-transform:uppercase;margin-left:7px;}
.brand .sub{margin-top:.4rem;font-size:.62rem;letter-spacing:3px;color:var(--muted);text-transform:uppercase;}
.brand .divider{width:42px;height:1px;background:var(--gold);margin:.75rem auto 0;opacity:.6;}
.topbar{position:sticky;top:0;z-index:40;background:rgba(7,7,7,.96);backdrop-filter:blur(10px);padding:.85rem 1rem .65rem;border-bottom:1px solid var(--line);}
.search-row{display:flex;align-items:center;gap:.6rem;}
.search-box{flex:1;display:flex;align-items:center;background:#111;border:1px solid var(--gold);border-radius:10px;padding:.45rem .7rem;gap:.5rem;box-shadow:0 0 0 1px rgba(212,175,55,.08);}
.search-box svg{width:18px;height:18px;color:var(--gold);flex-shrink:0;}
.search-box input{flex:1;background:transparent;border:none;outline:none;color:var(--text);font-size:.9rem;font-family:'Inter',sans-serif;}
.search-box input::placeholder{color:var(--muted);}
.search-btn{background:var(--gold);border:none;color:#070707;width:38px;height:38px;border-radius:10px;display:grid;place-items:center;cursor:pointer;transition:.25s;}
.search-btn:hover{background:var(--gold-bright);}
.search-btn svg{width:18px;height:18px;}
.categories-scroll{display:flex;justify-content:center;align-items:flex-start;gap:1.1rem;padding:1.2rem .8rem 1rem;overflow-x:auto;scrollbar-width:none;border-bottom:1px solid var(--line);}
.categories-scroll::-webkit-scrollbar{display:none;}
.cat-circle{flex:0 0 auto;width:72px;text-align:center;cursor:pointer;}
.cat-img{width:66px;height:66px;border-radius:50%;margin:0 auto .45rem;border:1px solid var(--line);background:linear-gradient(135deg,#1a1a1a,#0c0c0c);display:grid;place-items:center;font-size:1.3rem;color:var(--gold);transition:all .25s;}
.cat-circle.active .cat-img{border-color:var(--gold);background:linear-gradient(135deg,#1c1708,#0c0c0c);box-shadow:0 0 0 2px var(--gold-soft),0 6px 18px rgba(212,175,55,.18);}
.cat-circle span{font-size:.68rem;color:var(--muted);line-height:1.25;display:block;}
.cat-circle.active span{color:var(--gold);font-weight:600;}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:.65rem;padding:.9rem .7rem 1.5rem;}
.item{background:var(--card);border:1px solid var(--line);border-radius:10px;overflow:hidden;display:flex;flex-direction:column;position:relative;cursor:pointer;transition:border-color .3s,box-shadow .3s,transform .3s;}
.item:hover{border-color:rgba(212,175,55,.55);box-shadow:0 8px 26px rgba(212,175,55,.10);transform:translateY(-2px);}
.item-img-wrap{position:relative;background:#0d0d0d;}
.item img{width:100%;aspect-ratio:1/1.05;object-fit:cover;display:block;filter:contrast(1.05);}
.badge-cat{position:absolute;top:.5rem;right:.5rem;background:rgba(7,7,7,.85);border:1px solid var(--gold);color:var(--gold);font-size:.6rem;font-weight:600;padding:.2rem .45rem;border-radius:4px;letter-spacing:.5px;text-transform:uppercase;}
.item-info{padding:.65rem .7rem .75rem;display:flex;flex-direction:column;flex:1;}
.item-name{font-size:.8rem;font-weight:500;line-height:1.3;color:var(--ivory);margin-bottom:.45rem;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;min-height:2.05rem;}
.price-row{display:flex;align-items:baseline;gap:.3rem;margin-top:auto;margin-bottom:.55rem;}
.price-now{color:var(--gold-bright);font-weight:700;font-size:.95rem;}
.price-old{color:var(--muted);font-size:.65rem;text-decoration:line-through;}
.buy-btn{width:100%;background:linear-gradient(135deg,#e8c467,#c9a23a);color:#070707;border:none;border-radius:6px;padding:.5rem;font-size:.7rem;font-weight:700;letter-spacing:.8px;text-transform:uppercase;cursor:pointer;transition:.25s;}
.buy-btn:hover{background:linear-gradient(135deg,#f5d77f,#d9b54a);box-shadow:0 0 14px rgba(240,201,107,.45);}

/* MODAL */
.modal-overlay{position:fixed;inset:0;background:rgba(0,0,0,.82);backdrop-filter:blur(4px);display:none;align-items:center;justify-content:center;padding:1rem;z-index:500;}
.modal-overlay.open{display:flex;}
.modal{background:#101010;border:1px solid rgba(212,175,55,.45);border-radius:14px;max-width:460px;width:100%;max-height:92vh;overflow-y:auto;position:relative;box-shadow:0 20px 60px rgba(0,0,0,.7),0 0 0 1px rgba(212,175,55,.15);animation:modalIn .28s ease;}
@keyframes modalIn{from{opacity:0;transform:translateY(14px) scale(.98);}to{opacity:1;transform:translateY(0) scale(1);}}
.modal-close{position:absolute;top:.6rem;right:.6rem;width:34px;height:34px;border-radius:50%;background:rgba(7,7,7,.85);border:1px solid var(--gold);color:var(--gold);font-size:1.2rem;line-height:1;display:grid;place-items:center;cursor:pointer;z-index:3;transition:.25s;}
.modal-close:hover{background:var(--gold);color:#070707;}

/* GALERIA */
.gallery{position:relative;background:#0d0d0d;}
.gallery-img{width:100%;aspect-ratio:1/1;object-fit:cover;display:block;}
.gallery-counter{position:absolute;top:.6rem;left:.6rem;background:rgba(7,7,7,.8);border:1px solid rgba(212,175,55,.5);color:var(--gold);font-size:.65rem;padding:.2rem .5rem;border-radius:4px;letter-spacing:1px;}
.gallery-nav{position:absolute;top:50%;transform:translateY(-50%);width:34px;height:34px;border-radius:50%;background:rgba(7,7,7,.75);border:1px solid rgba(212,175,55,.55);color:var(--gold);font-size:1.1rem;line-height:1;display:grid;place-items:center;cursor:pointer;transition:.25s;z-index:2;}
.gallery-nav:hover{background:var(--gold);color:#070707;}
.gallery-nav.prev{left:.6rem;}
.gallery-nav.next{right:.6rem;}
.thumbs{display:flex;gap:.45rem;padding:.7rem 1.3rem .2rem;overflow-x:auto;scrollbar-width:none;}
.thumbs::-webkit-scrollbar{display:none;}
.thumb{flex:0 0 auto;width:58px;height:58px;border-radius:6px;overflow:hidden;border:1px solid var(--line);cursor:pointer;opacity:.6;transition:.25s;}
.thumb img{width:100%;height:100%;object-fit:cover;display:block;}
.thumb.active{border-color:var(--gold);opacity:1;box-shadow:0 0 0 2px var(--gold-soft);}

.modal-body{padding:1rem 1.3rem 1.4rem;}
.modal-cat{font-size:.62rem;letter-spacing:2px;color:var(--gold);text-transform:uppercase;margin-bottom:.4rem;}
.modal-name{font-family:'Playfair Display',serif;font-size:1.25rem;font-weight:500;color:var(--ivory);line-height:1.3;margin-bottom:.6rem;}
.modal-desc{font-size:.82rem;line-height:1.55;color:#c9c9c9;margin-bottom:1rem;}
.modal-price{display:flex;align-items:baseline;gap:.5rem;margin-bottom:1.1rem;}
.modal-price-now{color:var(--gold-bright);font-weight:700;font-size:1.3rem;}
.modal-price-old{color:var(--muted);font-size:.8rem;text-decoration:line-through;}
.modal-buy{width:100%;background:linear-gradient(135deg,#e8c467,#c9a23a);color:#070707;border:none;border-radius:8px;padding:.85rem;font-size:.78rem;font-weight:700;letter-spacing:1px;text-transform:uppercase;cursor:pointer;transition:.25s;}
.modal-buy:hover{background:linear-gradient(135deg,#f5d77f,#d9b54a);box-shadow:0 0 16px rgba(240,201,107,.45);}
</style>
</head>
<body>

<canvas id="confetti" style="position:fixed;inset:0;width:100%;height:100%;pointer-events:none;z-index:999;"></canvas>

<div class="brand">
  <h1>Zion Multimarcas</h1>
  <div class="sub">Catálogo · Edição 2026</div>
  <div class="divider"></div>
</div>

<div class="topbar">
  <div class="search-row">
    <div class="search-box">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="7"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
      <input type="text" id="search" placeholder="Buscar no catálogo..." oninput="applyFilters()">
    </div>
    <button class="search-btn" onclick="applyFilters()">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="7"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
    </button>
  </div>
</div>

<div class="categories-scroll">
  <div class="cat-circle active" onclick="setCategory('all')"><div class="cat-img">✦</div><span>Todos</span></div>
  <div class="cat-circle" onclick="setCategory('calcados')"><div class="cat-img">👟</div><span>Calçados</span></div>
  <div class="cat-circle" onclick="setCategory('blusas')"><div class="cat-img">👕</div><span>Blusas</span></div>
  <div class="cat-circle" onclick="setCategory('calcas')"><div class="cat-img">👖</div><span>Calças</span></div>
  <div class="cat-circle" onclick="setCategory('shorts')"><div class="cat-img">🩳</div><span>Shorts</span></div>
</div>

<div class="grid" id="grid"></div>

<!-- MODAL -->
<div class="modal-overlay" id="modal-overlay" onclick="closeModal(event)">
  <div class="modal" onclick="event.stopPropagation()">
    <button class="modal-close" onclick="closeModal()" aria-label="Fechar">×</button>

    <div class="gallery">
      <img class="gallery-img" id="gallery-img" alt="">
      <span class="gallery-counter" id="gallery-counter">1 / 3</span>
      <button class="gallery-nav prev" onclick="prevImage()" aria-label="Anterior">‹</button>
      <button class="gallery-nav next" onclick="nextImage()" aria-label="Próxima">›</button>
    </div>
    <div class="thumbs" id="thumbs"></div>

    <div class="modal-body">
      <div class="modal-cat" id="modal-cat"></div>
      <h3 class="modal-name" id="modal-name"></h3>
      <p class="modal-desc" id="modal-desc"></p>
      <div class="modal-price">
        <span class="modal-price-now" id="modal-price-now"></span>
        <span class="modal-price-old" id="modal-price-old"></span>
      </div>
      <button class="modal-buy" id="modal-buy" onclick="contactProductFromModal()">Tenho interesse</button>
    </div>
  </div>
</div>

<script>
// helper para gerar 3 imagens placeholder por produto
function imgs(prefix){
  return [
    `https://via.placeholder.com/600x600/121212/d4af37?text=${prefix}+A`,
    `https://via.placeholder.com/600x600/121212/d4af37?text=${prefix}+B`,
    `https://via.placeholder.com/600x600/121212/d4af37?text=${prefix}+C`
  ];
}

const products = [
  // CALÇADOS
  { id: 1,  name: "Tênis Runner Black Premium",    category: "calcados", categoryLabel: "Calçado", price: 549.90, oldPrice: 749.90, description: "Tênis de corrida com cabedal respirável, solado amortecido e detalhes em dourado. Ideal para o dia a dia com conforto e estilo.", images: imgs("Calcado01") },
  { id: 2,  name: "Tênis Court White Classic",     category: "calcados", categoryLabel: "Calçado", price: 479.90, oldPrice: 599.90, description: "Modelo clássico de corte baixo em branco, combina com qualquer look. Solado de borracha antiderrapante e acabamento premium.", images: imgs("Calcado02") },
  { id: 3,  name: "Tênis High Gold Edition",       category: "calcados", categoryLabel: "Calçado", price: 699.90, oldPrice: 899.90, description: "Tênis de cano alto com detalhes dourados metálicos. Peça de destaque para quem busca presença e sofisticação.", images: imgs("Calcado03") },
  { id: 4,  name: "Tênis Chunky Gold Street",      category: "calcados", categoryLabel: "Calçado", price: 629.90, oldPrice: 799.90, description: "Solado chunky com linha dourada e cabedal em preto. Estilo streetwear com muito conforto.", images: imgs("Calcado04") },
  { id: 5,  name: "Tênis Slip-On Black",           category: "calcados", categoryLabel: "Calçado", price: 399.90, oldPrice: 499.90, description: "Prático e moderno, sem cadarço. Cabedal elástico preto e forro macio. Perfeito para o uso diário.", images: imgs("Calcado05") },
  { id: 6,  name: "Tênis Retro Gold Suede",        category: "calcados", categoryLabel: "Calçado", price: 579.90, oldPrice: 699.90, description: "Inspirado nos clássicos anos 80, com camurça dourada e detalhes em preto. Conforto e personalidade.", images: imgs("Calcado06") },
  { id: 7,  name: "Tênis Low Premium Black",       category: "calcados", categoryLabel: "Calçado", price: 749.90, oldPrice: 949.90, description: "Linha premium em couro legítimo preto. Acabamento impecável, palmilha em memória e durabilidade superior.", images: imgs("Calcado07") },
  { id: 8,  name: "Tênis Trail All Black",         category: "calcados", categoryLabel: "Calçado", price: 589.90, oldPrice: 729.90, description: "Modelo robusto para trilhas e caminhadas. Solado com aderência reforçada e cabedal resistente à água.", images: imgs("Calcado08") },
  { id: 9,  name: "Tênis Canvas Gold Classic",     category: "calcados", categoryLabel: "Calçado", price: 349.90, oldPrice: 429.90, description: "Tênis de lona com detalhes dourados e solado vulcanizado. Leve, casual e cheio de estilo.", images: imgs("Calcado09") },
  { id: 10, name: "Tênis Knit Gold Knitwear",      category: "calcados", categoryLabel: "Calçado", price: 659.90, oldPrice: 829.90, description: "Cabedal em tecido knit respirável com fios dourados. Ajuste tipo meia e conforto extremo.", images: imgs("Calcado10") },
  { id: 11, name: "Tênis Classic Black Leather",   category: "calcados", categoryLabel: "Calçado", price: 429.90, oldPrice: 549.90, description: "O clássico atemporal em couro preto, com costuras discretas e solado fino. Combina com tudo.", images: imgs("Calcado11") },
  { id: 12, name: "Tênis Platform Gold Bold",      category: "calcados", categoryLabel: "Calçado", price: 679.90, oldPrice: 849.90, description: "Solado plataforma com detalhe dourado marcante. Design ousado para quem gosta de se destacar.", images: imgs("Calcado12") },
  { id: 13, name: "Tênis Suede Gold Luxury",       category: "calcados", categoryLabel: "Calçado", price: 719.90, oldPrice: 899.90, description: "Camurça premium em tom dourado com forro em couro. Acabamento de alto padrão.", images: imgs("Calcado13") },
  { id: 14, name: "Tênis Mesh Black Sport",        category: "calcados", categoryLabel: "Calçado", price: 459.90, oldPrice: 579.90, description: "Tênis esportivo com tela mesh leve, solado flexível e detalhes discretos em dourado.", images: imgs("Calcado14") },
  { id: 15, name: "Tênis Limited Edition Gold",    category: "calcados", categoryLabel: "Calçado", price: 899.90, oldPrice: 1199.90, description: "Edição limitada com detalhes exclusivos em dourado metálico. Peça de coleção, com estoque reduzido.", images: imgs("Calcado15") },

  // BLUSAS
  { id: 16, name: "Blusa Oversized Preta Street",  category: "blusas", categoryLabel: "Blusa", price: 189.90, oldPrice: 259.90, description: "Blusa oversized em algodão pesado com modelagem larga e caimento perfeito. Estilo streetwear autêntico.", images: imgs("Blusa01") },
  { id: 17, name: "Blusa Manga Longa Gold",        category: "blusas", categoryLabel: "Blusa", price: 219.90, oldPrice: 289.90, description: "Manga longa com detalhe dourado sutil. Tecido macio e modelagem justa, ideal para compor looks elegantes.", images: imgs("Blusa02") },
  { id: 18, name: "Blusa Cropped Gold Luxo",       category: "blusas", categoryLabel: "Blusa", price: 169.90, oldPrice: 229.90, description: "Cropped de tecido premium com brilho discreto. Combina com calças de cintura alta e saias.", images: imgs("Blusa03") },
  { id: 19, name: "Blusa Regata Preta Básica",     category: "blusas", categoryLabel: "Blusa", price: 129.90, oldPrice: 179.90, description: "Regata básica em malha de algodão com excelente elasticidade. Essencial no guarda-roupa.", images: imgs("Blusa04") },
  { id: 20, name: "Blusa Moletom Gold Premium",    category: "blusas", categoryLabel: "Blusa", price: 289.90, oldPrice: 369.90, description: "Moletom premium com forro felpado e detalhe dourado no capuz. Conforto absoluto para os dias frios.", images: imgs("Blusa05") },
  { id: 21, name: "Blusa Básica Marfim Algodão",   category: "blusas", categoryLabel: "Blusa", price: 149.90, oldPrice: 199.90, description: "Blusa básica em algodão na cor marfim. Tecido leve, respirável e muito confortável.", images: imgs("Blusa06") },
  { id: 22, name: "Blusa Tricot Preta Inverno",    category: "blusas", categoryLabel: "Blusa", price: 259.90, oldPrice: 329.90, description: "Tricot preto de fio nobre, quente e elegante. Ideal para compor produções sofisticadas no inverno.", images: imgs("Blusa07") },
  { id: 23, name: "Blusa Gola Alta Gold Elegance", category: "blusas", categoryLabel: "Blusa", price: 199.90, oldPrice: 259.90, description: "Gola alta com detalhe dourado. Peça versátil que vai do escritório ao jantar.", images: imgs("Blusa08") },
  { id: 24, name: "Blusa Seda Marfim Luxo",        category: "blusas", categoryLabel: "Blusa", price: 279.90, oldPrice: 359.90, description: "Blusa em seda legítima na cor marfim. Caimento fluido, toque suave e brilho natural.", images: imgs("Blusa09") },
  { id: 25, name: "Blusa Linho Preta Verão",       category: "blusas", categoryLabel: "Blusa", price: 229.90, oldPrice: 289.90, description: "Linho puro preto, perfeito para o verão. Fresco, leve e atemporal.", images: imgs("Blusa10") },
  { id: 26, name: "Blusa Canelada Gold Fit",       category: "blusas", categoryLabel: "Blusa", price: 159.90, oldPrice: 199.90, description: "Blusa canelada com modelagem justa e toque acetinado. Alonga a silhueta e valoriza o corpo.", images: imgs("Blusa11") },
  { id: 27, name: "Blusa Manga Bufante Preta",     category: "blusas", categoryLabel: "Blusa", price: 249.90, oldPrice: 319.90, description: "Mangas bufantes com elástico nos punhos. Peça romântica e cheia de personalidade.", images: imgs("Blusa12") },
  { id: 28, name: "Blusa Polo Preta Premium",      category: "blusas", categoryLabel: "Blusa", price: 179.90, oldPrice: 239.90, description: "Polo em piquet de algodão com acabamento fino. Clássica, versátil e sempre elegante.", images: imgs("Blusa13") },
  { id: 29, name: "Blusa Cropped Gold Trend",      category: "blusas", categoryLabel: "Blusa", price: 139.90, oldPrice: 189.90, description: "Cropped tendência com detalhe dourado. Moderna, jovem e fácil de combinar.", images: imgs("Blusa14") },
  { id: 30, name: "Blusa Premium Marfim Bold",     category: "blusas", categoryLabel: "Blusa", price: 299.90, oldPrice: 389.90, description: "Blusa premium em tecido de alta qualidade, cor marfim e modelagem ampla. Sofisticação em cada detalhe.", images: imgs("Blusa15") },

  // CALÇAS
  { id: 31, name: "Calça Cargo Preta Utilitária",  category: "calcas", categoryLabel: "Calça", price: 289.90, oldPrice: 369.90, description: "Calça cargo com bolsos laterais e modelagem reta. Prática, resistente e cheia de estilo.", images: imgs("Calca01") },
  { id: 32, name: "Calça Reta Marfim Classic",     category: "calcas", categoryLabel: "Calça", price: 259.90, oldPrice: 329.90, description: "Calça reta em tom marfim com caimento impecável. Combina com qualquer blusa e ocasião.", images: imgs("Calca02") },
  { id: 33, name: "Calça Wide Leg Preta",          category: "calcas", categoryLabel: "Calça", price: 329.90, oldPrice: 419.90, description: "Calça wide leg preta com cintura alta. Alonga a silhueta e proporciona elegância imediata.", images: imgs("Calca03") },
  { id: 34, name: "Calça Jogger Gold Comfort",     category: "calcas", categoryLabel: "Calça", price: 239.90, oldPrice: 299.90, description: "Jogger com punhos elásticos e detalhe dourado. Conforto para o dia a dia sem perder o estilo.", images: imgs("Calca04") },
  { id: 35, name: "Calça Skinny Gold Fit",         category: "calcas", categoryLabel: "Calça", price: 249.90, oldPrice: 319.90, description: "Skinny de alta elasticidade com costura dourada discreta. Modelagem justa e confortável.", images: imgs("Calca05") },
  { id: 36, name: "Calça Alfaiataria Preta",       category: "calcas", categoryLabel: "Calça", price: 299.90, oldPrice: 379.90, description: "Alfaiataria preta com caimento social. Perfeita para o trabalho ou eventos formais.", images: imgs("Calca06") },
  { id: 37, name: "Calça Flare Gold Elegance",     category: "calcas", categoryLabel: "Calça", price: 279.90, oldPrice: 349.90, description: "Modelagem flare que alonga a perna, com detalhe dourado na barra. Elegância e movimento.", images: imgs("Calca07") },
  { id: 38, name: "Calça Premium Preta Couro",     category: "calcas", categoryLabel: "Calça", price: 349.90, oldPrice: 449.90, description: "Calça em couro ecológico premium, textura sofisticada e brilho controlado. Atitude e estilo.", images: imgs("Calca08") },
  { id: 39, name: "Calça Jeans Preta Slim",        category: "calcas", categoryLabel: "Calça", price: 269.90, oldPrice: 339.90, description: "Jeans preto slim com lavagem escura e leve stretch. Curinga no guarda-roupa.", images: imgs("Calca09") },
  { id: 40, name: "Calça Mom Marfim Vintage",      category: "calcas", categoryLabel: "Calça", price: 289.90, oldPrice: 359.90, description: "Mom fit em tom marfim com lavagem vintage. Cintura alta e modelagem confortável.", images: imgs("Calca10") },
  { id: 41, name: "Calça Pantalona Gold Luxo",     category: "calcas", categoryLabel: "Calça", price: 319.90, oldPrice: 399.90, description: "Pantalona de cintura alta com detalhe dourado. Alonga e valoriza qualquer produção.", images: imgs("Calca11") },
  { id: 42, name: "Calça Cargo Marfim Casual",     category: "calcas", categoryLabel: "Calça", price: 299.90, oldPrice: 369.90, description: "Cargo casual em tom marfim, com bolsos e caimento reto. Praticidade e estilo para o dia a dia.", images: imgs("Calca12") },
  { id: 43, name: "Calça Legging Preta Fitness",   category: "calcas", categoryLabel: "Calça", price: 159.90, oldPrice: 209.90, description: "Legging fitness de alta compressão, tecido respirável e cós largo. Perfeita para treinos.", images: imgs("Calca13") },
  { id: 44, name: "Calça Reta Cinza Urbana",       category: "calcas", categoryLabel: "Calça", price: 249.90, oldPrice: 319.90, description: "Calça reta cinza de tecido leve, ideal para o trabalho e o dia a dia. Versátil e discreta.", images: imgs("Calca14") },
  { id: 45, name: "Calça Wide Leg Gold Bold",      category: "calcas", categoryLabel: "Calça", price: 339.90, oldPrice: 429.90, description: "Wide leg com detalhe dourado marcante na cintura. Peça de destaque, cheia de presença.", images: imgs("Calca15") },

  // SHORTS
  { id: 46, name: "Short Alfaiataria Gold",        category: "shorts", categoryLabel: "Short", price: 199.90, oldPrice: 259.90, description: "Short de alfaiataria com acabamento premium e detalhe dourado. Elegância para o verão.", images: imgs("Short01") },
  { id: 47, name: "Short Jeans Preto Street",      category: "shorts", categoryLabel: "Short", price: 179.90, oldPrice: 229.90, description: "Short jeans preto com lavagem desgastada. Estilo streetwear e muito conforto.", images: imgs("Short02") },
  { id: 48, name: "Short Esportivo Marfim",        category: "shorts", categoryLabel: "Short", price: 139.90, oldPrice: 179.90, description: "Short esportivo leve em tom marfim, com elástico e cordão. Perfeito para atividades físicas.", images: imgs("Short03") },
  { id: 49, name: "Short Cargo Preto Utilitário",  category: "shorts", categoryLabel: "Short", price: 209.90, oldPrice: 269.90, description: "Short cargo com bolsos utilitários e modelagem confortável. Prático e estiloso.", images: imgs("Short04") },
  { id: 50, name: "Short Linho Gold Verão",        category: "shorts", categoryLabel: "Short", price: 169.90, oldPrice: 219.90, description: "Short de linho com detalhe dourado. Fresco, leve e perfeito para os dias quentes.", images: imgs("Short05") },
  { id: 51, name: "Short Praia Marfim Bold",       category: "shorts", categoryLabel: "Short", price: 119.90, oldPrice: 159.90, description: "Short praia em tom marfim com secagem rápida. Conforto e estilo para o verão.", images: imgs("Short06") },
  { id: 52, name: "Short Jeans Gold Destroyed",    category: "shorts", categoryLabel: "Short", price: 189.90, oldPrice: 249.90, description: "Short jeans destroyed com detalhe dourado. Moderno e cheio de personalidade.", images: imgs("Short07") },
  { id: 53, name: "Short Ciclista Preto Fit",      category: "shorts", categoryLabel: "Short", price: 149.90, oldPrice: 199.90, description: "Short ciclista de alta compressão, tecido respirável e cós largo. Perfeito para treinos.", images: imgs("Short08") },
  { id: 54, name: "Short Sarja Gold Casual",       category: "shorts", categoryLabel: "Short", price: 179.90, oldPrice: 229.90, description: "Short de sarja com acabamento dourado discreto. Casual e fácil de combinar.", images: imgs("Short09") },
  { id: 55, name: "Short Jeans Claro Summer",      category: "shorts", categoryLabel: "Short", price: 199.90, oldPrice: 259.90, description: "Short jeans claro com lavagem suave. Leve e perfeito para o verão.", images: imgs("Short10") },
  { id: 56, name: "Short Running Gold Pro",        category: "shorts", categoryLabel: "Short", price: 129.90, oldPrice: 169.90, description: "Short de corrida com tecnologia de secagem rápida e detalhe dourado. Leve e resistente.", images: imgs("Short11") },
  { id: 57, name: "Short Alfaiataria Preto",       category: "shorts", categoryLabel: "Short", price: 219.90, oldPrice: 279.90, description: "Short de alfaiataria preto, com caimento impecável. Do escritório ao happy hour.", images: imgs("Short12") },
  { id: 58, name: "Short Moletom Gold Comfort",    category: "shorts", categoryLabel: "Short", price: 159.90, oldPrice: 209.90, description: "Short de moletom felpado com detalhe dourado no cordão. Conforto absoluto para o dia a dia.", images: imgs("Short13") },
  { id: 59, name: "Short Jeans Destroyed Black",   category: "shorts", categoryLabel: "Short", price: 209.90, oldPrice: 269.90, description: "Short jeans preto destroyed com acabamento premium. Atitude e estilo.", images: imgs("Short14") },
  { id: 60, name: "Short Premium Marfim Bold",     category: "shorts", categoryLabel: "Short", price: 239.90, oldPrice: 299.90, description: "Short premium em tecido nobre na cor marfim. Acabamento refinado e muito conforto.", images: imgs("Short15") }
];

const WHATSAPP = "5591985341765";
let state = { category: "all", search: "" };
let currentProductId = null;
let currentImageIndex = 0;

function render(){
  const grid = document.getElementById("grid");
  let list = products.slice();
  if(state.category !== "all") list = list.filter(p => p.category === state.category);
  if(state.search.trim()){
    const q = state.search.toLowerCase();
    list = list.filter(p => p.name.toLowerCase().includes(q));
  }
  if(list.length === 0){
    grid.innerHTML = '<div style="grid-column:1/-1;text-align:center;padding:3rem 1rem;color:#8a8a8a;font-size:.85rem;">Nenhum produto encontrado.</div>';
    return;
  }
  grid.innerHTML = list.map(p => `
    <div class="item" onclick="openModal(${p.id})">
      <div class="item-img-wrap">
        <img src="${p.images[0]}" alt="${p.name}" onerror="this.src='https://via.placeholder.com/600x600/121212/d4af37?text=Sem+Imagem'">
        <span class="badge-cat">${p.categoryLabel}</span>
      </div>
      <div class="item-info">
        <div class="item-name">${p.name}</div>
        <div class="price-row">
          <span class="price-now">R$ ${p.price.toFixed(2).replace('.', ',')}</span>
          <span class="price-old">R$ ${p.oldPrice.toFixed(2).replace('.', ',')}</span>
        </div>
        <button class="buy-btn" onclick="event.stopPropagation(); contactProduct(${p.id})">Tenho interesse</button>
      </div>
    </div>
  `).join("");
}

function setCategory(cat){
  state.category = cat;
  const cats = ["all","calcados","blusas","calcas","shorts"];
  const idx = cats.indexOf(cat);
  document.querySelectorAll(".cat-circle").forEach((c,i)=>c.classList.toggle("active", i===idx));
  render();
}

function applyFilters(){
  state.search = document.getElementById("search").value;
  render();
}

function contactProduct(id){
  const p = products.find(x => x.id === id);
  const msg = `Olá! Tenho interesse no produto: ${p.name} (${p.categoryLabel}) - R$ ${p.price.toFixed(2).replace('.', ',')}`;
  window.open(`https://wa.me/${WHATSAPP}?text=${encodeURIComponent(msg)}`, '_blank');
}

/* ===== MODAL + GALERIA ===== */
function openModal(id){
  const p = products.find(x => x.id === id);
  if(!p) return;
  currentProductId = id;
  currentImageIndex = 0;

  document.getElementById("modal-cat").textContent = p.categoryLabel;
  document.getElementById("modal-name").textContent = p.name;
  document.getElementById("modal-desc").textContent = p.description;
  document.getElementById("modal-price-now").textContent = "R$ " + p.price.toFixed(2).replace('.', ',');
  document.getElementById("modal-price-old").textContent = "R$ " + p.oldPrice.toFixed(2).replace('.', ',');

  renderThumbs(p);
  updateGalleryImage();

  document.getElementById("modal-overlay").classList.add("open");
  document.body.style.overflow = "hidden";
}

function renderThumbs(p){
  const thumbsEl = document.getElementById("thumbs");
  thumbsEl.innerHTML = p.images.map((src, i) => `
    <div class="thumb ${i === 0 ? 'active' : ''}" onclick="selectImage(${i})">
      <img src="${src}" alt="${p.name} ${i+1}">
    </div>
  `).join("");
}

function updateGalleryImage(){
  const p = products.find(x => x.id === currentProductId);
  if(!p) return;
  document.getElementById("gallery-img").src = p.images[currentImageIndex];
  document.getElementById("gallery-img").alt = p.name;
  document.getElementById("gallery-counter").textContent = `${currentImageIndex+1} / ${p.images.length}`;
  document.querySelectorAll(".thumb").forEach((t,i)=>t.classList.toggle("active", i===currentImageIndex));
}

function selectImage(i){
  currentImageIndex = i;
  updateGalleryImage();
}

function nextImage(){
  const p = products.find(x => x.id === currentProductId);
  if(!p) return;
  currentImageIndex = (currentImageIndex + 1) % p.images.length;
  updateGalleryImage();
}

function prevImage(){
  const p = products.find(x => x.id === currentProductId);
  if(!p) return;
  currentImageIndex = (currentImageIndex - 1 + p.images.length) % p.images.length;
  updateGalleryImage();
}

function closeModal(e){
  if(e && e.target && e.target.id !== "modal-overlay") return;
  document.getElementById("modal-overlay").classList.remove("open");
  document.body.style.overflow = "";
}

function contactProductFromModal(){
  if(currentProductId != null) contactProduct(currentProductId);
}

document.addEventListener("keydown", function(e){
  if(document.getElementById("modal-overlay").classList.contains("open")){
    if(e.key === "Escape"){ closeModal(); }
    if(e.key === "ArrowRight"){ nextImage(); }
    if(e.key === "ArrowLeft"){ prevImage(); }
  }
});

render();

/* ===== CONFETES DOURADOS ===== */
(function(){
  const canvas = document.getElementById("confetti");
  const ctx = canvas.getContext("2d");
  const resize = () => { canvas.width = window.innerWidth; canvas.height = window.innerHeight; };
  resize(); window.addEventListener("resize", resize);
  const colors = ["#f0c96b","#d4af37","#fff2c2","#e8c467","#c9a23a"];
  const pieces = []; const TOTAL = 140;
  for (let i = 0; i < TOTAL; i++){
    pieces.push({
      x: Math.random()*canvas.width, y: Math.random()*-canvas.height,
      w: 6+Math.random()*6, h: 8+Math.random()*10,
      vx: -0.6+Math.random()*1.2, vy: 1.5+Math.random()*2.5,
      rot: Math.random()*Math.PI, vrot: -0.08+Math.random()*0.16,
      color: colors[Math.floor(Math.random()*colors.length)]
    });
  }
  const start = performance.now(); const DURATION = 3200;
  function draw(now){
    const elapsed = now - start;
    ctx.clearRect(0,0,canvas.width,canvas.height);
    const globalAlpha = elapsed > DURATION-1000 ? Math.max(0,1-(elapsed-(DURATION-1000))/1000) : 1;
    ctx.globalAlpha = globalAlpha;
    for (const p of pieces){
      p.x += p.vx; p.y += p.vy; p.rot += p.vrot;
      if (p.y > canvas.height+20){ p.y = -20; p.x = Math.random()*canvas.width; }
      ctx.save(); ctx.translate(p.x,p.y); ctx.rotate(p.rot);
      ctx.fillStyle = p.color; ctx.fillRect(-p.w/2,-p.h/2,p.w,p.h); ctx.restore();
    }
    if (elapsed < DURATION) requestAnimationFrame(draw);
    else ctx.clearRect(0,0,canvas.width,canvas.height);
  }
  requestAnimationFrame(draw);
})();
</script>

</body>
</html>

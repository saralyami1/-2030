<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description" content="مشروع مادة التقنية الرقمية: التعريف برؤية السعودية 2030 ومحاورها وأهدافها ودور التقنية في تحقيقها.">
<title>رؤية السعودية 2030</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Tajawal:wght@400;500;700;800&display=swap" rel="stylesheet">
<style>
  :root{
    --brown:#5b3a29;
    --brown-dark:#3e271b;
    --gold:#c9a227;
    --gold-soft:#e6cf86;
    --cream:#fbf5e9;
    --card:#ffffff;
    --text:#2b1d14;
    --muted:#6b5546;
    --radius:18px;
    --shadow:0 8px 24px rgba(91,58,41,.12);
  }
  *{box-sizing:border-box;margin:0;padding:0}
  html{scroll-behavior:smooth}
  body{
    font-family:'Tajawal',Tahoma,Arial,sans-serif;
    background:var(--cream);
    color:var(--text);
    line-height:1.9;
    font-size:17px;
  }
  a{color:inherit;text-decoration:none}
  section{scroll-margin-top:76px}

  /* ===== شريط التنقل ===== */
  .navbar{
    position:fixed;top:0;right:0;left:0;z-index:100;
    background:var(--brown-dark);
    box-shadow:0 2px 12px rgba(0,0,0,.25);
  }
  .nav-inner{
    max-width:1100px;margin:auto;padding:0 18px;
    height:64px;display:flex;align-items:center;justify-content:space-between;
  }
  .logo{color:var(--gold);font-weight:800;font-size:1.25rem;letter-spacing:.3px}
  .logo span{color:var(--cream)}
  #menu-toggle{display:none}
  .burger{
    display:flex;flex-direction:column;gap:5px;cursor:pointer;padding:8px;
  }
  .burger span{
    width:26px;height:3px;background:var(--gold);border-radius:3px;
    transition:.3s;
  }
  .nav-links{
    position:absolute;top:64px;right:0;left:0;
    background:var(--brown-dark);
    list-style:none;
    max-height:0;overflow:hidden;
    transition:max-height .4s ease;
  }
  .nav-links a{
    display:block;padding:14px 22px;color:var(--cream);
    border-top:1px solid rgba(230,207,134,.15);
    transition:.25s;
  }
  .nav-links a:hover{background:var(--brown);color:var(--gold-soft);padding-right:30px}
  #menu-toggle:checked ~ .nav-links{max-height:380px}
  #menu-toggle:checked ~ .burger span:nth-child(1){transform:translateY(8px) rotate(45deg)}
  #menu-toggle:checked ~ .burger span:nth-child(2){opacity:0}
  #menu-toggle:checked ~ .burger span:nth-child(3){transform:translateY(-8px) rotate(-45deg)}

  /* ===== الترويسة ===== */
  .hero{
    margin-top:64px;
    min-height:88vh;
    display:flex;align-items:center;justify-content:center;text-align:center;
    padding:60px 20px;
    color:var(--cream);
    background:
      radial-gradient(circle at 20% 20%, rgba(201,162,39,.25), transparent 45%),
      radial-gradient(circle at 80% 80%, rgba(201,162,39,.18), transparent 40%),
      linear-gradient(160deg,var(--brown-dark),var(--brown));
    position:relative;overflow:hidden;
  }
  .hero::after{
    content:"";position:absolute;bottom:-1px;right:0;left:0;height:60px;
    background:var(--cream);
    clip-path:ellipse(60% 100% at 50% 100%);
  }
  .hero-content{max-width:700px;animation:fadeUp 1s ease both}
  .badge{
    display:inline-block;padding:6px 18px;border:1px solid var(--gold);
    color:var(--gold-soft);border-radius:50px;font-size:.9rem;margin-bottom:18px;
  }
  .hero h1{
    font-size:2.4rem;line-height:1.4;font-weight:800;margin-bottom:14px;
  }
  .hero h1 em{font-style:normal;color:var(--gold)}
  .hero p{color:#eadfca;margin-bottom:28px;font-size:1.05rem}
  .btn{
    display:inline-block;padding:14px 34px;border-radius:50px;
    background:linear-gradient(135deg,var(--gold),#e0bd4a);
    color:var(--brown-dark);font-weight:800;font-size:1.05rem;
    box-shadow:0 6px 18px rgba(201,162,39,.4);
    transition:transform .3s, box-shadow .3s;
  }
  .btn:hover{transform:translateY(-4px);box-shadow:0 12px 26px rgba(201,162,39,.55)}
  .btn:active{transform:translateY(-1px)}

  /* ===== الأقسام ===== */
  .container{max-width:1100px;margin:auto;padding:70px 18px 20px}
  .section-title{text-align:center;margin-bottom:40px}
  .section-title h2{
    font-size:1.9rem;color:var(--brown);font-weight:800;display:inline-block;
    position:relative;padding-bottom:12px;
  }
  .section-title h2::after{
    content:"";position:absolute;bottom:0;right:25%;left:25%;height:4px;
    background:var(--gold);border-radius:4px;
  }
  .section-title p{color:var(--muted);margin-top:12px}

  .grid{display:grid;grid-template-columns:1fr;gap:22px}

  .card{
    background:var(--card);
    border-radius:var(--radius);
    padding:28px 24px;
    box-shadow:var(--shadow);
    border-top:5px solid var(--gold);
    transition:transform .35s ease, box-shadow .35s ease;
    animation:fadeUp .8s ease both;
  }
  .card:nth-child(2){animation-delay:.15s}
  .card:nth-child(3){animation-delay:.3s}
  .card:hover{
    transform:translateY(-8px);
    box-shadow:0 16px 34px rgba(91,58,41,.2);
  }
  .card .icon{
    width:56px;height:56px;border-radius:16px;
    background:linear-gradient(135deg,var(--brown),var(--brown-dark));
    color:var(--gold);display:flex;align-items:center;justify-content:center;
    font-size:1.7rem;margin-bottom:16px;
    transition:transform .4s;
  }
  .card:hover .icon{transform:rotate(-8deg) scale(1.1)}
  .card h3{color:var(--brown);font-size:1.3rem;margin-bottom:10px}
  .card p{color:var(--muted);margin-bottom:12px}
  .card ul,.card ol{padding-right:22px}
  .card li{margin-bottom:8px;transition:transform .25s, color .25s}
  .card li:hover{transform:translateX(-6px);color:var(--brown)}
  .card ul li::marker{color:var(--gold);font-size:1.2em}
  .card ol li::marker{color:var(--brown);font-weight:800}

  /* ===== قسم التقنية ===== */
  .tech{
    background:linear-gradient(180deg,#f3e9d2,var(--cream));
    margin-top:50px;
  }

  /* ===== قسم الدعوة ===== */
  .cta{
    max-width:1100px;margin:70px auto 0;padding:0 18px;
  }
  .cta-box{
    text-align:center;color:var(--cream);
    background:
      radial-gradient(circle at 85% 15%, rgba(201,162,39,.3), transparent 45%),
      linear-gradient(150deg,var(--brown),var(--brown-dark));
    border-radius:26px;padding:50px 24px;
    box-shadow:var(--shadow);
  }
  .cta-box h2{font-size:1.7rem;margin-bottom:12px;color:var(--gold-soft)}
  .cta-box p{margin-bottom:26px;color:#eadfca}

  /* ===== التذييل ===== */
  footer{
    margin-top:70px;background:var(--brown-dark);color:var(--cream);
    text-align:center;padding:30px 18px;
    border-top:4px solid var(--gold);
  }
  footer .name{color:var(--gold);font-weight:700;font-size:1.1rem}
  footer .copy{color:#cbbda4;font-size:.92rem;margin-top:6px}

  @keyframes fadeUp{
    from{opacity:0;transform:translateY(30px)}
    to{opacity:1;transform:translateY(0)}
  }
  @media (prefers-reduced-motion:reduce){
    *{animation:none!important;transition:none!important}
  }

  /* ===== شاشات أكبر ===== */
  @media (min-width:768px){
    .burger{display:none}
    .nav-links{
      position:static;max-height:none;overflow:visible;background:none;
      display:flex;gap:6px;
    }
    .nav-links a{border:none;padding:8px 16px;border-radius:50px}
    .nav-links a:hover{padding-right:16px}
    .hero h1{font-size:3.4rem}
    .grid{grid-template-columns:repeat(3,1fr)}
    .grid.two{grid-template-columns:repeat(2,1fr)}
  }
</style>
</head>
<body>

<!-- شريط التنقل -->
<nav class="navbar">
  <div class="nav-inner">
    <a href="#home" class="logo">رؤية <span>2030</span></a>
    <input type="checkbox" id="menu-toggle" aria-label="فتح القائمة">
    <label for="menu-toggle" class="burger" aria-hidden="true">
      <span></span><span></span><span></span>
    </label>
    <ul class="nav-links">
      <li><a href="#home">الرئيسية</a></li>
      <li><a href="#pillars">المحاور</a></li>
      <li><a href="#tech">التقنية الرقمية</a></li>
      <li><a href="#goals">الأهداف</a></li>
      <li><a href="#join">تواصل</a></li>
    </ul>
  </div>
</nav>

<!-- الترويسة -->
<header class="hero" id="home">
  <div class="hero-content">
    <span class="badge">مشروع مادة التقنية الرقمية</span>
    <h1>رؤية السعودية <em>2030</em><br>مستقبل يُبنى بالتقنية</h1>
    <p>تعرّف على أهم ملامح الرؤية التي أطلقتها المملكة عام 2016 لتنويع الاقتصاد وتحسين جودة الحياة، وكيف تقود التقنية الرقمية هذا التحول.</p>
    <a class="btn" href="https://www.vision2030.gov.sa" target="_blank" rel="noopener">زيارة الموقع الرسمي</a>
  </div>
</header>

<!-- المحاور -->
<section id="pillars">
  <div class="container">
    <div class="section-title">
      <h2>محاور الرؤية</h2>
      <p>ثلاثة محاور رئيسية تقوم عليها الرؤية</p>
    </div>
    <div class="grid">
      <article class="card">
        <div class="icon">🏛️</div>
        <h3>مجتمع حيوي</h3>
        <p>مجتمع متمسك بقيمه وهويته، ويعيش في بيئة إيجابية وجاذبة.</p>
        <ul>
          <li>تعزيز القيم الإسلامية والهوية الوطنية</li>
          <li>الاهتمام بالثقافة والترفيه والرياضة</li>
          <li>الرعاية الصحية وجودة الحياة</li>
        </ul>
      </article>
      <article class="card">
        <div class="icon">📈</div>
        <h3>اقتصاد مزدهر</h3>
        <p>اقتصاد متنوع يوفر الفرص للجميع ويقلل الاعتماد على النفط.</p>
        <ul>
          <li>تنمية القطاعات غير النفطية</li>
          <li>دعم المنشآت الصغيرة والمتوسطة</li>
          <li>جذب الاستثمارات المحلية والأجنبية</li>
        </ul>
      </article>
      <article class="card">
        <div class="icon">🌟</div>
        <h3>وطن طموح</h3>
        <p>حكومة فعّالة ومسؤولة، ومواطن يتحمل دوره في التنمية.</p>
        <ul>
          <li>الشفافية والحوكمة</li>
          <li>رفع كفاءة الخدمات الحكومية</li>
          <li>تمكين المواطن والقطاع غير الربحي</li>
        </ul>
      </article>
    </div>
  </div>
</section>

<!-- التقنية الرقمية -->
<section id="tech" class="tech">
  <div class="container">
    <div class="section-title">
      <h2>التقنية الرقمية ورؤية 2030</h2>
      <p>كيف تدعم التقنية تحقيق مستهدفات الرؤية</p>
    </div>
    <div class="grid two">
      <article class="card">
        <div class="icon">💻</div>
        <h3>مجالات التحول الرقمي</h3>
        <p>أبرز المجالات التي ظهر فيها أثر التقنية:</p>
        <ul>
          <li>الخدمات الحكومية الإلكترونية</li>
          <li>الذكاء الاصطناعي وتحليل البيانات</li>
          <li>الأمن السيبراني وحماية المعلومات</li>
          <li>المدفوعات الرقمية والتجارة الإلكترونية</li>
        </ul>
      </article>
      <article class="card">
        <div class="icon">📱</div>
        <h3>خطوات الاستفادة من الخدمات الرقمية</h3>
        <p>طريقة عامة لاستخدام أي خدمة حكومية رقمية:</p>
        <ol>
          <li>تحميل التطبيق الرسمي للخدمة</li>
          <li>التسجيل عبر الهوية الوطنية الرقمية</li>
          <li>اختيار الخدمة المطلوبة وتعبئة البيانات</li>
          <li>متابعة الطلب واستلام الإشعارات</li>
        </ol>
      </article>
    </div>
  </div>
</section>

<!-- الأهداف -->
<section id="goals">
  <div class="container">
    <div class="section-title">
      <h2>أهداف رئيسية</h2>
      <p>مستهدفات تسعى الرؤية إلى تحقيقها</p>
    </div>
    <div class="grid two">
      <article class="card">
        <div class="icon">🎯</div>
        <h3>أهداف اقتصادية</h3>
        <ol>
          <li>رفع مساهمة القطاع الخاص في الناتج المحلي</li>
          <li>زيادة الصادرات غير النفطية</li>
          <li>خفض معدلات البطالة</li>
          <li>تنمية قطاع السياحة</li>
        </ol>
      </article>
      <article class="card">
        <div class="icon">🤝</div>
        <h3>أهداف اجتماعية</h3>
        <ul>
          <li>رفع مشاركة المرأة في سوق العمل</li>
          <li>تحسين جودة الحياة في المدن</li>
          <li>زيادة ممارسة الرياضة والأنشطة الثقافية</li>
          <li>تعزيز العمل التطوعي</li>
        </ul>
      </article>
    </div>
  </div>
</section>

<!-- قسم الدعوة -->
<section id="join" class="cta">
  <div class="cta-box">

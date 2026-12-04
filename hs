<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>С любовью, маме 💐</title>
<style>
  /* ===== БАЗОВЫЕ НАСТРОЙКИ ===== */
  * { margin: 0; padding: 0; box-sizing: border-box; }

  body {
    font-family: 'Georgia', 'Times New Roman', serif;
    background: linear-gradient(135deg, #fdf6f0 0%, #fce4ec 50%, #f8e1f4 100%);
    min-height: 100vh;
    overflow-x: hidden;
    color: #4a3b3b;
  }

  /* ===== ЛЕТАЮЩИЕ ЛЕПЕСТКИ / СЕРДЕЧКИ ===== */
  .petal {
    position: fixed;
    top: -10vh;
    font-size: 1.4rem;
    opacity: 0.7;
    animation: fall linear infinite;
    pointer-events: none;
    z-index: 1;
  }
  @keyframes fall {
    0%   { transform: translateY(-10vh) rotate(0deg); opacity: 0; }
    10%  { opacity: 0.8; }
    100% { transform: translateY(110vh) rotate(360deg); opacity: 0; }
  }

  /* ===== КОНТЕЙНЕР ===== */
  .container {
    position: relative;
    z-index: 2;
    max-width: 820px;
    margin: 0 auto;
    padding: 60px 24px 80px;
    text-align: center;
  }

  /* ===== ЗАГОЛОВОК ===== */
  .title {
    font-size: clamp(2rem, 6vw, 3.4rem);
    font-weight: 700;
    color: #b03a5b;
    letter-spacing: 1px;
    margin-bottom: 12px;
    animation: fadeDown 1.2s ease both;
    text-shadow: 0 2px 12px rgba(176, 58, 91, 0.15);
  }
  .subtitle {
    font-size: clamp(1rem, 2.5vw, 1.3rem);
    font-style: italic;
    color: #a67c8a;
    margin-bottom: 40px;
    animation: fadeDown 1.2s 0.2s ease both;
  }
  @keyframes fadeDown {
    from { opacity: 0; transform: translateY(-24px); }
    to   { opacity: 1; transform: translateY(0); }
  }

  /* ===== ОТКРЫТКА ===== */
  .card {
    background: rgba(255, 255, 255, 0.75);
    backdrop-filter: blur(12px);
    -webkit-backdrop-filter: blur(12px);
    border-radius: 28px;
    padding: 48px 36px;
    box-shadow: 0 20px 60px rgba(176, 58, 91, 0.12),
                inset 0 1px 0 rgba(255,255,255,0.8);
    border: 1px solid rgba(255, 255, 255, 0.7);
    animation: fadeUp 1.2s 0.4s ease both;
  }
  @keyframes fadeUp {
    from { opacity: 0; transform: translateY(40px); }
    to   { opacity: 1; transform: translateY(0); }
  }

  /* ===== ФОТО ===== */
  .photo-wrap {
    margin: 0 auto 36px;
    width: clamp(180px, 45vw, 260px);
    height: clamp(180px, 45vw, 260px);
    border-radius: 50%;
    padding: 6px;
    background: linear-gradient(135deg, #f8bbd0, #e1bee7, #f8bbd0);
    box-shadow: 0 12px 40px rgba(176, 58, 91, 0.25);
    animation: float 5s ease-in-out infinite;
  }
  .photo-wrap img {
    width: 100%;
    height: 100%;
    border-radius: 50%;
    object-fit: cover;
    border: 4px solid #fff;
    display: block;
  }
  @keyframes float {
    0%, 100% { transform: translateY(0); }
    50%      { transform: translateY(-12px); }
  }

  /* ===== ТЕКСТ ПОЗДРАВЛЕНИЯ ===== */
  .greeting {
    font-size: clamp(1.05rem, 2.4vw, 1.25rem);
    line-height: 1.85;
    color: #5a4a4f;
    max-width: 600px;
    margin: 0 auto 36px;
  }
  .greeting p { margin-bottom: 18px; }
  .signature {
    font-style: italic;
    color: #b03a5b;
    font-size: 1.15rem;
    margin-top: 8px;
  }

  /* ===== КНОПКА-СЮРПРИЗ ===== */
  .btn {
    display: inline-block;
    padding: 16px 44px;
    font-size: 1.05rem;
    font-family: inherit;
    font-weight: 600;
    color: #fff;
    background: linear-gradient(135deg, #e07a9a, #b03a5b);
    border: none;
    border-radius: 50px;
    cursor: pointer;
    box-shadow: 0 10px 30px rgba(176, 58, 91, 0.35);
    transition: transform 0.25s ease, box-shadow 0.25s ease;
    letter-spacing: 0.5px;
  }
  .btn:hover {
    transform: translateY(-3px) scale(1.03);
    box-shadow: 0 16px 40px rgba(176, 58, 91, 0.45);
  }
  .btn:active { transform: translateY(0) scale(0.98); }

  /* ===== СЮРПРИЗ-СООБЩЕНИЕ ===== */
  .surprise {
    margin-top: 32px;
    font-size: 1.15rem;
    color: #b03a5b;
    font-style: italic;
    opacity: 0;
    transform: scale(0.9);
    transition: opacity 0.6s ease, transform 0.6s ease;
  }
  .surprise.show {
    opacity: 1;
    transform: scale(1);
  }

  /* ===== ПОДВАЛ ===== */
  .footer {
    margin-top: 48px;
    font-size: 0.9rem;
    color: #b08a99;
    animation: fadeUp 1.2s 0.8s ease both;
  }

  /* ===== АДАПТИВ ===== */
  @media (max-width: 480px) {
    .card { padding: 32px 20px; border-radius: 22px; }
    .container { padding: 40px 16px 60px; }
  }
</style>
</head>
<body>

<!-- Летающие лепестки (генерируются скриптом) -->

<div class="container">

  <h1 class="title">Мамочка, с днём рождения! 🌸</h1>
  <p class="subtitle">Самому любимому человеку на свете</p>

  <div class="card">

    <!-- ===== ЗАМЕНИТЕ photo.jpg НА СВОЁ ФОТО ===== -->
    <div class="photo-wrap">
      <img src="photo.jpg" alt="Мама">
    </div>

    <div class="greeting">
      <!-- ===== ЗАМЕНИТЕ ТЕКСТ НА СВОЁ ПОЗДРАВЛЕНИЕ ===== -->
      <p>Дорогая мама!</p>
      <p>
        В этот особенный день я хочу сказать тебе спасибо
        за твою бесконечную любовь, заботу и терпение.
        Ты — мой самый близкий человек, моя поддержка и опора.
      </p>
      <p>
        Пусть каждый день приносит тебе радость, здоровье
        и улыбки. Ты заслуживаешь всего самого лучшего!
      </p>
      <p class="signature">С любовью, твой(я) [Имя] 💕</p>
    </div>

    <!-- Кнопка-сюрприз -->
    <button class="btn" onclick="showSurprise()">Нажми на меня 🎁</button>

    <div class="surprise" id="surprise">
      Ты — самая лучшая мама на свете! Я тебя очень люблю! ❤️
    </div>

  </div>

  <div class="footer">
    Сделано с любовью специально для тебя ✨
  </div>

</div>

<script>
  /* ===== ЛЕТАЮЩИЕ ЛЕПЕСТКИ ===== */
  const symbols = ['🌸', '💗', '🌷', '💐', '🩷', '✨'];
  const count = 18;

  for (let i = 0; i < count; i++) {
    const el = document.createElement('div');
    el.className = 'petal';
    el.textContent = symbols[Math.floor(Math.random() * symbols.length)];
    el.style.left = Math.random() * 100 + 'vw';
    el.style.animationDuration = (8 + Math.random() * 10) + 's';
    el.style.animationDelay = (Math.random() * 10) + 's';
    el.style.fontSize = (1 + Math.random() * 1.2) + 'rem';
    document.body.appendChild(el);
  }

  /* ===== КНОПКА-СЮРПРИЗ ===== */
  function showSurprise() {
    const box = document.getElementById('surprise');
    box.classList.add('show');
    // Небольшой салют из конфетти-сердечек
    for (let i = 0; i < 30; i++) {
      const c = document.createElement('div');
      c.className = 'petal';
      c.textContent = ['❤️','💖','💕','🌸'][Math.floor(Math.random()*4)];
      c.style.left = Math.random() * 100 + 'vw';
      c.style.top = '50vh';
      c.style.animationDuration = (2 + Math.random() * 2) + 's';
      c.style.animationDelay = (Math.random() * 0.5) + 's';
      document.body.appendChild(c);
      setTimeout(() => c.remove(), 5000);
    }
  }
</script>

</body>
</html>

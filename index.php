<?php require_once 'conexao.php';
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
?>

<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>人類社 — Official Streetwear Home</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Lato:wght@300;400;700;900&family=Dela+Gothic+One&display=swap" rel="stylesheet">

    <style>
        /* Reset e Variáveis Operacionais */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --bg-main: #0a0a0a;
            --bg-section: #141414;
            --bg-card: #1c1c1c;
            --brand-red: #8B0000;
            --brand-red-glow: rgba(139, 0, 0, 0.6);
            --text-pure: #FFFFFF;
            --text-muted: #CFCFCF;
            --text-dark: #111111;
        }

        body {
            background-color: var(--bg-main);
            color: var(--text-pure);
            font-family: 'Lato', sans-serif;
            line-height: 1.8;
            overflow-x: hidden;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* =====================================================================
           NAVBAR & LOGO
        ===================================================================== */
        header {
            background: linear-gradient(180deg, #111111 0%, var(--bg-main) 100%);
            border-bottom: 3px solid var(--brand-red);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.7);
            position: sticky;
            top: 0;
            z-index: 1000;
            padding: 15px 0;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo a {
            font-family: 'Dela Gothic One', cursive;
            font-size: 2.2rem;
            color: var(--text-pure);
            text-decoration: none;
            letter-spacing: 2px;
            text-shadow: 0 0 10px var(--brand-red-glow);
            transition: text-shadow 0.3s ease;
        }

        .logo a:hover {
            text-shadow: 0 0 20px var(--brand-red);
        }

        .nav-menu {
            display: flex;
            list-style: none;
            gap: 30px;
        }

        .nav-menu a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            font-weight: 700;
            transition: color 0.3s ease, border-bottom 0.3s ease;
            padding-bottom: 5px;
            border-bottom: 2px solid transparent;
        }

        .nav-menu a:hover {
            color: var(--text-pure);
            border-bottom: 2px solid var(--brand-red);
        }

        /* =====================================================================
           BANNER PRINCIPAL (CANVA)
        ===================================================================== */
        .hero-banner {
            width: 100%;
            height: 500px; /* Proporção ideal para banners de e-commerce */
            background-color: #111;
            position: relative;
            overflow: hidden;
            border-bottom: 1px solid #222;
        }

        .hero-banner img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            opacity: 0.75;
        }

        .hero-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(to top, var(--bg-main) 5%, rgba(0,0,0,0.4) 100%);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 20px;
        }

        .hero-overlay h2 {
            font-family: 'Dela Gothic One', cursive;
            font-size: 3rem;
            margin-bottom: 15px;
            letter-spacing: 3px;
            color: var(--text-pure);
            border: none;
            padding: 0;
            text-shadow: 0 4px 15px rgba(0,0,0,0.9);
        }

        .hero-overlay p {
            font-size: 1.3rem;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 4px;
            margin-bottom: 0;
            text-shadow: 0 2px 8px rgba(0,0,0,0.9);
        }

        /* =====================================================================
           VITRINE DE PRODUTOS
        ===================================================================== */
        .catalog-section {
            padding: 60px 0;
        }

        .section-title {
            font-family: 'Dela Gothic One', cursive;
            color: var(--text-pure);
            margin-bottom: 40px;
            font-size: 2rem;
            display: inline-block;
            border-bottom: 2px solid var(--brand-red);
            padding-bottom: 5px;
        }

        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
        }

        .product-card {
            background-color: var(--bg-card);
            border-radius: 14px;
            overflow: hidden;
            border: 1px solid #2d2d2d;
            transition: all 0.4s cubic-bezier(0.165, 0.84, 0.44, 1);
            display: flex;
            flex-direction: column;
            text-decoration: none; /* Permite que o card inteiro seja clicável */
        }

        .product-image-container {
            width: 100%;
            height: 380px;
            overflow: hidden;
            background-color: #111111;
            position: relative;
        }

        .product-image-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94);
        }

        .product-info {
            padding: 20px;
            border-top: 1px solid #2d2d2d;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .product-category {
            font-size: 0.75rem;
            text-transform: uppercase;
            color: var(--brand-red);
            letter-spacing: 2px;
            font-weight: 900;
            display: block;
            margin-bottom: 6px;
        }

        .product-title {
            font-family: 'Lato', sans-serif;
            font-weight: 700;
            font-size: 1.2rem;
            color: var(--text-pure);
            margin-bottom: 10px;
            line-height: 1.4;
        }

        .product-price {
            font-family: 'Dela Gothic One', cursive;
            font-size: 1.1rem;
            color: var(--text-pure);
            letter-spacing: 0.5px;
            margin-top: auto;
        }

        /* Efeitos Interativos na Vitrine */
        .product-card:hover {
            transform: translateY(-8px);
            border-color: var(--brand-red);
            box-shadow: 0 12px 30px var(--brand-red-glow);
        }

        .product-card:hover .product-image-container img {
            transform: scale(1.12);
        }

        /* =====================================================================
           RODAPÉ
        ===================================================================== */
        footer {
            text-align: center;
            padding: 40px 20px;
            background: linear-gradient(0deg, #111111 0%, var(--bg-main) 100%);
            border-top: 3px solid var(--brand-red);
            margin-top: 80px;
        }

        footer p {
            color: var(--text-muted);
            font-size: 0.95rem;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        footer .footer-brand {
            font-family: 'Dela Gothic One', cursive;
            color: var(--text-pure);
            font-size: 1.2rem;
            letter-spacing: 2px;
        }

        /* =====================================================================
           RESPONSIVIDADE
        ===================================================================== */
        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                gap: 15px;
            }

            .nav-menu {
                gap: 15px;
                flex-wrap: wrap;
                justify-content: center;
            }

            .hero-banner {
                height: 350px;
            }

            .hero-overlay h2 {
                font-size: 2rem;
            }

            .hero-overlay p {
                font-size: 1rem;
                letter-spacing: 2px;
            }

            .product-image-container {
                height: 320px;
            }
        }
    </style>
</head>
<body>

    <header>
        <div class="container navbar">
            <div class="logo">
                <a href="index.php">人類社</a>
            </div>
            <nav>
                <ul class="nav-menu">
                    <li><a href="#home">Home</a></li>
                    <li><a href="#camisetas">Camisetas</a></li>
                    <li><a href="#moletons">Moletons</a></li>
                    <li><a href="#calcas">Calças</a></li>
                    <li><a href="#sobre">Sobre</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <div class="hero-banner" id="home">
        <img src="photos/banner-principal.jpg" alt="人類社 Drop 01 Banner">
        <div class="hero-overlay">
            <h2>DROP 01 — REBEL SOCIETY</h2>
            <p>Estética Punk & Retrô-Futurismo Urbano</p>
        </div>
    </div>

    <main class="container catalog-section">
        <h2 class="section-title">Lançamentos em Destaque</h2>
        
        <div class="products-grid">
            
            <a href="#" class="product-card">
                <div class="product-image-container">
                    <img src="photos/D_NQ_NP_824154-MLB75292916473_032024-O-camiseta-misfits-caveira-camisa-banda-punk-hard-core.webp" alt="Camiseta Post Punk">
                </div>
                <div class="product-info">
                    <div>
                        <span class="product-category">Oversized Tee</span>
                        <h3 class="product-title">Camiseta Post Punk</h3>
                    </div>
                    <p class="product-price">R$ 149,90</p>
                </div>
            </a>

            <a href="#" class="product-card">
                <div class="product-image-container">
                    <img src="photos/images.jpg" alt="Moletom Punk Humanidade">
                </div>
                <div class="product-info">
                    <div>
                        <span class="product-category">Hoodie</span>
                        <h3 class="product-title">Moletom Punk Humanidade</h3>
                    </div>
                    <p class="product-price">R$ 279,90</p>
                </div>
            </a>

            <a href="#" class="product-card">
                <div class="product-image-container">
                    <img src="photos/punkrock2-u6kiubsvmj.webp" alt="Calça Cargo">
                </div>
                <div class="product-info">
                    <div>
                        <span class="product-category">Pants</span>
                        <h3 class="product-title">Calça Cargo Retro-Futurista</h3>
                    </div>
                    <p class="product-price">R$ 219,90</p>
                </div>
            </a>

        </div>
    </main>

    <footer>
        
        <div class="container">
            <p>&copy; <?php echo date('Y'); ?> 人類社 — Todos os direitos reservados.</p>
            <p class="footer-brand">Sociedade da Humanidade</p>
        </div>
    </footer>

</body>
</html>
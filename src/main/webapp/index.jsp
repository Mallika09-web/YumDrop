<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - Welcome</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Arial, sans-serif; }

        :root {
            --olive: #1d0b0d;
            --forest: #103b15;
            --lemon: #f7ea48;
            --cream: #fcf9f0;
            --sage: #dbe2dc;
        }

        body { background: var(--cream); }

        /* ---------- NAVBAR ---------- */
        .navbar {
            background: var(--olive);
            height: 80px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 40px;
            position: relative;
            z-index: 10;
        }

        .nav-links {
            list-style: none;
            display: flex;
            gap: 30px;
        }

        .nav-links a {
            color: var(--cream);
            text-decoration: none;
            font-size: 14px;
            letter-spacing: 1px;
            text-transform: uppercase;
            padding: 8px 14px;
            border-radius: 2px;
        }

        .nav-links a.active {
            border: 1px solid #fff;
        }

        .nav-links a:hover { color: var(--lemon); }

        .logo {
            color: var(--cream);
            font-size: 28px;
            letter-spacing: 3px;
            font-weight: 600;
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .nav-right a.insta {
            color: var(--cream);
            font-size: 13px;
            letter-spacing: 1px;
            text-decoration: none;
            text-transform: uppercase;
        }

        .order-btn {
            background: var(--lemon);
            color: var(--olive);
            padding: 10px 20px;
            font-size: 13px;
            font-weight: 700;
            text-transform: uppercase;
            text-decoration: none;
            border-radius: 2px;
            letter-spacing: 1px;
        }

        /* ---------- HERO (fixed/parallax background, unchanged image) ---------- */
        .hero {
            height: calc(100vh - 80px);
            background: url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1920&q=80') no-repeat center center;
            background-size: cover;
            background-attachment: fixed;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .hero-card {
            background: rgba(20, 20, 20, 0.6);
            padding: 50px 45px;
            border-radius: 14px;
            width: 420px;
            text-align: center;
            box-shadow: 0 8px 30px rgba(0,0,0,0.4);
        }

        .hero-card h1 {
            color: #fff;
            font-size: 40px;
            margin-bottom: 12px;
        }

        .hero-card p {
            color: #eee;
            font-size: 16px;
            margin-bottom: 30px;
            line-height: 1.4;
        }

        .btn-row {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
        }

        .btn-row a {
            flex: 1;
            padding: 12px 0;
            border-radius: 6px;
            font-weight: bold;
            text-decoration: none;
            font-size: 15px;
        }

        .btn-login { background: #c0392b; color: #fff; }
        .btn-login:hover { background: #a93226; }

        .btn-register { background: #fff; color: #c0392b; }
        .btn-register:hover { background: #f2f2f2; }

        .btn-explore {
            display: block;
            width: 100%;
            padding: 13px 0;
            border-radius: 6px;
            background: #2e8b57;
            color: #fff;
            font-weight: bold;
            font-size: 15px;
            text-decoration: none;
            transition: background 0.2s ease;
        }
        .btn-explore:hover { background: #256d45; }

        /* ---------- SECTION: WHY YUMCART (Swiggy/Zomato style) ---------- */
        .about-section {
            background: var(--cream);
            padding: 80px 60px;
            display: flex;
            align-items: center;
            gap: 60px;
            max-width: 1200px;
            margin: 0 auto;
            position: relative;
            z-index: 5;
        }

        .about-text { flex: 1; }

        .about-text h2 {
            color: var(--forest);
            font-size: 32px;
            letter-spacing: 1px;
            line-height: 1.3;
            margin-bottom: 20px;
            text-transform: uppercase;
        }

        .about-text p {
            color: var(--forest);
            font-size: 16px;
            line-height: 1.6;
            max-width: 480px;
        }

        .about-image { flex: 1; }
        .about-image img {
            width: 100%;
            border-radius: 4px;
            display: block;
        }

        /* ---------- SECTION: EXPLORE CUISINES ---------- */
        .menu-section {
            background: var(--cream);
            padding: 0 60px 80px;
            max-width: 1200px;
            margin: 0 auto;
            position: relative;
            z-index: 5;
        }

        .menu-section h2 {
            color: var(--forest);
            font-size: 28px;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 35px;
            text-align: center;
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
        }

        .menu-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 4px;
            display: block;
            margin-bottom: 15px;
        }

        .menu-card h3 {
            color: var(--forest);
            font-size: 17px;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 8px;
        }

        .menu-card p {
            color: var(--forest);
            font-size: 13px;
            line-height: 1.5;
            margin-bottom: 12px;
        }

        .order-link {
            color: var(--forest);
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 1px;
            text-decoration: none;
            font-weight: 600;
        }
        .order-link:hover { text-decoration: underline; }

        /* ---------- SECTION: OPENING HOURS ---------- */
        .hours-section {
            background: var(--sage);
            padding: 70px 60px;
            position: relative;
            z-index: 5;
        }

        .hours-inner {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 40px;
        }

        .hours-inner h2 {
            color: var(--forest);
            font-size: 28px;
            text-transform: uppercase;
            letter-spacing: 1px;
            width: 100%;
            margin-bottom: 20px;
        }

        .hours-col h4 {
            color: var(--forest);
            font-size: 16px;
            text-transform: uppercase;
            margin-bottom: 12px;
            letter-spacing: 1px;
        }

        .hours-col p {
            color: var(--forest);
            font-size: 14px;
            display: flex;
            justify-content: space-between;
            width: 260px;
            margin-bottom: 6px;
        }

        /* ---------- FOOTER ---------- */
        .footer {
            background: var(--olive);
            color: var(--cream);
            text-align: center;
            padding: 30px;
            font-size: 13px;
            letter-spacing: 1px;
            position: relative;
            z-index: 5;
        }
    </style>
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar">
        <ul class="nav-links">
            <li><a href="index.jsp" class="active">Home</a></li>
            <li><a href="about.jsp">About Us</a></li>
            <li><a href="faq.jsp">FAQ</a></li>
            <li><a href="contact.jsp">Contact</a></li>
        </ul>

        <div class="logo">YumDrop</div>

        <div class="nav-right">
            <a href="#" class="insta">Follow us on Instagram</a>
            <a href="restaurants.jsp" class="order-btn">Order</a>
        </div>
    </nav>

    <!-- HERO -->
    <section class="hero">
        <div class="hero-card">
            <h1>YumDrop</h1>
            <p>Discover restaurants and order delicious food online.</p>

            <div class="btn-row">
                <a href="login.jsp" class="btn-login">Login</a>
                <a href="register.jsp" class="btn-register">Register</a>
            </div>

            <!-- <a href="restaurants.jsp" class="btn-explore">Explore Restaurants</a> -->
        </div>
    </section>

    <!-- WHY YUMCART -->
    <section class="about-section">
        <div class="about-text">
            <h2>Your Favorite Food,<br>Delivered Fast</h2>
            <p>From biryani to pizza, sushi to south indian thalis — YumDrop connects you with thousands of restaurants near you. Browse menus, compare ratings, track your order live, and get it delivered hot to your doorstep in minutes.</p>
        </div>
        <div class="about-image">
            <img src="https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=800&q=80" alt="Food delivery">
        </div>
    </section>

    <!-- EXPLORE CUISINES -->
    <section class="menu-section">
        <h2>Explore Cuisines</h2>
        <div class="menu-grid">
            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=500&q=80" alt="North Indian">
                <h3>North Indian</h3>
                <p>Butter chicken, biryani, kebabs and more comfort classics.</p>
                <a href="restaurants.jsp" class="order-link">Order Now &rarr;</a>
            </div>
            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=500&q=80" alt="Pizza">
                <h3>Pizza</h3>
                <p>Wood-fired, cheesy and loaded — a slice for every craving.</p>
                <a href="restaurants.jsp" class="order-link">Order Now &rarr;</a>
            </div>
            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1579584425555-c3ce17fd4351?auto=format&fit=crop&w=500&q=80" alt="Chinese">
                <h3>Chinese</h3>
                <p>Noodles, dim sum and stir-fried favorites, wok-tossed fresh.</p>
                <a href="restaurants.jsp" class="order-link">Order Now &rarr;</a>
            </div>
            <div class="menu-card">
                <img src="https://images.unsplash.com/photo-1551024506-0bccd828d307?auto=format&fit=crop&w=500&q=80" alt="Desserts">
                <h3>Desserts</h3>
                <p>Cakes, ice creams and sweet treats to end your meal right.</p>
                <a href="restaurants.jsp" class="order-link">Order Now &rarr;</a>
            </div>
        </div>
    </section>

    <!-- OPENING HOURS -->
    <section class="hours-section">
        <div class="hours-inner">
            <h2>We're Available</h2>
            <div class="hours-col">
                <h4>Weekdays</h4>
                <p><span>Monday - Friday</span><span>10:00 - 22:00</span></p>
            </div>
            <div class="hours-col">
                <h4>Weekends</h4>
                <p><span>Saturday - Sunday</span><span>11:00 - 23:00</span></p>
            </div>
            <div class="hours-col">
                <h4>Support</h4>
                <p><span>Available</span><span>24/7</span></p>
            </div>
        </div>
    </section>

    <!-- FOOTER -->
    <footer class="footer">
        &copy; 2026 YumDrop. All rights reserved.
    </footer>

</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Pahana Edu - Billing System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            overflow-x: hidden;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
            animation: fadeInDown 0.8s ease;
        }

        .logo {
            font-size: 2.8rem;
            font-weight: 700;
            color: #ffffff;
            margin-bottom: 10px;
            text-shadow: 0 4px 8px rgba(0,0,0,0.3);
        }

        .subtitle {
            color: rgba(255,255,255,0.9);
            font-size: 1.1rem;
            font-weight: 300;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }

        .card {
            background: rgba(255,255,255,0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            text-decoration: none;
            color: #2d3748;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            border: 1px solid rgba(255,255,255,0.2);
            position: relative;
            overflow: hidden;
        }

        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.4), transparent);
            transition: left 0.5s;
        }

        .card:hover::before {
            left: 100%;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
            background: rgba(255,255,255,1);
        }

        .card-icon {
            font-size: 3rem;
            margin-bottom: 15px;
            display: block;
        }

        .card-title {
            font-size: 1.3rem;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .card-desc {
            font-size: 0.9rem;
            color: #718096;
            line-height: 1.4;
        }

        .help-section {
            background: rgba(255,255,255,0.1);
            border-radius: 15px;
            padding: 20px;
            text-align: center;
            margin-top: 30px;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255,255,255,0.2);
        }

        .help-btn {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 25px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(79, 172, 254, 0.4);
        }

        .help-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(79, 172, 254, 0.6);
        }

        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }

            .logo {
                font-size: 2.2rem;
            }

            .dashboard-grid {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .card {
                padding: 25px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="logo">Pahana Edu</div>
            <div class="subtitle">Advanced Billing Management System</div>
        </div>

        <div class="dashboard-grid">
            <a href="login.jsp" class="card">
                <div class="card-icon">🔐</div>
                <div class="card-title">User Login</div>
                <div class="card-desc">Secure access with username and password authentication</div>
            </a>

            <a href="customer.jsp" class="card">
                <div class="card-icon">👥</div>
                <div class="card-title">Customer Management</div>
                <div class="card-desc">Add, edit and manage customer account details</div>
            </a>

            <a href="product.jsp" class="card">
                <div class="card-icon">📚</div>
                <div class="card-title">Item Management</div>
                <div class="card-desc">Add, update and delete book inventory items</div>
            </a>

            <a href="bill.jsp" class="card">
                <div class="card-icon">🧾</div>
                <div class="card-title">Billing System</div>
                <div class="card-desc">Calculate and generate customer bills</div>
            </a>

            <a href="report.jsp" class="card">
                <div class="card-icon">📈</div>
                <div class="card-title">Reports</div>
                <div class="card-desc">Generate comprehensive business reports</div>
            </a>
        </div>

        <div class="help-section">
            <button class="help-btn" onclick="window.location.href='error.jsp'">
                📖 View Help & Guidelines
            </button>
        </div>
    </div>
</body>
</html>

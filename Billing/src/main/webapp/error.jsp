<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Help & Guidelines - Pahana Education Bill System</title>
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
            padding: 20px;
            line-height: 1.6;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            overflow: hidden;
            animation: fadeIn 0.8s ease;
        }

        .header {
            background: linear-gradient(135deg, #4a5568, #2d3748);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .header h1 {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .header p {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        .content {
            padding: 40px;
        }

        .help-section {
            margin-bottom: 40px;
            padding-bottom: 30px;
            border-bottom: 2px solid #f7fafc;
        }

        .help-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-icon {
            font-size: 1.8rem;
        }

        .step-list {
            list-style: none;
            counter-reset: step-counter;
        }

        .step-item {
            counter-increment: step-counter;
            margin-bottom: 15px;
            padding: 15px 20px;
            background: rgba(102, 126, 234, 0.05);
            border-left: 4px solid #667eea;
            border-radius: 8px;
            position: relative;
        }

        .step-item::before {
            content: counter(step-counter);
            background: #667eea;
            color: white;
            width: 25px;
            height: 25px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 0.9rem;
            margin-right: 12px;
        }

        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .feature-card {
            background: rgba(102, 126, 234, 0.05);
            padding: 20px;
            border-radius: 12px;
            border: 1px solid rgba(102, 126, 234, 0.1);
        }

        .feature-title {
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 8px;
        }

        .feature-desc {
            color: #4a5568;
            font-size: 0.9rem;
        }

        .info-box {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            padding: 20px;
            border-radius: 12px;
            margin: 20px 0;
            text-align: center;
        }

        .contact-info {
            background: #f7fafc;
            padding: 25px;
            border-radius: 12px;
            margin-top: 20px;
        }

        .contact-title {
            font-weight: 600;
            color: #2d3748;
            margin-bottom: 15px;
        }

        .contact-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
        }

        .contact-item {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #4a5568;
        }

        .back-btn {
            display: inline-block;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 25px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
            margin-top: 30px;
        }

        .back-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.6);
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 768px) {
            .container {
                margin: 10px;
            }

            .header {
                padding: 25px 20px;
            }

            .header h1 {
                font-size: 1.8rem;
            }

            .content {
                padding: 25px 20px;
            }

            .section-title {
                font-size: 1.3rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📖 Help & Guidelines</h1>
            <p>Complete guide to using Pahana Education Bill System</p>
        </div>

        <div class="content">
            <!-- Getting Started Section -->
            <div class="help-section">
                <h2 class="section-title">
                    <span class="section-icon">🚀</span>
                    Getting Started
                </h2>
                <ol class="step-list">
                    <li class="step-item">
                        <strong>Login to System:</strong> Use your assigned username and password to access the system securely.
                    </li>
                    <li class="step-item">
                        <strong>Navigate Dashboard:</strong> Use the main dashboard to access different modules like Customer Management, Item Management, and Billing.
                    </li>
                    <li class="step-item">
                        <strong>Start with Customers:</strong> Begin by adding customer accounts before processing any bills.
                    </li>
                </ol>
            </div>

            <!-- Customer Management Section -->
            <div class="help-section">
                <h2 class="section-title">
                    <span class="section-icon">👥</span>
                    Customer Management
                </h2>
                <div class="feature-grid">
                    <div class="feature-card">
                        <div class="feature-title">Add New Customer</div>
                        <div class="feature-desc">Register new customers with account number (e.g., AC001), name, address, and telephone number.</div>
                    </div>
                    <div class="feature-card">
                        <div class="feature-title">Edit Customer Info</div>
                        <div class="feature-desc">Update existing customer details including contact information and address changes.</div>
                    </div>
                    <div class="feature-card">
                        <div class="feature-title">View Accounts</div>
                        <div class="feature-desc">Search and display customer account information using account numbers or names.</div>
                    </div>
                </div>
            </div>

            <!-- Item Management Section -->
            <div class="help-section">
                <h2 class="section-title">
                    <span class="section-icon">📚</span>
                    Item Management
                </h2>
                <ol class="step-list">
                    <li class="step-item">
                        <strong>Add Books/Items:</strong> Add new educational books with item codes (e.g., BK001), titles, authors, and prices.
                    </li>
                    <li class="step-item">
                        <strong>Update Inventory:</strong> Modify existing item details including price changes and stock quantities.
                    </li>
                    <li class="step-item">
                        <strong>Delete Items:</strong> Remove discontinued or out-of-stock items from the system.
                    </li>
                </ol>
            </div>

            <!-- Billing System Section -->
            <div class="help-section">
                <h2 class="section-title">
                    <span class="section-icon">🧾</span>
                    Billing System
                </h2>
                <div class="info-box">
                    <strong>Sample Bill Calculation:</strong><br>
                    Customer: John Doe (AC001) | Items: Mathematics Grade 10 (Rs.850) + English Grammar (Rs.650) = Total: Rs.1,500
                </div>
                <ol class="step-list">
                    <li class="step-item">
                        <strong>Select Customer:</strong> Choose customer account using account number or search by name.
                    </li>
                    <li class="step-item">
                        <strong>Add Items:</strong> Select purchased books and specify quantities for each item.
                    </li>
                    <li class="step-item">
                        <strong>Calculate Total:</strong> System automatically calculates subtotal, taxes, and final amount.
                    </li>
                    <li class="step-item">
                        <strong>Print Bill:</strong> Generate and print professional invoice for customer records.
                    </li>
                </ol>
            </div>

            <!-- Sample Data Section -->
            <div class="help-section">
                <h2 class="section-title">
                    <span class="section-icon">📝</span>
                    Sample Data Format
                </h2>
                <div class="feature-grid">
                    <div class="feature-card">
                        <div class="feature-title">Customer Example</div>
                        <div class="feature-desc">
                            Account: AC001<br>
                            Name: Kasun Perera<br>
                            Address: 123, Galle Road, Colombo<br>
                            Phone: 011-2345678
                        </div>
                    </div>
                    <div class="feature-card">
                        <div class="feature-title">Book Example</div>
                        <div class="feature-desc">
                            Code: BK001<br>
                            Title: Advanced Mathematics<br>
                            Author: Prof. Silva<br>
                            Price: Rs. 1,250.00
                        </div>
                    </div>
                </div>
            </div>

            <!-- Troubleshooting Section -->
            <div class="help-section">
                <h2 class="section-title">
                    <span class="section-icon">⚠️</span>
                    Common Issues & Solutions
                </h2>
                <ol class="step-list">
                    <li class="step-item">
                        <strong>Login Failed:</strong> Check username/password spelling. Contact admin if credentials are forgotten.
                    </li>
                    <li class="step-item">
                        <strong>Duplicate Account Number:</strong> Each customer must have a unique account number (AC001, AC002, etc.).
                    </li>
                    <li class="step-item">
                        <strong>Bill Not Printing:</strong> Ensure printer is connected and has paper. Check browser print settings.
                    </li>
                    <li class="step-item">
                        <strong>Data Not Saving:</strong> Verify all required fields are filled before submitting forms.
                    </li>
                </ol>
            </div>

            <!-- Contact Information -->
            <div class="contact-info">
                <div class="contact-title">📞 Need Additional Help?</div>
                <div class="contact-details">
                    <div class="contact-item">
                        <span>📧</span> Email: support@pahanaedu.lk
                    </div>
                    <div class="contact-item">
                        <span>☎️</span> Phone: 011-2567890
                    </div>
                    <div class="contact-item">
                        <span>🏢</span> Address: 456, Kandy Road, Colombo 07
                    </div>
                    <div class="contact-item">
                        <span>⏰</span> Support Hours: 8:00 AM - 6:00 PM
                    </div>
                </div>
            </div>

            <a href="index.jsp" class="back-btn">← Back to Dashboard</a>
        </div>
    </div>
</body>
</html>
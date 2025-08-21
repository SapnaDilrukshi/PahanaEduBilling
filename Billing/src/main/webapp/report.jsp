<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PahanaEdu Bookshop - Reports</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f5f5;
            color: #333;
        }

        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 0;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }

        .report-nav {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .nav-buttons {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .nav-btn {
            background: #667eea;
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 14px;
            font-weight: 500;
        }

        .nav-btn:hover {
            background: #5a67d8;
            transform: translateY(-2px);
        }

        .nav-btn.active {
            background: #764ba2;
        }

        .report-section {
            background: white;
            border-radius: 10px;
            padding: 30px;
            margin-bottom: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            display: none;
        }

        .report-section.active {
            display: block;
        }

        .section-title {
            color: #667eea;
            border-bottom: 2px solid #667eea;
            padding-bottom: 10px;
            margin-bottom: 20px;
            font-size: 24px;
        }

        .filters {
            background: #f8f9ff;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .filter-row {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            min-width: 150px;
        }

        .filter-group label {
            margin-bottom: 5px;
            font-weight: 500;
            color: #555;
        }

        .filter-group input, .filter-group select {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }

        .generate-btn {
            background: #28a745;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 6px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 500;
            transition: background 0.3s ease;
        }

        .generate-btn:hover {
            background: #218838;
        }

        .report-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .report-table th, .report-table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .report-table th {
            background: #667eea;
            color: white;
            font-weight: 500;
            position: sticky;
            top: 0;
        }

        .report-table tr:hover {
            background: #f8f9ff;
        }

        .summary-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .summary-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 10px;
            text-align: center;
        }

        .summary-card h3 {
            font-size: 18px;
            margin-bottom: 10px;
            opacity: 0.9;
        }

        .summary-card .value {
            font-size: 32px;
            font-weight: bold;
        }

        .print-btn {
            background: #17a2b8;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            float: right;
            margin-bottom: 20px;
        }

        .print-btn:hover {
            background: #138496;
        }

        .no-data {
            text-align: center;
            color: #888;
            padding: 40px;
            font-style: italic;
        }

        @media print {
            .header, .report-nav, .filters, .print-btn, .nav-buttons {
                display: none;
            }

            .report-section {
                display: block !important;
                box-shadow: none;
                margin: 0;
                padding: 20px 0;
            }
        }

        @media (max-width: 768px) {
            .filter-row {
                flex-direction: column;
            }

            .nav-buttons {
                flex-direction: column;
            }

            .summary-cards {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>📚 PahanaEdu Bookshop</h1>
        <p>Comprehensive Business Reports</p>
    </div>

    <div class="container">
        <div class="report-nav">
            <div class="nav-buttons">
                <button class="nav-btn active" onclick="showReport('sales')">Sales Report</button>
                <button class="nav-btn" onclick="showReport('inventory')">Inventory Report</button>
                <button class="nav-btn" onclick="showReport('customer')">Customer Report</button>
                <button class="nav-btn" onclick="showReport('financial')">Financial Report</button>
                <button class="nav-btn" onclick="showReport('popular')">Popular Books</button>
            </div>
        </div>

        <!-- Sales Report Section -->
        <div class="report-section active" id="sales-report">
            <h2 class="section-title">📈 Sales Report</h2>

            <div class="filters">
                <div class="filter-row">
                    <div class="filter-group">
                        <label for="sales-from">From Date:</label>
                        <input type="date" id="sales-from" name="salesFrom">
                    </div>
                    <div class="filter-group">
                        <label for="sales-to">To Date:</label>
                        <input type="date" id="sales-to" name="salesTo">
                    </div>
                    <div class="filter-group">
                        <label for="sales-category">Category:</label>
                        <select id="sales-category">
                            <option value="">All Categories</option>
                            <option value="textbook">Textbooks</option>
                            <option value="novel">Novels</option>
                            <option value="reference">Reference</option>
                            <option value="children">Children's Books</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label>&nbsp;</label>
                        <button class="generate-btn" onclick="generateSalesReport()">Generate Report</button>
                    </div>
                </div>
            </div>

            <button class="print-btn" onclick="printReport()">🖨️ Print Report</button>

            <div class="summary-cards">
                <div class="summary-card">
                    <h3>Total Sales</h3>
                    <div class="value" id="total-sales">Rs. 0.00</div>
                </div>
                <div class="summary-card">
                    <h3>Total Orders</h3>
                    <div class="value" id="total-orders">0</div>
                </div>
                <div class="summary-card">
                    <h3>Average Order</h3>
                    <div class="value" id="avg-order">Rs. 0.00</div>
                </div>
                <div class="summary-card">
                    <h3>Books Sold</h3>
                    <div class="value" id="books-sold">0</div>
                </div>
            </div>

            <table class="report-table" id="sales-table">
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Date</th>
                        <th>Customer</th>
                        <th>Book Title</th>
                        <th>Category</th>
                        <th>Quantity</th>
                        <th>Unit Price</th>
                        <th>Total</th>
                    </tr>
                </thead>
                <tbody id="sales-tbody">
                    <tr><td colspan="8" class="no-data">Click "Generate Report" to view sales data</td></tr>
                </tbody>
            </table>
        </div>

        <!-- Inventory Report Section -->
        <div class="report-section" id="inventory-report">
            <h2 class="section-title">📦 Inventory Report</h2>

            <div class="filters">
                <div class="filter-row">
                    <div class="filter-group">
                        <label for="inv-category">Category:</label>
                        <select id="inv-category">
                            <option value="">All Categories</option>
                            <option value="textbook">Textbooks</option>
                            <option value="novel">Novels</option>
                            <option value="reference">Reference</option>
                            <option value="children">Children's Books</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label for="stock-level">Stock Level:</label>
                        <select id="stock-level">
                            <option value="">All Levels</option>
                            <option value="low">Low Stock (< 10)</option>
                            <option value="medium">Medium Stock (10-50)</option>
                            <option value="high">High Stock (> 50)</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label>&nbsp;</label>
                        <button class="generate-btn" onclick="generateInventoryReport()">Generate Report</button>
                    </div>
                </div>
            </div>

            <button class="print-btn" onclick="printReport()">🖨️ Print Report</button>

            <div class="summary-cards">
                <div class="summary-card">
                    <h3>Total Books</h3>
                    <div class="value" id="total-books">0</div>
                </div>
                <div class="summary-card">
                    <h3>Total Stock</h3>
                    <div class="value" id="total-stock">0</div>
                </div>
                <div class="summary-card">
                    <h3>Low Stock Items</h3>
                    <div class="value" id="low-stock">0</div>
                </div>
                <div class="summary-card">
                    <h3>Inventory Value</h3>
                    <div class="value" id="inventory-value">Rs. 0.00</div>
                </div>
            </div>

            <table class="report-table">
                <thead>
                    <tr>
                        <th>Book ID</th>
                        <th>Title</th>
                        <th>Author</th>
                        <th>Category</th>
                        <th>Current Stock</th>
                        <th>Unit Price</th>
                        <th>Total Value</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody id="inventory-tbody">
                    <tr><td colspan="8" class="no-data">Click "Generate Report" to view inventory data</td></tr>
                </tbody>
            </table>
        </div>

        <!-- Customer Report Section -->
        <div class="report-section" id="customer-report">
            <h2 class="section-title">👥 Customer Report</h2>

            <div class="filters">
                <div class="filter-row">
                    <div class="filter-group">
                        <label for="customer-type">Customer Type:</label>
                        <select id="customer-type">
                            <option value="">All Customers</option>
                            <option value="regular">Regular</option>
                            <option value="premium">Premium</option>
                            <option value="student">Student</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label>&nbsp;</label>
                        <button class="generate-btn" onclick="generateCustomerReport()">Generate Report</button>
                    </div>
                </div>
            </div>

            <button class="print-btn" onclick="printReport()">🖨️ Print Report</button>

            <table class="report-table">
                <thead>
                    <tr>
                        <th>Customer ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Type</th>
                        <th>Total Orders</th>
                        <th>Total Spent</th>
                        <th>Last Order</th>
                    </tr>
                </thead>
                <tbody id="customer-tbody">
                    <tr><td colspan="7" class="no-data">Click "Generate Report" to view customer data</td></tr>
                </tbody>
            </table>
        </div>

        <!-- Financial Report Section -->
        <div class="report-section" id="financial-report">
            <h2 class="section-title">💰 Financial Report</h2>

            <div class="filters">
                <div class="filter-row">
                    <div class="filter-group">
                        <label for="fin-from">From Date:</label>
                        <input type="date" id="fin-from" name="finFrom">
                    </div>
                    <div class="filter-group">
                        <label for="fin-to">To Date:</label>
                        <input type="date" id="fin-to" name="finTo">
                    </div>
                    <div class="filter-group">
                        <label>&nbsp;</label>
                        <button class="generate-btn" onclick="generateFinancialReport()">Generate Report</button>
                    </div>
                </div>
            </div>

            <button class="print-btn" onclick="printReport()">🖨️ Print Report</button>

            <div class="summary-cards">
                <div class="summary-card">
                    <h3>Total Revenue</h3>
                    <div class="value" id="total-revenue">Rs. 0.00</div>
                </div>
                <div class="summary-card">
                    <h3>Total Cost</h3>
                    <div class="value" id="total-cost">Rs. 0.00</div>
                </div>
                <div class="summary-card">
                    <h3>Gross Profit</h3>
                    <div class="value" id="gross-profit">Rs. 0.00</div>
                </div>
                <div class="summary-card">
                    <h3>Profit Margin</h3>
                    <div class="value" id="profit-margin">0%</div>
                </div>
            </div>
        </div>

        <!-- Popular Books Report Section -->
        <div class="report-section" id="popular-report">
            <h2 class="section-title">🌟 Popular Books Report</h2>

            <div class="filters">
                <div class="filter-row">
                    <div class="filter-group">
                        <label for="pop-period">Period:</label>
                        <select id="pop-period">
                            <option value="week">This Week</option>
                            <option value="month">This Month</option>
                            <option value="quarter">This Quarter</option>
                            <option value="year">This Year</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <label>&nbsp;</label>
                        <button class="generate-btn" onclick="generatePopularReport()">Generate Report</button>
                    </div>
                </div>
            </div>

            <button class="print-btn" onclick="printReport()">🖨️ Print Report</button>

            <table class="report-table">
                <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Book Title</th>
                        <th>Author</th>
                        <th>Category</th>
                        <th>Units Sold</th>
                        <th>Revenue</th>
                        <th>Avg Rating</th>
                    </tr>
                </thead>
                <tbody id="popular-tbody">
                    <tr><td colspan="7" class="no-data">Click "Generate Report" to view popular books data</td></tr>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        // Navigation functionality
        function showReport(reportType) {
            // Hide all report sections
            const sections = document.querySelectorAll('.report-section');
            sections.forEach(section => section.classList.remove('active'));

            // Remove active class from all nav buttons
            const navButtons = document.querySelectorAll('.nav-btn');
            navButtons.forEach(btn => btn.classList.remove('active'));

            // Show selected report section
            document.getElementById(reportType + '-report').classList.add('active');

            // Add active class to clicked nav button
            event.target.classList.add('active');
        }

        // Sample data generation functions
        function generateSalesReport() {
            const tbody = document.getElementById('sales-tbody');
            const sampleData = [
                ['ORD001', '2024-01-15', 'John Doe', 'Advanced Mathematics', 'Textbook', '2', 'Rs. 1,500.00', 'Rs. 3,000.00'],
                ['ORD002', '2024-01-16', 'Jane Smith', 'English Literature', 'Novel', '1', 'Rs. 800.00', 'Rs. 800.00'],
                ['ORD003', '2024-01-17', 'Mike Johnson', 'Science Guide', 'Reference', '3', 'Rs. 1,200.00', 'Rs. 3,600.00'],
                ['ORD004', '2024-01-18', 'Sarah Wilson', 'Story Books', 'Children', '5', 'Rs. 300.00', 'Rs. 1,500.00'],
                ['ORD005', '2024-01-19', 'David Brown', 'Physics Handbook', 'Textbook', '1', 'Rs. 2,000.00', 'Rs. 2,000.00']
            ];

            tbody.innerHTML = '';
            sampleData.forEach(row => {
                const tr = document.createElement('tr');
                row.forEach(cell => {
                    const td = document.createElement('td');
                    td.textContent = cell;
                    tr.appendChild(td);
                });
                tbody.appendChild(tr);
            });

            // Update summary cards
            document.getElementById('total-sales').textContent = 'Rs. 10,900.00';
            document.getElementById('total-orders').textContent = '5';
            document.getElementById('avg-order').textContent = 'Rs. 2,180.00';
            document.getElementById('books-sold').textContent = '12';
        }

        function generateInventoryReport() {
            const tbody = document.getElementById('inventory-tbody');
            const sampleData = [
                ['B001', 'Advanced Mathematics', 'Dr. K. Perera', 'Textbook', '25', 'Rs. 1,500.00', 'Rs. 37,500.00', 'In Stock'],
                ['B002', 'English Literature', 'A. Silva', 'Novel', '8', 'Rs. 800.00', 'Rs. 6,400.00', 'Low Stock'],
                ['B003', 'Science Guide', 'Prof. M. Fernando', 'Reference', '45', 'Rs. 1,200.00', 'Rs. 54,000.00', 'In Stock'],
                ['B004', 'Story Books Collection', 'Various Authors', 'Children', '60', 'Rs. 300.00', 'Rs. 18,000.00', 'In Stock'],
                ['B005', 'Physics Handbook', 'Dr. R. Jayawardena', 'Textbook', '15', 'Rs. 2,000.00', 'Rs. 30,000.00', 'In Stock']
            ];

            tbody.innerHTML = '';
            sampleData.forEach(row => {
                const tr = document.createElement('tr');
                row.forEach((cell, index) => {
                    const td = document.createElement('td');
                    td.textContent = cell;
                    if (index === 7 && cell === 'Low Stock') {
                        td.style.color = '#dc3545';
                        td.style.fontWeight = 'bold';
                    }
                    tr.appendChild(td);
                });
                tbody.appendChild(tr);
            });

            // Update summary cards
            document.getElementById('total-books').textContent = '5';
            document.getElementById('total-stock').textContent = '153';
            document.getElementById('low-stock').textContent = '1';
            document.getElementById('inventory-value').textContent = 'Rs. 145,900.00';
        }

        function generateCustomerReport() {
            const tbody = document.getElementById('customer-tbody');
            const sampleData = [
                ['C001', 'John Doe', 'john.doe@email.com', 'Premium', '15', 'Rs. 25,000.00', '2024-01-15'],
                ['C002', 'Jane Smith', 'jane.smith@email.com', 'Regular', '8', 'Rs. 12,500.00', '2024-01-16'],
                ['C003', 'Mike Johnson', 'mike.johnson@email.com', 'Student', '12', 'Rs. 8,900.00', '2024-01-17'],
                ['C004', 'Sarah Wilson', 'sarah.wilson@email.com', 'Regular', '6', 'Rs. 7,200.00', '2024-01-18'],
                ['C005', 'David Brown', 'david.brown@email.com', 'Premium', '20', 'Rs. 35,600.00', '2024-01-19']
            ];

            tbody.innerHTML = '';
            sampleData.forEach(row => {
                const tr = document.createElement('tr');
                row.forEach(cell => {
                    const td = document.createElement('td');
                    td.textContent = cell;
                    tr.appendChild(td);
                });
                tbody.appendChild(tr);
            });
        }

        function generateFinancialReport() {
            // Update summary cards with sample financial data
            document.getElementById('total-revenue').textContent = 'Rs. 89,200.00';
            document.getElementById('total-cost').textContent = 'Rs. 62,440.00';
            document.getElementById('gross-profit').textContent = 'Rs. 26,760.00';
            document.getElementById('profit-margin').textContent = '30%';
        }

        function generatePopularReport() {
            const tbody = document.getElementById('popular-tbody');
            const sampleData = [
                ['1', 'Advanced Mathematics', 'Dr. K. Perera', 'Textbook', '45', 'Rs. 67,500.00', '4.8'],
                ['2', 'Physics Handbook', 'Dr. R. Jayawardena', 'Textbook', '38', 'Rs. 76,000.00', '4.7'],
                ['3', 'English Literature', 'A. Silva', 'Novel', '32', 'Rs. 25,600.00', '4.5'],
                ['4', 'Science Guide', 'Prof. M. Fernando', 'Reference', '28', 'Rs. 33,600.00', '4.6'],
                ['5', 'Story Books Collection', 'Various Authors', 'Children', '25', 'Rs. 7,500.00', '4.9']
            ];

            tbody.innerHTML = '';
            sampleData.forEach(row => {
                const tr = document.createElement('tr');
                row.forEach((cell, index) => {
                    const td = document.createElement('td');
                    td.textContent = cell;
                    if (index === 0) {
                        td.style.fontWeight = 'bold';
                        td.style.color = '#667eea';
                    }
                    tr.appendChild(td);
                });
                tbody.appendChild(tr);
            });
        }

        function printReport() {
            window.print();
        }

        // Set default dates
        window.onload = function() {
            const today = new Date();
            const lastWeek = new Date(today.getTime() - 7 * 24 * 60 * 60 * 1000);

            document.getElementById('sales-from').value = lastWeek.toISOString().split('T')[0];
            document.getElementById('sales-to').value = today.toISOString().split('T')[0];
            document.getElementById('fin-from').value = lastWeek.toISOString().split('T')[0];
            document.getElementById('fin-to').value = today.toISOString().split('T')[0];
        }

        <%
        // Database connection and query logic would go here
        // This is where you would connect to your database and fetch real data

        // Example connection code (uncomment and modify as needed):
        /*
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/pahanaedu_bookshop", "username", "password");

            // Sample query for sales report
            String salesQuery = "SELECT o.order_id, o.order_date, c.customer_name, b.book_title, b.category, oi.quantity, b.price, (oi.quantity * b.price) as total " +
                               "FROM orders o " +
                               "JOIN customers c ON o.customer_id = c.customer_id " +
                               "JOIN order_items oi ON o.order_id = oi.order_id " +
                               "JOIN books b ON oi.book_id = b.book_id " +
                               "WHERE o.order_date BETWEEN ? AND ? " +
                               "ORDER BY o.order_date DESC";

            pstmt = conn.prepareStatement(salesQuery);
            // Set parameters based on form input
            // pstmt.setDate(1, startDate);
            // pstmt.setDate(2, endDate);

            rs = pstmt.executeQuery();

            // Process results and generate JavaScript to populate tables

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        }
        */
        %>
    </script>
</body>
</html>
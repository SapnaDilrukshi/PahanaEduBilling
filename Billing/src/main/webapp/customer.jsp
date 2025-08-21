<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.billing.model.Customer"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Management - Pahana Edu Book Shop</title>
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
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
            color: white;
        }

        .header h1 {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 10px;
            text-shadow: 0 4px 8px rgba(0,0,0,0.3);
        }

        .header p {
            font-size: 1.2rem;
            opacity: 0.9;
        }

        .main-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            margin-bottom: 30px;
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 15px;
        }

        .card-title {
            font-size: 1.8rem;
            font-weight: 600;
            color: #2d3748;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .add-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .add-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.6);
        }

        /* Add Customer Form */
        .add-form {
            display: none;
            background: rgba(102, 126, 234, 0.05);
            border: 2px solid rgba(102, 126, 234, 0.1);
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-label {
            margin-bottom: 8px;
            color: #4a5568;
            font-weight: 500;
            font-size: 0.95rem;
        }

        .form-input {
            padding: 12px 15px;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: white;
            outline: none;
        }

        .form-input:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .form-buttons {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
        }

        .submit-btn {
            background: linear-gradient(135deg, #38a169 0%, #48bb78 100%);
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .submit-btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(56, 161, 105, 0.4);
        }

        .cancel-btn {
            background: #e2e8f0;
            color: #4a5568;
            padding: 12px 25px;
            border: none;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .cancel-btn:hover {
            background: #cbd5e0;
        }

        /* Customer Table */
        .table-container {
            overflow-x: auto;
            border-radius: 15px;
            background: white;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
        }

        .customer-table {
            width: 100%;
            border-collapse: collapse;
        }

        .customer-table th,
        .customer-table td {
            padding: 15px 20px;
            text-align: left;
            border-bottom: 1px solid #e2e8f0;
        }

        .customer-table th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            font-weight: 600;
            position: sticky;
            top: 0;
            z-index: 1;
        }

        .customer-table tr:hover {
            background: rgba(102, 126, 234, 0.05);
        }

        .customer-id {
            font-weight: 600;
            color: #667eea;
        }

        .customer-name {
            font-weight: 500;
            color: #2d3748;
        }

        .customer-phone,
        .customer-email {
            color: #4a5568;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
        }

        .edit-btn {
            background: linear-gradient(135deg, #4299e1 0%, #3182ce 100%);
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .edit-btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(66, 153, 225, 0.4);
        }

        .delete-btn {
            background: linear-gradient(135deg, #e53e3e 0%, #c53030 100%);
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .delete-btn:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(229, 62, 62, 0.4);
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #718096;
        }

        .empty-state-icon {
            font-size: 4rem;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
        }

        .back-link {
            display: inline-block;
            background: rgba(255, 255, 255, 0.2);
            color: white;
            padding: 12px 25px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: 500;
            margin-top: 30px;
            transition: all 0.3s ease;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.3);
        }

        .back-link:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }

        @media (max-width: 768px) {
            .container {
                padding: 10px;
            }

            .header h1 {
                font-size: 2rem;
            }

            .main-card {
                padding: 25px 20px;
            }

            .card-header {
                flex-direction: column;
                align-items: stretch;
                text-align: center;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .customer-table th,
            .customer-table td {
                padding: 12px 10px;
                font-size: 0.9rem;
            }

            .action-buttons {
                flex-direction: column;
                gap: 8px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>👥 Customer Management</h1>
            <p>Pahana Edu Book Shop</p>
        </div>

        <div class="main-card">
            <div class="card-header">
                <h2 class="card-title">
                    <span>📋</span> Manage Customers
                </h2>
                <button class="add-btn" onclick="toggleAddForm()">
                    <span>➕</span> Add Customer
                </button>
            </div>

            <!-- Success/Error Messages -->
            <%
                String successMessage = (String) request.getAttribute("successMessage");
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (successMessage != null) {
            %>
            <div style="background: linear-gradient(135deg, #38a169 0%, #48bb78 100%); color: white; padding: 15px; border-radius: 10px; margin-bottom: 20px; text-align: center; font-weight: 600;">
                ✅ <%= successMessage %>
            </div>
            <%
                }
                if (errorMessage != null) {
            %>
            <div style="background: linear-gradient(135deg, #e53e3e 0%, #c53030 100%); color: white; padding: 15px; border-radius: 10px; margin-bottom: 20px; text-align: center; font-weight: 600;">
                ❌ <%= errorMessage %>
            </div>
            <%
                }
            %>

            <!-- Add Customer Form -->
            <div id="addForm" class="add-form" <%= request.getAttribute("showAddForm") != null ? "style='display: block;'" : "" %>>
                <form action="customers" method="post">
                    <input type="hidden" name="action" value="add">
                    <div class="form-grid">
                        <div class="form-group">
                            <label class="form-label" for="customerId">Customer ID *</label>
                            <input type="text" id="customerId" name="customerId" class="form-input"
                                   placeholder="e.g., C001" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="customerName">Customer Name *</label>
                            <input type="text" id="customerName" name="name" class="form-input"
                                   placeholder="e.g., John Doe" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="phone">Phone Number</label>
                            <input type="tel" id="phone" name="phone" class="form-input"
                                   placeholder="e.g., 011-1234567">
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="email">Email Address *</label>
                            <input type="email" id="email" name="email" class="form-input"
                                   placeholder="e.g., john@email.com" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label" for="address">Address</label>
                            <input type="text" id="address" name="address" class="form-input"
                                   placeholder="e.g., 123 Main St, Colombo">
                        </div>
                    </div>
                    <div class="form-buttons">
                        <button type="button" class="cancel-btn" onclick="toggleAddForm()">
                            Cancel
                        </button>
                        <button type="submit" class="submit-btn">
                            ✅ Add Customer
                        </button>
                    </div>
                </form>
            </div>

            <!-- Customers Table -->
            <div class="table-container">
                <table class="customer-table">
                    <thead>
                        <tr>
                            <th>Customer ID</th>
                            <th>Name</th>
                            <th>Phone</th>
                            <th>Email</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Customer> customers = (List<Customer>) request.getAttribute("customers");
                            if (customers != null && !customers.isEmpty()) {
                                for (Customer c : customers) {
                        %>
                        <tr>
                            <td class="customer-id"><%= c.getId() %></td>
                            <td class="customer-name"><%= c.getName() %></td>
                            <td class="customer-phone"><%= c.getPhone() != null ? c.getPhone() : "Not provided" %></td>
                            <td class="customer-email"><%= c.getEmail() %></td>
                            <td>
                                <div class="action-buttons">
                                    <a href="customers?action=edit&id=<%= c.getId() %>" class="edit-btn">
                                        <span>✏️</span> Edit
                                    </a>
                                    <a href="customers?action=delete&id=<%= c.getId() %>"
                                       class="delete-btn"
                                       onclick="return confirm('Are you sure you want to delete <%= c.getName() %>?')">
                                        <span>🗑️</span> Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="5">
                                <div class="empty-state">
                                    <div class="empty-state-icon">👥</div>
                                    <h3>No Customers Found</h3>
                                    <p>Start by adding your first customer using the "Add Customer" button above.</p>
                                </div>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>

        <a href="index.jsp" class="back-link">← Back to Dashboard</a>
    </div>

    <script>
        function toggleAddForm() {
            const form = document.getElementById('addForm');
            const isVisible = form.style.display === 'block';

            if (isVisible) {
                form.style.display = 'none';
                // Clear form fields
                form.querySelector('form').reset();
            } else {
                form.style.display = 'block';
                // Focus on first input
                form.querySelector('#customerId').focus();
            }
        }

        // Auto-generate customer ID
        document.getElementById('customerId').addEventListener('focus', function() {
            if (this.value === '') {
                // Simple auto-generation logic (you can modify this)
                const timestamp = Date.now().toString().slice(-4);
                this.value = 'AC' + timestamp;
            }
        });

        // Form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const requiredFields = this.querySelectorAll('[required]');
            let isValid = true;

            requiredFields.forEach(field => {
                if (!field.value.trim()) {
                    field.style.borderColor = '#e53e3e';
                    isValid = false;
                } else {
                    field.style.borderColor = '#e2e8f0';
                }
            });

            if (!isValid) {
                e.preventDefault();
                alert('Please fill in all required fields.');
            }
        });
    </script>
</body>
</html>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Billing System - Pahana Education</title>
    <style>
        /* General Reset & Fonts */
        * {margin: 0; padding: 0; box-sizing: border-box;}
        body {font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; padding: 20px;}

        .container {max-width: 1200px; margin: 0 auto;}
        .header {text-align: center; margin-bottom: 30px; color: white;}
        .header h1 {font-size: 2.5rem; font-weight: 700; margin-bottom: 10px; text-shadow: 0 4px 8px rgba(0,0,0,0.3);}
        .header p {font-size: 1.1rem; opacity: 0.9;}

        .billing-grid {display: grid; grid-template-columns: 1fr 1fr; gap: 30px; margin-bottom: 40px;}
        .card {background: rgba(255,255,255,0.95); backdrop-filter: blur(20px); border-radius: 20px; padding: 30px; box-shadow: 0 25px 50px rgba(0,0,0,0.1); border: 1px solid rgba(255,255,255,0.2);}
        .card-title {font-size: 1.5rem; font-weight: 600; color: #2d3748; margin-bottom: 25px; display: flex; align-items: center; gap: 10px;}

        .form-group {margin-bottom: 25px;}
        .form-label {display: block; margin-bottom: 10px; color: #4a5568; font-weight: 500; font-size: 1rem;}
        .form-select {width: 100%; padding: 12px 15px; border: 2px solid #e2e8f0; border-radius: 12px; font-size: 1rem; background: white; transition: all 0.3s ease; outline: none;}
        .form-select:focus {border-color: #667eea; box-shadow: 0 0 0 3px rgba(102,126,234,0.1);}

        .products-grid {display: grid; grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 15px; margin-top: 15px;}
        .product-item {background: rgba(102,126,234,0.05); border: 2px solid #e2e8f0; border-radius: 12px; padding: 15px; transition: all 0.3s ease; cursor: pointer;}
        .product-item:hover {border-color: #667eea; background: rgba(102,126,234,0.1);}
        .product-item.selected {border-color: #667eea; background: rgba(102,126,234,0.15);}
        .product-checkbox {margin-right: 10px; transform: scale(1.2);}
        .product-name {font-weight: 500; color: #2d3748;}
        .product-price {color: #667eea; font-weight: 600; margin-top: 5px;}

        .submit-btn {width: 100%; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 15px; border: none; border-radius: 12px; font-size: 1.1rem; font-weight: 600; cursor: pointer; transition: all 0.3s ease; box-shadow: 0 4px 15px rgba(102,126,234,0.4); margin-top: 20px;}
        .submit-btn:hover {transform: translateY(-2px); box-shadow: 0 8px 25px rgba(102,126,234,0.6);}

        .bills-section {background: rgba(255,255,255,0.95); backdrop-filter: blur(20px); border-radius: 20px; padding: 30px; box-shadow: 0 25px 50px rgba(0,0,0,0.1); border: 1px solid rgba(255,255,255,0.2);}
        .bills-table {width: 100%; border-collapse: collapse; margin-top: 20px;}
        .bills-table th, .bills-table td {padding: 15px 12px; text-align: left; border-bottom: 1px solid #e2e8f0;}
        .bills-table th {background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; font-weight: 600; position: sticky; top: 0;}
        .bills-table tr:hover {background: rgba(102,126,234,0.05);}
        .bill-id {font-weight: 600; color: #667eea;}
        .customer-name {font-weight: 500; color: #2d3748;}
        .product-list {max-width: 200px; font-size: 0.9rem;}
        .product-item-small {color: #4a5568; margin-bottom: 3px;}
        .total-amount {font-weight: 600; color: #38a169; font-size: 1.1rem;}
        .action-buttons {display: flex; gap: 10px;}
        .print-btn {background: linear-gradient(135deg, #38a169 0%, #48bb78 100%); color: white; padding: 8px 15px; border: none; border-radius: 8px; font-size: 0.9rem; font-weight: 500; cursor: pointer; transition: all 0.3s ease;}
        .print-btn:hover {transform: translateY(-1px); box-shadow: 0 4px 12px rgba(56,161,105,0.4);}
        .view-btn {background: linear-gradient(135deg, #4299e1 0%, #3182ce 100%); color: white; padding: 8px 15px; border: none; border-radius: 8px; font-size: 0.9rem; font-weight: 500; cursor: pointer; transition: all 0.3s ease;}
        .view-btn:hover {transform: translateY(-1px); box-shadow: 0 4px 12px rgba(66,153,225,0.4);}
        .back-link {display: inline-block; background: rgba(255,255,255,0.2); color: white; padding: 12px 25px; border-radius: 25px; text-decoration: none; font-weight: 500; margin-top: 30px; transition: all 0.3s ease; backdrop-filter: blur(10px); border: 1px solid rgba(255,255,255,0.3);}
        .back-link:hover {background: rgba(255,255,255,0.3); transform: translateY(-2px);}

        /* Responsive */
        @media (max-width: 768px) {
            .billing-grid {grid-template-columns: 1fr; gap: 20px;}
            .products-grid {grid-template-columns: 1fr;}
            .bills-table {font-size: 0.9rem;}
            .bills-table th, .bills-table td {padding: 10px 8px;}
            .action-buttons {flex-direction: column;}
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h1>🧾 Billing System</h1>
        <p>Create and manage customer bills efficiently</p>
    </div>

    <div class="billing-grid">
        <!-- Create Bill Section -->
        <div class="card">
            <h2 class="card-title"><span>➕</span> Create New Bill</h2>
            <form action="bills" method="post">
                <div class="form-group">
                    <label class="form-label">Select Customer:</label>
                    <select name="customerId" class="form-select" required>
                        <option value="">Choose a customer...</option>
                        <c:forEach var="c" items="${customers}">
                            <option value="${c.id}">${c.name} (Account: ${c.accountNo})</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label class="form-label">Select Books/Items:</label>
                    <div class="products-grid">
                        <c:forEach var="p" items="${products}">
                            <div class="product-item" onclick="toggleProduct(this)">
                                <input type="checkbox" name="productId" value="${p.id}" class="product-checkbox">
                                <div class="product-name">${p.name}</div>
                                <div class="product-price">Rs. ${p.price}</div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
                <input type="submit" value="🧾 Generate Bill" class="submit-btn">
            </form>
        </div>

        <!-- Quick Stats -->
        <div class="card">
            <h2 class="card-title"><span>📊</span> Today's Summary</h2>
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; text-align: center;">
                <div style="background: rgba(102,126,234,0.1); padding: 20px; border-radius: 12px;">
                    <div style="font-size: 2rem; font-weight: 700; color: #667eea; margin-bottom: 5px;">
                        <c:out value="${bills.size()}" default="0"/>
                    </div>
                    <div style="color: #4a5568; font-weight: 500;">Total Bills</div>
                </div>
                <div style="background: rgba(56,161,105,0.1); padding: 20px; border-radius: 12px;">
                    <div style="font-size: 2rem; font-weight: 700; color: #38a169; margin-bottom: 5px;">
                        <c:set var="totalRevenue" value="0"/>
                        <c:forEach var="b" items="${bills}">
                            <c:set var="totalRevenue" value="${totalRevenue + b.total}"/>
                        </c:forEach>
                        Rs. <c:out value="${totalRevenue}" default="0"/>
                    </div>
                    <div style="color: #4a5568; font-weight: 500;">Total Revenue</div>
                </div>
            </div>
        </div>
    </div>

    <!-- All Bills Section -->
    <div class="bills-section">
        <h2 class="card-title"><span>📋</span> All Bills</h2>
        <div style="overflow-x: auto;">
            <table class="bills-table">
                <thead>
                <tr>
                    <th>Bill ID</th>
                    <th>Customer</th>
                    <th>Account No</th>
                    <th>Items</th>
                    <th>Total Amount</th>
                    <th>Date</th>
                    <th>Actions</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="b" items="${bills}">
                    <tr>
                        <td class="bill-id">#<c:out value="${b.id}"/></td>
                        <td class="customer-name"><c:out value="${b.customer.name}"/></td>
                        <td><c:out value="${b.customer.accountNo}"/></td>
                        <td class="product-list">
                            <c:forEach var="p" items="${b.products}" varStatus="status">
                                <div class="product-item-small">
                                    <c:out value="${p.name}"/> (Rs. <c:out value="${p.price}"/>)
                                    <c:if test="${!status.last}"><br/></c:if>
                                </div>
                            </c:forEach>
                        </td>
                        <td class="total-amount">Rs. <c:out value="${b.total}"/></td>
                        <td><c:choose>
                                <c:when test="${not empty b.date}"><c:out value="${b.date}"/></c:when>
                                <c:otherwise>Today</c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <div class="action-buttons">
                                <button class="view-btn" onclick="showBill('<c:out value="${b.id}"/>', '<c:out value="${b.customer.name}"/>', '<c:out value="${b.customer.accountNo}"/>', '<c:out value="${b.customer.address}"/>', '<c:out value="${b.customer.phone}"/>', '<c:out value="${b.total}"/>')">
                                    👁️ View
                                </button>
                                <button class="print-btn" onclick="printBill('<c:out value="${b.id}"/>')">
                                    🖨️ Print
                                </button>
                            </div>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty bills}">
                    <tr>
                        <td colspan="7" style="text-align: center; padding: 40px; color: #718096;">
                            No bills created yet. Create your first bill above!
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <a href="index.jsp" class="back-link">← Back to Dashboard</a>
</div>

<!-- JS for product toggle and modal -->
<script>
    function toggleProduct(element) {
        const checkbox = element.querySelector('input[type="checkbox"]');
        checkbox.checked = !checkbox.checked;
        element.classList.toggle('selected', checkbox.checked);
    }
    function showBill(billId, customerName, accountNo, address, phone, total) {
        alert('Bill Preview: ' + billId + '\nCustomer: ' + customerName + '\nTotal: Rs. ' + total);
        // You can expand to your modal code here
    }
    function printBill(billId) { alert('Print Bill ID: ' + billId); }
</script>
</body>
</html>

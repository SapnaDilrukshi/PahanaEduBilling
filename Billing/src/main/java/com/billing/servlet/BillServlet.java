package com.billing.servlet;

import com.billing.dao.BillDAO;
import com.billing.dao.CustomerDAO;
import com.billing.dao.ProductDAO;
import com.billing.model.Bill;
import com.billing.model.Customer;
import com.billing.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@WebServlet("/bills")
public class BillServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Send customers, products, and bills to JSP
        request.setAttribute("customers", CustomerDAO.getAllCustomers());
        request.setAttribute("products", ProductDAO.getAllProducts());
        request.setAttribute("bills", BillDAO.getAllBills());

        request.getRequestDispatcher("bill.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String customerId = request.getParameter("customerId");
        String[] productIds = request.getParameterValues("productId");

        // Get customer
        Customer customer = CustomerDAO.getCustomerById(customerId);

        // Get selected products
        List<Product> selectedProducts = new ArrayList<>();
        if (productIds != null) {
            for (String pid : productIds) {
                Product product = ProductDAO.getProductById(pid);
                if (product != null) selectedProducts.add(product);
            }
        }

        // Create a new Bill
        Bill bill = new Bill(UUID.randomUUID().toString(), customer, selectedProducts);
        BillDAO.addBill(bill);

        // Redirect back to GET to show updated list
        response.sendRedirect("bills");
    }
}

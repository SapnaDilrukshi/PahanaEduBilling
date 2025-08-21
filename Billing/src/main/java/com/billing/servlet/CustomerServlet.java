package com.billing.servlet;

import com.billing.dao.CustomerDAO;
import com.billing.model.Customer;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/customers")
public class CustomerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            // Default action - show all customers
            showAllCustomers(request, response);
        } else {
            switch (action) {
                case "add":
                    showAddForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteCustomer(request, response);
                    break;
                default:
                    showAllCustomers(request, response);
                    break;
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addCustomer(request, response);
        } else if ("update".equals(action)) {
            updateCustomer(request, response);
        } else {
            showAllCustomers(request, response);
        }
    }

    // Show all customers
    private void showAllCustomers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Customer> customers = CustomerDAO.getAllCustomers();
        request.setAttribute("customers", customers);
        request.getRequestDispatcher("customer.jsp").forward(request, response);
    }

    // Show add form (redirect to customers.jsp with form visible)
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Customer> customers = CustomerDAO.getAllCustomers();
        request.setAttribute("customers", customers);
        request.setAttribute("showAddForm", true); // Flag to show form
        request.getRequestDispatcher("customer.jsp").forward(request, response);
    }

    // Add new customer
    private void addCustomer(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form parameters
            String customerId = request.getParameter("customerId");
            String name = request.getParameter("name");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String address = request.getParameter("address"); // Optional field

            // Validate required fields
            if (customerId == null || customerId.trim().isEmpty() ||
                    name == null || name.trim().isEmpty() ||
                    email == null || email.trim().isEmpty()) {

                request.setAttribute("errorMessage", "Please fill in all required fields.");
                showAllCustomers(request, response);
                return;
            }

            // Create new customer
            Customer newCustomer = new Customer(
                    customerId.trim(),
                    name.trim(),
                    phone != null ? phone.trim() : null,
                    email.trim(),
                    address != null ? address.trim() : null
            );

            // Try to add customer
            boolean success = CustomerDAO.addCustomer(newCustomer);

            if (success) {
                request.setAttribute("successMessage", "Customer added successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to add customer. Customer ID or email may already exist.");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error adding customer: " + e.getMessage());
            e.printStackTrace();
        }

        // Redirect back to customer list
        response.sendRedirect("customers");
    }

    // Show edit form
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String customerId = request.getParameter("id");

        if (customerId != null) {
            Customer customer = CustomerDAO.getCustomerById(customerId);
            if (customer != null) {
                request.setAttribute("editCustomer", customer);
            } else {
                request.setAttribute("errorMessage", "Customer not found.");
            }
        }

        List<Customer> customers = CustomerDAO.getAllCustomers();
        request.setAttribute("customers", customers);
        request.getRequestDispatcher("customer.jsp").forward(request, response);
    }

    // Update customer
    private void updateCustomer(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String customerId = request.getParameter("customerId");
            String name = request.getParameter("name");
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String address = request.getParameter("address");

            // Validate required fields
            if (customerId == null || customerId.trim().isEmpty() ||
                    name == null || name.trim().isEmpty() ||
                    email == null || email.trim().isEmpty()) {

                request.setAttribute("errorMessage", "Please fill in all required fields.");
                showAllCustomers(request, response);
                return;
            }

            // Create updated customer object
            Customer updatedCustomer = new Customer(
                    customerId.trim(),
                    name.trim(),
                    phone != null ? phone.trim() : null,
                    email.trim(),
                    address != null ? address.trim() : null
            );

            // Try to update customer
            boolean success = CustomerDAO.updateCustomer(customerId, updatedCustomer);

            if (success) {
                request.setAttribute("successMessage", "Customer updated successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to update customer. Email may already exist.");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error updating customer: " + e.getMessage());
            e.printStackTrace();
        }

        response.sendRedirect("customers");
    }

    // Delete customer
    private void deleteCustomer(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String customerId = request.getParameter("id");

        if (customerId != null) {
            boolean success = CustomerDAO.deleteCustomer(customerId);

            if (success) {
                request.setAttribute("successMessage", "Customer deleted successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to delete customer.");
            }
        }

        response.sendRedirect("customers");
    }
}
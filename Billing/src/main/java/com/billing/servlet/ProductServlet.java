package com.billing.servlet;

import com.billing.model.Product;
import com.billing.dao.ProductDAO; // ✅ Import ProductDAO

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            showAllProducts(request, response);
        } else {
            switch (action) {
                case "add":
                    showAddForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteProduct(request, response);
                    break;
                case "search":
                    searchProducts(request, response);
                    break;
                case "lowstock":
                    showLowStockProducts(request, response);
                    break;
                default:
                    showAllProducts(request, response);
                    break;
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addProduct(request, response);
        } else if ("update".equals(action)) {
            updateProduct(request, response);
        } else {
            showAllProducts(request, response);
        }
    }

    // Show all products
    private void showAllProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Product> products = ProductDAO.getAllProducts();
        List<String> categories = ProductDAO.getAllCategories();

        request.setAttribute("products", products);
        request.setAttribute("categories", categories);
        request.setAttribute("totalProducts", ProductDAO.getTotalProducts());
        request.setAttribute("totalStockValue", ProductDAO.getTotalStockValue());
        request.setAttribute("lowStockCount", ProductDAO.getLowStockProducts().size());

        request.getRequestDispatcher("products.jsp").forward(request, response);
    }

    // Show add form
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("products", ProductDAO.getAllProducts());
        request.setAttribute("categories", ProductDAO.getAllCategories());
        request.setAttribute("showAddForm", true);
        request.setAttribute("nextProductId", ProductDAO.generateNextProductId());
        request.setAttribute("nextItemCode", ProductDAO.generateNextItemCode());

        request.getRequestDispatcher("products.jsp").forward(request, response);
    }

    // Add new product
    private void addProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            String productId = request.getParameter("productId");
            String itemCode = request.getParameter("itemCode");
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String priceStr = request.getParameter("price");
            String stockStr = request.getParameter("stockQuantity");
            String category = request.getParameter("category");
            String description = request.getParameter("description");

            // Validate
            if (productId == null || productId.isEmpty() ||
                    itemCode == null || itemCode.isEmpty() ||
                    title == null || title.isEmpty() ||
                    author == null || author.isEmpty() ||
                    priceStr == null || priceStr.isEmpty() ||
                    stockStr == null || stockStr.isEmpty()) {

                response.sendRedirect("products?error=Please+fill+in+all+required+fields");
                return;
            }

            BigDecimal price = new BigDecimal(priceStr.trim());
            int stockQuantity = Integer.parseInt(stockStr.trim());

            if (price.compareTo(BigDecimal.ZERO) <= 0 || stockQuantity < 0) {
                response.sendRedirect("products?error=Invalid+price+or+stock");
                return;
            }

            Product newProduct = new Product(
                    productId.trim(),
                    itemCode.trim(),
                    title.trim(),
                    author.trim(),
                    price,
                    stockQuantity,
                    category,
                    description
            );

            boolean success = ProductDAO.addProduct(newProduct);

            if (success) {
                response.sendRedirect("products?success=Product+added+successfully");
            } else {
                response.sendRedirect("products?error=Failed+to+add+product");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("products?error=Unexpected+error");
        }
    }

    // Show edit form
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String productId = request.getParameter("id");

        if (productId != null) {
            Product product = ProductDAO.getProductById(productId);
            request.setAttribute("editProduct", product);
        }

        request.setAttribute("products", ProductDAO.getAllProducts());
        request.setAttribute("categories", ProductDAO.getAllCategories());

        request.getRequestDispatcher("products.jsp").forward(request, response);
    }

    // Update product
    private void updateProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            String productId = request.getParameter("productId");
            String itemCode = request.getParameter("itemCode");
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String priceStr = request.getParameter("price");
            String stockStr = request.getParameter("stockQuantity");
            String category = request.getParameter("category");
            String description = request.getParameter("description");

            BigDecimal price = new BigDecimal(priceStr.trim());
            int stockQuantity = Integer.parseInt(stockStr.trim());

            Product updatedProduct = new Product(
                    productId.trim(),
                    itemCode.trim(),
                    title.trim(),
                    author.trim(),
                    price,
                    stockQuantity,
                    category,
                    description
            );

            boolean success = ProductDAO.updateProduct(productId, updatedProduct);

            if (success) {
                response.sendRedirect("products?success=Product+updated");
            } else {
                response.sendRedirect("products?error=Update+failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("products?error=Unexpected+error");
        }
    }

    // Delete product
    private void deleteProduct(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        String productId = request.getParameter("id");

        if (productId != null) {
            boolean success = ProductDAO.deleteProduct(productId);
            if (success) {
                response.sendRedirect("products?success=Product+deleted");
            } else {
                response.sendRedirect("products?error=Delete+failed");
            }
        } else {
            response.sendRedirect("products?error=Invalid+ID");
        }
    }

    // Search products
    private void searchProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String searchTerm = request.getParameter("searchTerm");
        String searchType = request.getParameter("searchType");

        List<Product> results = null;

        if (searchTerm != null && !searchTerm.trim().isEmpty()) {
            switch (searchType) {
                case "title":
                    results = ProductDAO.searchProductsByTitle(searchTerm);
                    break;
                case "author":
                    results = ProductDAO.searchProductsByAuthor(searchTerm);
                    break;
                case "category":
                    results = ProductDAO.getProductsByCategory(searchTerm);
                    break;
                default:
                    results = ProductDAO.searchProductsByTitle(searchTerm);
                    break;
            }
        } else {
            results = ProductDAO.getAllProducts();
        }

        request.setAttribute("products", results);
        request.setAttribute("categories", ProductDAO.getAllCategories());

        if (results.isEmpty()) {
            request.setAttribute("infoMessage", "No products found.");
        }

        request.getRequestDispatcher("products.jsp").forward(request, response);
    }

    // Low stock
    private void showLowStockProducts(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Product> lowStock = ProductDAO.getLowStockProducts();

        request.setAttribute("products", lowStock);
        request.setAttribute("categories", ProductDAO.getAllCategories());
        request.setAttribute("showLowStock", true);

        if (lowStock.isEmpty()) {
            request.setAttribute("infoMessage", "All products have sufficient stock.");
        }

        request.getRequestDispatcher("products.jsp").forward(request, response);
    }
}

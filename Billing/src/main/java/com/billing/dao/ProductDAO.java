package com.billing.dao;

import com.billing.model.Product;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

public class ProductDAO {
    private static List<Product> products = new ArrayList<>();

    // Add product
    public static boolean addProduct(Product product) {
        return products.add(product);
    }

    // Get all products
    public static List<Product> getAllProducts() {
        return products;
    }

    // Get product by ID
    public static Product getProductById(String id) {
        for (Product product : products) {
            if (product.getId().equals(id)) {
                return product;
            }
        }
        return null;
    }

    // Update product
    public static boolean updateProduct(String id, Product updatedProduct) {
        for (int i = 0; i < products.size(); i++) {
            if (products.get(i).getId().equals(id)) {
                products.set(i, updatedProduct);
                return true;
            }
        }
        return false;
    }

    // Delete product
    public static boolean deleteProduct(String id) {
        return products.removeIf(product -> product.getId().equals(id));
    }

    // ----- EXTRA METHODS -----

    public static List<String> getAllCategories() {
        return products.stream()
                .map(Product::getCategory)
                .distinct()
                .collect(Collectors.toList());
    }

    public static int getTotalProducts() {
        return products.size();
    }

    public static BigDecimal getTotalStockValue() {
        return products.stream()
                .map(p -> p.getPrice().multiply(BigDecimal.valueOf(p.getStockQuantity())))
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public static List<Product> getLowStockProducts() {
        return products.stream()
                .filter(p -> p.getStockQuantity() < 5) // Low stock if < 5
                .collect(Collectors.toList());
    }

    public static String generateNextProductId() {
        return "P" + (products.size() + 1);
    }

    public static String generateNextItemCode() {
        return "ITEM" + (products.size() + 1);
    }

    public static List<Product> searchProductsByTitle(String title) {
        return products.stream()
                .filter(p -> p.getTitle().toLowerCase().contains(title.toLowerCase()))
                .collect(Collectors.toList());
    }

    public static List<Product> searchProductsByAuthor(String author) {
        return products.stream()
                .filter(p -> p.getAuthor().toLowerCase().contains(author.toLowerCase()))
                .collect(Collectors.toList());
    }

    public static List<Product> getProductsByCategory(String category) {
        return products.stream()
                .filter(p -> p.getCategory().equalsIgnoreCase(category))
                .collect(Collectors.toList());
    }
}

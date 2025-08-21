package com.billing.model;

import java.math.BigDecimal;
import java.util.List;

public class Bill {
    private String id;
    private Customer customer;
    private List<Product> products;
    private BigDecimal totalAmount;

    public Bill(String id, Customer customer, List<Product> products) {
        this.id = id;
        this.customer = customer;
        this.products = products;
        this.totalAmount = products.stream()
                .map(Product::getPrice)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
    }

    public String getId() { return id; }
    public Customer getCustomer() { return customer; }
    public List<Product> getProducts() { return products; }
    public BigDecimal getTotalAmount() { return totalAmount; }
}

package com.billing.util;

import com.billing.model.Customer;
import com.billing.model.Product;

import java.math.BigDecimal;
import java.util.Arrays;
import java.util.List;

public class DataUtil {

    // Default sample customers
    public static List<Customer> defaultCustomers() {
        return Arrays.asList(
                new Customer("C1", "Abiramy"),
                new Customer("C2", "Velavan")
        );
    }

    // Default sample products
    public static List<Product> defaultProducts() {
        return Arrays.asList(
                new Product("P1", "ITM001", "Laptop", "Unknown",
                        new BigDecimal("1000"), 10, "Electronics", "Sample laptop"),
                new Product("P2", "ITM002", "Phone", "Unknown",
                        new BigDecimal("600"), 20, "Electronics", "Sample phone"),
                new Product("P3", "ITM003", "Tablet", "Unknown",
                        new BigDecimal("300"), 15, "Electronics", "Sample tablet")
        );
    }
}

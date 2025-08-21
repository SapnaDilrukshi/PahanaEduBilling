package com.billing.dao;

import com.billing.model.Customer;
import java.util.ArrayList;
import java.util.List;

public class CustomerDAO {
    private static List<Customer> customers = new ArrayList<>();

    static {
        // Sample data with phone and email
        customers.add(new Customer("C001", "Abiramy Perera", "011-2345678", "abiramy.perera@email.com", "123 Galle Road, Colombo 03"));
        customers.add(new Customer("C002", "Velavan Silva", "077-8765432", "velavan.silva@email.com", "456 Kandy Road, Colombo 07"));
        customers.add(new Customer("C003", "Kasun Fernando", "011-9876543", "kasun.fernando@email.com", "789 Negombo Road, Wattala"));
        customers.add(new Customer("C004", "Priya Jayawardena", "070-1234567", "priya.jayawardena@email.com", "321 Matara Road, Mount Lavinia"));
    }

    // Get all customers
    public static List<Customer> getAllCustomers() {
        return new ArrayList<>(customers); // Return copy to prevent external modification
    }

    // Get customer by ID
    public static Customer getCustomerById(String id) {
        return customers.stream()
                .filter(c -> c.getId().equals(id))
                .findFirst()
                .orElse(null);
    }

    // Add new customer
    public static boolean addCustomer(Customer customer) {
        // Check if customer with same ID already exists
        if (getCustomerById(customer.getId()) != null) {
            return false; // Customer already exists
        }

        // Check if email already exists
        boolean emailExists = customers.stream()
                .anyMatch(c -> c.getEmail() != null && c.getEmail().equals(customer.getEmail()));

        if (emailExists) {
            return false; // Email already exists
        }

        return customers.add(customer);
    }

    // Update existing customer
    public static boolean updateCustomer(String id, Customer updatedCustomer) {
        Customer existingCustomer = getCustomerById(id);
        if (existingCustomer == null) {
            return false; // Customer not found
        }

        // Check if new email conflicts with other customers
        if (!existingCustomer.getEmail().equals(updatedCustomer.getEmail())) {
            boolean emailExists = customers.stream()
                    .anyMatch(c -> !c.getId().equals(id) &&
                            c.getEmail() != null &&
                            c.getEmail().equals(updatedCustomer.getEmail()));

            if (emailExists) {
                return false; // Email already exists for another customer
            }
        }

        // Update customer details
        existingCustomer.setName(updatedCustomer.getName());
        existingCustomer.setPhone(updatedCustomer.getPhone());
        existingCustomer.setEmail(updatedCustomer.getEmail());
        existingCustomer.setAddress(updatedCustomer.getAddress());

        return true;
    }

    // Delete customer by ID
    public static boolean deleteCustomer(String id) {
        return customers.removeIf(c -> c.getId().equals(id));
    }

    // Search customers by name (case-insensitive)
    public static List<Customer> searchCustomersByName(String name) {
        return customers.stream()
                .filter(c -> c.getName().toLowerCase().contains(name.toLowerCase()))
                .collect(ArrayList::new, ArrayList::add, ArrayList::addAll);
    }

    // Get customer by email
    public static Customer getCustomerByEmail(String email) {
        return customers.stream()
                .filter(c -> c.getEmail() != null && c.getEmail().equals(email))
                .findFirst()
                .orElse(null);
    }

    // Get customer by account number
    public static Customer getCustomerByAccountNo(String accountNo) {
        return customers.stream()
                .filter(c -> c.getAccountNo() != null && c.getAccountNo().equals(accountNo))
                .findFirst()
                .orElse(null);
    }

    // Get total number of customers
    public static int getTotalCustomers() {
        return customers.size();
    }

    // Check if customer ID is available
    public static boolean isCustomerIdAvailable(String id) {
        return getCustomerById(id) == null;
    }

    // Check if email is available
    public static boolean isEmailAvailable(String email) {
        return getCustomerByEmail(email) == null;
    }

    // Generate next available customer ID
    public static String generateNextCustomerId() {
        int maxId = 0;
        for (Customer customer : customers) {
            String id = customer.getId();
            if (id.startsWith("C")) {
                try {
                    int numericPart = Integer.parseInt(id.substring(1));
                    if (numericPart > maxId) {
                        maxId = numericPart;
                    }
                } catch (NumberFormatException e) {
                    // Ignore non-numeric IDs
                }
            }
        }
        return String.format("C%03d", maxId + 1);
    }
}
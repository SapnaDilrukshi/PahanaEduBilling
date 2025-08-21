package com.billing.model;

public class Customer {
    private String id;
    private String name;
    private String phone;
    private String email;
    private String accountNo; // Additional field for account number
    private String address;   // Additional field for address

    // Constructor with all fields
    public Customer(String id, String name, String phone, String email) {
        this.id = id;
        this.name = name;
        this.phone = phone;
        this.email = email;
        this.accountNo = generateAccountNo(id); // Auto-generate account number
    }

    // Constructor with additional fields
    public Customer(String id, String name, String phone, String email, String address) {
        this.id = id;
        this.name = name;
        this.phone = phone;
        this.email = email;
        this.address = address;
        this.accountNo = generateAccountNo(id);
    }

    // Legacy constructor for backward compatibility
    public Customer(String id, String name) {
        this.id = id;
        this.name = name;
        this.phone = null;
        this.email = null;
        this.accountNo = generateAccountNo(id);
    }

    // Auto-generate account number based on customer ID
    private String generateAccountNo(String customerId) {
        return "AC" + customerId.replaceAll("[^0-9]", "").substring(Math.max(0, customerId.replaceAll("[^0-9]", "").length() - 3));
    }

    // Getters
    public String getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getPhone() {
        return phone;
    }

    public String getEmail() {
        return email;
    }

    public String getAccountNo() {
        return accountNo;
    }

    public String getAddress() {
        return address;
    }

    // Setters
    public void setId(String id) {
        this.id = id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setAccountNo(String accountNo) {
        this.accountNo = accountNo;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    @Override
    public String toString() {
        return "Customer{" +
                "id='" + id + '\'' +
                ", name='" + name + '\'' +
                ", phone='" + phone + '\'' +
                ", email='" + email + '\'' +
                ", accountNo='" + accountNo + '\'' +
                ", address='" + address + '\'' +
                '}';
    }
}
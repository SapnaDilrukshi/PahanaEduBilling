package com.billing.dao;

import com.billing.model.Bill;  // ✅ Import Bill class
import java.util.ArrayList;
import java.util.List;

public class BillDAO {

    // In-memory storage for bills
    private static List<Bill> bills = new ArrayList<>();

    // Add a new bill
    public static void addBill(Bill bill) {
        bills.add(bill);
    }

    // Get all bills
    public static List<Bill> getAllBills() {
        return bills;
    }

    // Optional: Get bill by ID
    public static Bill getBillById(String id) {
        for (Bill bill : bills) {
            if (bill.getId().equals(id)) {
                return bill;
            }
        }
        return null;
    }

    // Optional: Delete a bill
    public static boolean deleteBill(String id) {
        return bills.removeIf(bill -> bill.getId().equals(id));
    }
}

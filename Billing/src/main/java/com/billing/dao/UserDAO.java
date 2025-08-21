package com.billing.dao;

import com.billing.model.User;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    private static List<User> users = new ArrayList<>();

    static {
        // Sample users
        users.add(new User("admin", "admin123"));
        users.add(new User("user", "user123"));
    }

    public static User validate(String username, String password) {
        return users.stream()
                .filter(u -> u.getUsername().equals(username) && u.getPassword().equals(password))
                .findFirst()
                .orElse(null);
    }
}

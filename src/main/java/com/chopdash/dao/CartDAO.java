package com.chopdash.dao;

import com.chopdash.model.CartItem;
import com.chopdash.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CartDAO {

    /** Ensures a cart row exists for the user and returns its cart_id. */
    public int getOrCreateCartId(int userId) {
        String find = "SELECT cart_id FROM cart WHERE user_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(find)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("cart_id");
            }
            String insert = "INSERT INTO cart (user_id) VALUES (?)";
            try (PreparedStatement ins = con.prepareStatement(insert, Statement.RETURN_GENERATED_KEYS)) {
                ins.setInt(1, userId);
                ins.executeUpdate();
                try (ResultSet keys = ins.getGeneratedKeys()) {
                    if (keys.next()) return keys.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public List<CartItem> getCartItems(int userId) {
        List<CartItem> list = new ArrayList<>();
        int cartId = getOrCreateCartId(userId);
        String sql = "SELECT ci.*, m.item_name, m.price, m.image_url, m.restaurant_id, r.name AS restaurant_name " +
                "FROM cart_item ci JOIN menu m ON ci.menu_id = m.menu_id " +
                "JOIN restaurant r ON m.restaurant_id = r.restaurant_id " +
                "WHERE ci.cart_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CartItem ci = new CartItem();
                    ci.setCartItemId(rs.getInt("cart_item_id"));
                    ci.setCartId(rs.getInt("cart_id"));
                    ci.setMenuId(rs.getInt("menu_id"));
                    ci.setQuantity(rs.getInt("quantity"));
                    ci.setTotalPrice(rs.getDouble("total_price"));
                    ci.setItemName(rs.getString("item_name"));
                    ci.setPrice(rs.getDouble("price"));
                    ci.setImageUrl(rs.getString("image_url"));
                    ci.setRestaurantId(rs.getInt("restaurant_id"));
                    ci.setRestaurantName(rs.getString("restaurant_name"));
                    list.add(ci);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    /** Adds an item, or increases quantity if it's already in the cart. */
    public boolean addItem(int userId, int menuId, int quantity, double unitPrice) {
        int cartId = getOrCreateCartId(userId);
        String find = "SELECT cart_item_id, quantity FROM cart_item WHERE cart_id=? AND menu_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(find)) {
            ps.setInt(1, cartId);
            ps.setInt(2, menuId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int newQty = rs.getInt("quantity") + quantity;
                    return updateQuantity(rs.getInt("cart_item_id"), newQty, unitPrice);
                }
            }
            String insert = "INSERT INTO cart_item (cart_id, menu_id, quantity, total_price) VALUES (?,?,?,?)";
            try (PreparedStatement ins = con.prepareStatement(insert)) {
                ins.setInt(1, cartId);
                ins.setInt(2, menuId);
                ins.setInt(3, quantity);
                ins.setDouble(4, unitPrice * quantity);
                return ins.executeUpdate() > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateQuantity(int cartItemId, int quantity, double unitPrice) {
        String sql = "UPDATE cart_item SET quantity=?, total_price=? WHERE cart_item_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, quantity);
            ps.setDouble(2, unitPrice * quantity);
            ps.setInt(3, cartItemId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean removeItem(int cartItemId) {
        String sql = "DELETE FROM cart_item WHERE cart_item_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, cartItemId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean clearCart(int userId) {
        int cartId = getOrCreateCartId(userId);
        String sql = "DELETE FROM cart_item WHERE cart_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, cartId);
            return ps.executeUpdate() >= 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}

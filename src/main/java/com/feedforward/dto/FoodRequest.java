package com.feedforward.dto;

import java.sql.Timestamp;

public class FoodRequest {

    private int requestId;
    private int foodId;
    private int receiverId;
    private String status;
    private Timestamp requestedAt;
    private String foodTitle;

    // ---------- Getters & Setters ----------

    public int getRequestId() {
        return requestId;
    }
    public void setRequestId(int requestId) {
        this.requestId = requestId;
    }

    public int getFoodId() {
        return foodId;
    }
    public void setFoodId(int foodId) {
        this.foodId = foodId;
    }

    public int getReceiverId() {
        return receiverId;
    }
    public void setReceiverId(int receiverId) {
        this.receiverId = receiverId;
    }

    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }

    // IMPORTANT FIX ✔
    public Timestamp getRequestedAt() {
        return requestedAt;
    }
    public void setRequestedAt(Timestamp requestedAt) {
        this.requestedAt = requestedAt;
    }

    public String getFoodTitle() {
        return foodTitle;
    }
    public void setFoodTitle(String foodTitle) {
        this.foodTitle = foodTitle;
    }
}

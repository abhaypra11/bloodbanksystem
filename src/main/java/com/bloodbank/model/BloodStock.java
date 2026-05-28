package com.bloodbank.model;

import java.sql.Timestamp;

public class BloodStock {
    private int id;
    private String bloodGroup;
    private int unitsAvailable;
    private Timestamp lastUpdated;

    public BloodStock() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getBloodGroup() { return bloodGroup; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }

    public int getUnitsAvailable() { return unitsAvailable; }
    public void setUnitsAvailable(int unitsAvailable) { this.unitsAvailable = unitsAvailable; }

    public Timestamp getLastUpdated() { return lastUpdated; }
    public void setLastUpdated(Timestamp lastUpdated) { this.lastUpdated = lastUpdated; }
}

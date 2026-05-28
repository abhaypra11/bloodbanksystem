package com.bloodbank.model;
import java.sql.Date;
import java.sql.Timestamp;

public class Donor {
    private int id;
    private String name;
    private String email;
    private String password;
    private String bloodGroup;
    private int age;
    private String phone;
    private String address;
    private String gender;
    private Date lastDonation;
    private Timestamp createdAt;

    public Donor() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getBloodGroup() { return bloodGroup; }
    public void setBloodGroup(String bloodGroup) { this.bloodGroup = bloodGroup; }

    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public Date getLastDonation() { return lastDonation; }
    public void setLastDonation(Date lastDonation) { this.lastDonation = lastDonation; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}

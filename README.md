# CSC584-Individual-Assignment-2

# Profile Management System (Individual Assignment 2 — CSC584)

## Student Information
* **Student Name:** Omar Aliya 
* **Student ID:** 2026637696

## Brief Project Description
A web-based **Profile Management System** built using the **MVC (Model–View–Controller)** architecture with **HTML5**, **CSS3**, **Java Servlet (Jakarta EE 10)**, **JavaBean (`ProfileBean`)**, **JDBC**, **JSP**, and **MySQL (`StudentProfilesDB`)**.

## List of Implemented Features
* **HTML Form (`index.html`)**: Collects `studentID`, `name`, `programme`, `email`, `hobbies`, and `introduction` and submits via HTTP `POST`.
* **JavaBean (`ProfileBean.java`)**: Encapsulates profile attributes with getters, setters, and constructors.
* **Controller (`ProfileServlet.java`)**: Handles `POST` insertion into the database and `GET` retrieval via JDBC (`PreparedStatement`).
* **Views (`profile.jsp` & `viewProfiles.jsp`)**: Displays newly saved profile details and lists all stored profiles.
* **Additional Features**: Search profiles by **Student ID** or **Name**, and delete profile records.

## Screenshots of the System
  **<img width="739" height="694" alt="image" src="https://github.com/user-attachments/assets/3703b801-02c6-4875-993b-7418902effef" />
**
  <img width="777" height="622" alt="image" src="https://github.com/user-attachments/assets/9ff78e40-5d76-45d3-b47a-4fa11909511d" />

<img width="1202" height="528" alt="image" src="https://github.com/user-attachments/assets/afbe40ce-3bfc-4839-9d8a-5500342a8d1d" />

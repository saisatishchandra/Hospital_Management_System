<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Doctors - HMS</title>
            <link rel="stylesheet" href="/css/style.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        </head>

        <body>
            <aside class="sidebar">
                <div class="sidebar-header">
                    <span class="brand-icon">🏥</span> HMS Pro
                </div>
                <ul class="nav-menu">
                    <li class="nav-item">
                        <a href="/" class="nav-link">
                            <i class="fas fa-home nav-icon"></i> Dashboard
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/web/doctors" class="nav-link active">
                            <i class="fas fa-user-md nav-icon"></i> Doctors
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/web/patients" class="nav-link">
                            <i class="fas fa-user-injured nav-icon"></i> Patients
                        </a>
                    </li>
                    <li class="nav-item">
                        <a href="/web/appointments" class="nav-link">
                            <i class="fas fa-calendar-check nav-icon"></i> Appointments
                        </a>
                    </li>
                </ul>
            </aside>

            <main class="main-content">
                <header class="top-header">
                    <div class="header-title">Doctors</div>
                    <div class="user-profile">
                        <span>Admin User</span>
                        <div class="avatar">A</div>
                    </div>
                </header>

                <div class="container">
                    <div class="page-header">
                        <div>
                            <div class="breadcrumb">Management / Doctors</div>
                            <h1 class="page-title">Medical Staff</h1>
                        </div>
                        <a href="/web/doctors/add" class="btn btn-primary">
                            <i class="fas fa-plus"></i> Add New Doctor
                        </a>
                    </div>

                    <div class="card">
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>#ID</th>
                                        <th>Doctor Name</th>
                                        <th>Specialization</th>
                                        <th>Exp. (Yrs)</th>
                                        <th>Contact</th>
                                        <th style="text-align: right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="doctor" items="${doctors}">
                                        <tr>
                                            <td>#${doctor.doctorId}</td>
                                            <td>
                                                <div style="font-weight: 500;">${doctor.name}</div>
                                                <div style="font-size: 0.8rem; color: var(--text-muted);">
                                                    ${doctor.emailAddress}</div>
                                            </td>
                                            <td>
                                                <span
                                                    style="background: #e0e7ff; color: #4338ca; padding: 2px 8px; border-radius: 4px; font-size: 0.8rem;">
                                                    ${doctor.fieldSpeciality}
                                                </span>
                                            </td>
                                            <td>${doctor.yrsExperience}</td>
                                            <td>${doctor.phone}</td>
                                            <td style="text-align: right;">
                                                <a href="/web/doctors/edit/${doctor.doctorId}"
                                                    class="btn btn-secondary btn-sm" title="Edit">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <a href="/web/doctors/delete/${doctor.doctorId}"
                                                    class="btn btn-danger btn-sm"
                                                    onclick="return confirm('Are you sure you want to delete this doctor?')"
                                                    title="Delete">
                                                    <i class="fas fa-trash"></i>
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>
        </body>

        </html>
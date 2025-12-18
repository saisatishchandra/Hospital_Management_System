<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Patients - HMS</title>
            <link rel="stylesheet" href="/css/style.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        </head>

        <body>
            <aside class="sidebar">
                <div class="sidebar-header">
                    <span class="brand-icon">🏥</span> HMS Pro
                </div>
                <ul class="nav-menu">
                    <li class="nav-item"><a href="/" class="nav-link"><i class="fas fa-home nav-icon"></i> Dashboard</a>
                    </li>
                    <li class="nav-item"><a href="/web/doctors" class="nav-link"><i class="fas fa-user-md nav-icon"></i>
                            Doctors</a></li>
                    <li class="nav-item"><a href="/web/patients" class="nav-link active"><i
                                class="fas fa-user-injured nav-icon"></i> Patients</a></li>
                    <li class="nav-item"><a href="/web/appointments" class="nav-link"><i
                                class="fas fa-calendar-check nav-icon"></i> Appointments</a></li>
                </ul>
            </aside>

            <main class="main-content">
                <header class="top-header">
                    <div class="header-title">Patients</div>
                    <div class="user-profile"><span>Admin User</span>
                        <div class="avatar">A</div>
                    </div>
                </header>

                <div class="container">
                    <div class="page-header">
                        <div>
                            <div class="breadcrumb">Management / Patients</div>
                            <h1 class="page-title">Patient Records</h1>
                        </div>
                        <a href="/web/patients/add" class="btn btn-primary">
                            <i class="fas fa-plus"></i> New Patient
                        </a>
                    </div>

                    <div class="card">
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>#ID</th>
                                        <th>Patient Name</th>
                                        <th>Age/Gender</th>
                                        <th>Contact</th>
                                        <th>Registered</th>
                                        <th style="text-align: right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="patient" items="${patients}">
                                        <tr>
                                            <td>#${patient.patientId}</td>
                                            <td>
                                                <div style="font-weight: 500;">${patient.name}</div>
                                                <div style="font-size: 0.8rem; color: var(--text-muted);">
                                                    ${patient.emailAddress}</div>
                                            </td>
                                            <td>${patient.patientAge} Yrs / ${patient.gender}</td>
                                            <td>${patient.phone}</td>
                                            <td>${patient.registrationDateStr}</td>
                                            <td style="text-align: right;">
                                                <a href="/web/patients/edit/${patient.patientId}"
                                                    class="btn btn-secondary btn-sm" title="Edit">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <a href="/web/patients/delete/${patient.patientId}"
                                                    class="btn btn-danger btn-sm"
                                                    onclick="return confirm('Delete patient?')" title="Delete">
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
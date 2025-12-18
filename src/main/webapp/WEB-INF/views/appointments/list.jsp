<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Appointments - HMS</title>
            <link rel="stylesheet" href="/css/style.css">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        </head>

        <body>
            <aside class="sidebar">
                <div class="sidebar-header"><span class="brand-icon">🏥</span> HMS Pro</div>
                <ul class="nav-menu">
                    <li class="nav-item"><a href="/" class="nav-link"><i class="fas fa-home nav-icon"></i> Dashboard</a>
                    </li>
                    <li class="nav-item"><a href="/web/doctors" class="nav-link"><i class="fas fa-user-md nav-icon"></i>
                            Doctors</a></li>
                    <li class="nav-item"><a href="/web/patients" class="nav-link"><i
                                class="fas fa-user-injured nav-icon"></i> Patients</a></li>
                    <li class="nav-item"><a href="/web/appointments" class="nav-link active"><i
                                class="fas fa-calendar-check nav-icon"></i> Appointments</a></li>
                </ul>
            </aside>

            <main class="main-content">
                <header class="top-header">
                    <div class="header-title">Appointments</div>
                    <div class="user-profile"><span>Admin User</span>
                        <div class="avatar">A</div>
                    </div>
                </header>

                <div class="container">
                    <div class="page-header">
                        <div>
                            <div class="breadcrumb">Management / Appointments</div>
                            <h1 class="page-title">Scheduled Visits</h1>
                        </div>
                        <a href="/web/appointments/add" class="btn btn-primary">
                            <i class="fas fa-plus"></i> Book Appointment
                        </a>
                    </div>

                    <div class="card">
                        <div class="table-container">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Ref #</th>
                                        <th>Date</th>
                                        <th>Patient ID</th>
                                        <th>Doctor ID</th>
                                        <th>Diagnosis</th>
                                        <th>Payment</th>
                                        <th style="text-align: right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="visit" items="${visits}">
                                        <tr>
                                            <td>#${visit.visitRef}</td>
                                            <td><i class="far fa-calendar"
                                                    style="color: var(--text-muted); margin-right: 5px;"></i>
                                                ${visit.visitDateStr}</td>
                                            <td><span style="font-weight: 500;">P-${visit.pid}</span></td>
                                            <td><span style="font-weight: 500;">D-${visit.did}</span></td>
                                            <td>${visit.diagnosis}</td>
                                            <td>
                                                <span
                                                    style="background: #fdf4ff; color: #c026d3; padding: 2px 8px; border-radius: 4px; font-size: 0.8rem;">
                                                    ${visit.paymentType}
                                                </span>
                                            </td>
                                            <td style="text-align: right;">
                                                <a href="/web/appointments/edit/${visit.visitRef}"
                                                    class="btn btn-secondary btn-sm" title="Edit">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <a href="/web/appointments/delete/${visit.visitRef}"
                                                    class="btn btn-danger btn-sm"
                                                    onclick="return confirm('Delete appointment?')" title="Delete">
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
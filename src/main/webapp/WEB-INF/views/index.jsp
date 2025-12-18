<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Dashboard - HMS</title>
        <link rel="stylesheet" href="/css/style.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>

    <body>
        <!-- Sidebar -->
        <aside class="sidebar">
            <div class="sidebar-header">
                <span class="brand-icon">🏥</span> HMS Pro
            </div>
            <ul class="nav-menu">
                <li class="nav-item">
                    <a href="/" class="nav-link active">
                        <i class="fas fa-home nav-icon"></i> Dashboard
                    </a>
                </li>
                <li class="nav-item">
                    <a href="/web/doctors" class="nav-link">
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

        <!-- Main Content -->
        <main class="main-content">
            <!-- Top Header -->
            <header class="top-header">
                <div class="header-title">Overview</div>
                <div class="user-profile">
                    <span>Admin User</span>
                    <div class="avatar">A</div>
                </div>
            </header>

            <div class="container">
                <div class="page-header">
                    <div>
                        <div class="breadcrumb">Hospital Management System</div>
                        <h1 class="page-title">Dashboard Overview</h1>
                    </div>
                    <button class="btn btn-primary" onclick="window.location.href='/web/appointments/add'">
                        <i class="fas fa-plus"></i> New Appointment
                    </button>
                </div>

                <!-- Stats Grid -->
                <div class="stat-grid">
                    <div class="stat-card">
                        <div class="stat-icon blue">
                            <i class="fas fa-user-md"></i>
                        </div>
                        <div class="stat-info">
                            <h3>Doctors</h3>
                            <p>Manage Staff</p>
                        </div>
                    </div>

                    <div class="stat-card">
                        <div class="stat-icon green">
                            <i class="fas fa-user-injured"></i>
                        </div>
                        <div class="stat-info">
                            <h3>Patients</h3>
                            <p>Total Records</p>
                        </div>
                    </div>

                    <div class="stat-card">
                        <div class="stat-icon amber">
                            <i class="fas fa-calendar-alt"></i>
                        </div>
                        <div class="stat-info">
                            <h3>Appointments</h3>
                            <p>Scheduled</p>
                        </div>
                    </div>
                </div>

                <div class="card">
                    <h2 style="margin-bottom: 1.5rem; font-size: 1.2rem;">Quick Actions</h2>
                    <div style="display: flex; gap: 1rem; flex-wrap: wrap;">
                        <a href="/web/doctors/add" class="btn btn-secondary">
                            <i class="fas fa-plus"></i> Add Doctor
                        </a>
                        <a href="/web/patients/add" class="btn btn-secondary">
                            <i class="fas fa-plus"></i> Register Patient
                        </a>
                    </div>
                </div>
            </div>
        </main>
    </body>

    </html>
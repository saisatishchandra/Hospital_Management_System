<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>${patient.patientId == null ? 'Add' : 'Edit'} Patient - HMS</title>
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
                    <li class="nav-item"><a href="/web/patients" class="nav-link active"><i
                                class="fas fa-user-injured nav-icon"></i> Patients</a></li>
                    <li class="nav-item"><a href="/web/appointments" class="nav-link"><i
                                class="fas fa-calendar-check nav-icon"></i> Appointments</a></li>
                </ul>
            </aside>

            <main class="main-content">
                <header class="top-header">
                    <div class="header-title">${patient.patientId == null ? 'New' : 'Edit'} Patient</div>
                    <div class="user-profile"><span>Admin User</span>
                        <div class="avatar">A</div>
                    </div>
                </header>

                <div class="container">
                    <div class="page-header">
                        <div>
                            <div class="breadcrumb">Patients / ${patient.patientId == null ? 'New' : 'Edit'}</div>
                            <h1 class="page-title">${patient.patientId == null ? 'Register New Patient' : 'Update
                                Patient'}</h1>
                        </div>
                        <a href="/web/patients" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Back to
                            List</a>
                    </div>

                    <div class="card" style="max-width: 900px;">
                        <form action="/web/patients/save" method="post">
                            <input type="hidden" name="patientId" value="${patient.patientId}" />

                            <h3 style="margin-bottom: 1.5rem; color: var(--secondary);">Personal Details</h3>
                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">Full Name</label>
                                    <input type="text" name="name" class="form-control" value="${patient.name}"
                                        required />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Email Address</label>
                                    <input type="email" name="emailAddress" class="form-control"
                                        value="${patient.emailAddress}" required />
                                </div>
                            </div>

                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">Age</label>
                                    <input type="number" name="patientAge" class="form-control"
                                        value="${patient.patientAge}" min="0" max="120" required />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Gender</label>
                                    <select name="gender" class="form-control" required>
                                        <option value="">Select Gender</option>
                                        <option value="Male" ${patient.gender=='Male' ? 'selected' : '' }>Male</option>
                                        <option value="Female" ${patient.gender=='Female' ? 'selected' : '' }>Female
                                        </option>
                                        <option value="Other" ${patient.gender=='Other' ? 'selected' : '' }>Other
                                        </option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">Contact Number</label>
                                    <input type="tel" name="phone" class="form-control" value="${patient.phone}"
                                        required pattern="^[6-9]\d{9}$" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Registration Date</label>
                                    <input type="text" name="registrationDateStr" class="form-control"
                                        value="${patient.registrationDateStr}" placeholder="dd-MM-yyyy" required
                                        pattern="\d{2}-\d{2}-\d{4}" />
                                </div>
                            </div>

                            <div class="form-actions">
                                <a href="/web/patients" class="btn btn-secondary">Cancel</a>
                                <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Save
                                    Patient</button>
                            </div>
                        </form>
                    </div>
                </div>
            </main>
        </body>

        </html>
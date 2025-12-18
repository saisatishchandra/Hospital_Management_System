<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>${doctor.doctorId == null ? 'Add' : 'Edit'} Doctor - HMS</title>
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
                        <a href="/" class="nav-link"><i class="fas fa-home nav-icon"></i> Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a href="/web/doctors" class="nav-link active"><i class="fas fa-user-md nav-icon"></i>
                            Doctors</a>
                    </li>
                    <li class="nav-item">
                        <a href="/web/patients" class="nav-link"><i class="fas fa-user-injured nav-icon"></i>
                            Patients</a>
                    </li>
                    <li class="nav-item">
                        <a href="/web/appointments" class="nav-link"><i class="fas fa-calendar-check nav-icon"></i>
                            Appointments</a>
                    </li>
                </ul>
            </aside>

            <main class="main-content">
                <header class="top-header">
                    <div class="header-title">${doctor.doctorId == null ? 'Add New' : 'Edit'} Doctor</div>
                    <div class="user-profile"><span>Admin User</span>
                        <div class="avatar">A</div>
                    </div>
                </header>

                <div class="container">
                    <div class="page-header">
                        <div>
                            <div class="breadcrumb">Doctors / ${doctor.doctorId == null ? 'New' : 'Edit'}</div>
                            <h1 class="page-title">${doctor.doctorId == null ? 'Register New Doctor' : 'Update Doctor
                                Profile'}</h1>
                        </div>
                        <a href="/web/doctors" class="btn btn-secondary">
                            <i class="fas fa-arrow-left"></i> Back to List
                        </a>
                    </div>

                    <div class="card" style="max-width: 900px;">
                        <form action="/web/doctors/save" method="post">
                            <input type="hidden" name="doctorId" value="${doctor.doctorId}" />

                            <h3 style="margin-bottom: 1.5rem; color: var(--secondary);">Personal Information</h3>
                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">Full Name</label>
                                    <input type="text" name="name" class="form-control" value="${doctor.name}"
                                        placeholder="Dr. John Doe" required />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Gender</label>
                                    <select name="gender" class="form-control" required>
                                        <option value="">Select Gender</option>
                                        <option value="Male" ${doctor.gender=='Male' ? 'selected' : '' }>Male</option>
                                        <option value="Female" ${doctor.gender=='Female' ? 'selected' : '' }>Female
                                        </option>
                                        <option value="Other" ${doctor.gender=='Other' ? 'selected' : '' }>Other
                                        </option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">Email Address</label>
                                    <input type="email" name="emailAddress" class="form-control"
                                        value="${doctor.emailAddress}" required />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Phone Number</label>
                                    <input type="tel" name="phone" class="form-control" value="${doctor.phone}" required
                                        pattern="^[6-9]\d{9}$" />
                                </div>
                            </div>

                            <h3
                                style="margin: 2rem 0 1.5rem 0; color: var(--secondary); border-top: 1px solid var(--border); padding-top: 2rem;">
                                Professional Details</h3>
                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">Specialization</label>
                                    <input type="text" name="fieldSpeciality" class="form-control"
                                        value="${doctor.fieldSpeciality}" placeholder="e.g. Cardiology" required />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Experience (Years)</label>
                                    <input type="number" name="yrsExperience" class="form-control"
                                        value="${doctor.yrsExperience}" min="0" required />
                                </div>
                            </div>

                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">Qualifications</label>
                                    <input type="text" name="qualifications" class="form-control"
                                        value="${doctor.qualifications}" placeholder="e.g. MBBS, MD" required />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Monthly Salary</label>
                                    <input type="number" name="monthlyPay" class="form-control"
                                        value="${doctor.monthlyPay}" min="1" step="0.01" />
                                </div>
                            </div>

                            <div class="form-actions">
                                <a href="/web/doctors" class="btn btn-secondary">Cancel</a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save"></i> Save Doctor
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </main>
        </body>

        </html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>${visit.visitRef == null ? 'New' : 'Edit'} Appointment - HMS</title>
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
                    <div class="header-title">${visit.visitRef == null ? 'New' : 'Edit'} Appointment</div>
                    <div class="user-profile"><span>Admin User</span>
                        <div class="avatar">A</div>
                    </div>
                </header>

                <div class="container">
                    <div class="page-header">
                        <div>
                            <div class="breadcrumb">Appointments / ${visit.visitRef == null ? 'New' : 'Edit'}</div>
                            <h1 class="page-title">${visit.visitRef == null ? 'Book Appointment' : 'Update Appointment'}
                            </h1>
                        </div>
                        <a href="/web/appointments" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Back to
                            List</a>
                    </div>

                    <div class="card" style="max-width: 900px;">
                        <form action="/web/appointments/save" method="post">
                            <input type="hidden" name="visitRef" value="${visit.visitRef}" />

                            <h3 style="margin-bottom: 1.5rem; color: var(--secondary);">Appointment Details</h3>
                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">Visit Date</label>
                                    <input type="text" name="visitDateStr" class="form-control"
                                        value="${visit.visitDateStr}" placeholder="dd-MM-yyyy" required
                                        pattern="\d{2}-\d{2}-\d{4}" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Patient</label>
                                    <select name="pid" class="form-control" required>
                                        <option value="">Select Patient</option>
                                        <c:forEach var="p" items="${patients}">
                                            <option value="${p.patientId}" ${visit.pid==p.patientId ? 'selected' : '' }>
                                                ${p.name} (ID: ${p.patientId})</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>

                            <div class="form-grid">
                                <div class="form-group">
                                    <label class="form-label">Doctor</label>
                                    <select name="did" class="form-control" required>
                                        <option value="">Select Doctor</option>
                                        <c:forEach var="d" items="${doctors}">
                                            <option value="${d.doctorId}" ${visit.did==d.doctorId ? 'selected' : '' }>
                                                ${d.name} (${d.fieldSpeciality})</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Payment Method</label>
                                    <select name="paymentType" class="form-control" required>
                                        <option value="">Select Payment</option>
                                        <option value="Cash" ${visit.paymentType=='Cash' ? 'selected' : '' }>Cash
                                        </option>
                                        <option value="Card" ${visit.paymentType=='Card' ? 'selected' : '' }>Card
                                        </option>
                                        <option value="Insurance" ${visit.paymentType=='Insurance' ? 'selected' : '' }>
                                            Insurance</option>
                                        <option value="UPI" ${visit.paymentType=='UPI' ? 'selected' : '' }>UPI</option>
                                    </select>
                                </div>
                            </div>

                            <div class="form-group">
                                <label class="form-label">Diagnosis / Reason</label>
                                <textarea name="diagnosis" class="form-control" rows="3"
                                    placeholder="Enter patient diagnosis or symptoms..."
                                    required>${visit.diagnosis}</textarea>
                            </div>

                            <h3
                                style="margin: 2rem 0 1.5rem 0; color: var(--secondary); border-top: 1px solid var(--border); padding-top: 2rem;">
                                Vitals (Optional)</h3>
                            <div class="form-grid" style="grid-template-columns: repeat(3, 1fr);">
                                <div class="form-group">
                                    <label class="form-label">Weight (kg)</label>
                                    <input type="number" name="wtKg" class="form-control" value="${visit.wtKg}" min="1"
                                        step="0.1" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">Temp (°C)</label>
                                    <input type="number" name="tempC" class="form-control" value="${visit.tempC}"
                                        min="35" max="42" step="0.1" />
                                </div>
                                <div class="form-group">
                                    <label class="form-label">BP (mmHg)</label>
                                    <input type="number" name="bpValue" class="form-control" value="${visit.bpValue}"
                                        min="1" step="1" />
                                </div>
                            </div>

                            <div class="form-actions">
                                <a href="/web/appointments" class="btn btn-secondary">Cancel</a>
                                <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Save
                                    Appointment</button>
                            </div>
                        </form>
                    </div>
                </div>
            </main>
        </body>

        </html>
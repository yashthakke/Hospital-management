<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Smart Hospital - Patient Registration</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <style>
        body {
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: "Poppins", sans-serif;
        }

        .main-card {
            width: 500px;
            border-radius: 20px;
            padding: 25px;
            background: #ffffffcc;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            backdrop-filter: blur(10px);
        }

        .modal-header {
            background: linear-gradient(45deg, #6a11cb, #2575fc);
            color: white;
        }

        .form-floating label {
            color: #555 !important;
            font-weight: 500;
        }

        .btn-gradient {
            background: linear-gradient(45deg, #6a11cb, #2575fc);
            border: none;
            color: white;
            font-weight: 600;
            border-radius: 10px;
            padding: 12px;
        }

        .btn-gradient:hover {
            background: linear-gradient(45deg, #2575fc, #6a11cb);
            box-shadow: 0 0 12px rgba(37,117,252,0.6);
        }

        h5.text-primary {
            border-left: 5px solid #6a11cb;
            padding-left: 10px;
            margin-top: 20px;
            margin-bottom: 15px;
        }

        hr {
            border-top: 2px solid #eee;
        }
    </style>
</head>

<body>

<!-- Main Card -->
<div class="main-card animate__animated animate__fadeInDown">
    <h3 class="text-center text-primary fw-bold mb-3">Smart Hospital</h3>
    <p class="text-center text-muted">Register a new patient in the system</p>

    <div class="d-flex justify-content-center mt-3">
        <button class="btn btn-gradient w-100" data-bs-toggle="modal" data-bs-target="#registrationModal">
            Register Patient
        </button>
    </div>
</div>

<!-- Registration Modal -->
<div class="modal fade" id="registrationModal" tabindex="-1">
    <div class="modal-dialog modal-xl modal-dialog-centered">
        <div class="modal-content">

            <!-- Modal Header -->
            <div class="modal-header">
                <h5 class="modal-title">Patient Registration</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <!-- Modal Body -->
            <div class="modal-body">

                <form action="patientregister" method="post">
                    <input type="hidden" name="role" value="PATIENT">

                    <!-- USER ACCOUNT SECTION -->
                    <h5 class="mt-2 mb-3 text-primary fw-bold">User Account Details</h5>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" name="username" class="form-control" placeholder=" " required>
                                <label>Username</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="password" name="password" class="form-control" placeholder=" " required>
                                <label>Password</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="email" name="email" class="form-control" placeholder=" " required>
                                <label>Email</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" name="phone" class="form-control" placeholder=" " required>
                                <label>Phone Number</label>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="form-floating">
                                <input type="text" name="address" class="form-control" placeholder=" " required>
                                <label>Address</label>
                            </div>
                        </div>
                    </div>

                    <hr>

                    <!-- PATIENT INFORMATION -->
                    <h5 class="mb-3 text-primary fw-bold">Patient Information</h5>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" name="fullName" class="form-control" placeholder=" " required>
                                <label>Full Name</label>
                            </div>
                        </div>
                        <div class="col-md-2">
                            <div class="form-floating">
                                <input type="number" name="age" class="form-control" placeholder=" " required>
                                <label>Age</label>
                            </div>
                        </div>
                        <div class="col-md-2">
                            <div class="form-floating">
                                <select name="gender" class="form-control" required>
                                    <option value="" disabled selected hidden></option>
                                    <option>Male</option>
                                    <option>Female</option>
                                    <option>Other</option>
                                </select>
                                <label>Gender</label>
                            </div>
                        </div>
                        <div class="col-md-2">
                            <div class="form-floating">
                                <select name="bloodGroup" class="form-control" required>
                                    <option value="" disabled selected hidden></option>
                                    <option>A+</option><option>A-</option>
                                    <option>B+</option><option>B-</option>
                                    <option>O+</option><option>O-</option>
                                    <option>AB+</option><option>AB-</option>
                                </select>
                                <label>Blood Group</label>
                            </div>
                        </div>
                    </div>

                    <hr>

                    <!-- ADDITIONAL INFORMATION -->
                    <h5 class="mb-3 text-primary fw-bold">Additional Information</h5>
                    <div class="row g-3">
                        <div class="col-md-4">
                            <div class="form-floating">
                                <input type="text" name="occupation" class="form-control" placeholder=" ">
                                <label>Occupation</label>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-floating">
                                <input type="text" name="preferredLanguage" class="form-control" placeholder=" ">
                                <label>Preferred Language</label>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-floating">
                                <input type="text" name="maritalStatus" class="form-control" placeholder=" ">
                                <label>Marital Status</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" name="guardianName" class="form-control" placeholder=" ">
                                <label>Guardian Name</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" name="guardianRelationship" class="form-control" placeholder=" ">
                                <label>Guardian Relationship</label>
                            </div>
                        </div>
                    </div>

                    <hr>

                    <!-- EMERGENCY CONTACT -->
                    <h5 class="mb-3 text-primary fw-bold">Emergency Contact</h5>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" name="emergencyContactName" class="form-control" placeholder=" ">
                                <label>Emergency Contact Name</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <input type="text" name="emergencyContactPhone" class="form-control" placeholder=" ">
                                <label>Emergency Contact Phone</label>
                            </div>
                        </div>
                    </div>

                    <hr>

                    <!-- MEDICAL DETAILS -->
                    <h5 class="mb-3 text-primary fw-bold">Medical Details</h5>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <div class="form-floating">
                                <textarea name="medicalHistory" class="form-control" style="height: 100px" placeholder=" "></textarea>
                                <label>Medical History</label>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-floating">
                                <textarea name="allergies" class="form-control" style="height: 100px" placeholder=" "></textarea>
                                <label>Allergies</label>
                            </div>
                        </div>
                        <div class="col-md-12">
                            <div class="form-floating">
                                <input type="text" name="lifestyle" class="form-control" placeholder=" ">
                                <label>Lifestyle (e.g., Smoker, Alcohol, Exercise habits)</label>
                            </div>
                        </div>
                    </div>

                    <hr>

                    <!-- INSURANCE DETAILS -->
                    <h5 class="mb-3 text-primary fw-bold">Insurance Information</h5>
                    <div class="row g-3">
                        <div class="col-md-4">
                            <div class="form-floating">
                                <input type="text" name="insuranceProvider" class="form-control" placeholder=" ">
                                <label>Insurance Provider</label>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-floating">
                                <input type="text" name="insurancePolicyNumber" class="form-control" placeholder=" ">
                                <label>Policy Number</label>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-floating">
                                <input type="date" name="insuranceValidity" class="form-control" placeholder=" ">
                                <label>Validity</label>
                            </div>
                        </div>
                    </div>

                    <div class="d-flex justify-content-end mt-4">
                        <button type="submit" class="btn btn-gradient">Register Patient</button>
                    </div>

                </form>
                <!-- Toast Container -->
<div aria-live="polite" aria-atomic="true" class="position-relative">
    <div class="toast-container position-fixed top-0 end-0 p-3">

        <div id="myToast" class="toast align-items-center text-white bg-success border-0" role="alert">
            <div class="d-flex">
                <div class="toast-body">
                    <strong>${role}</strong> - ${message}
                </div>
                <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    <% if (request.getAttribute("message") != null) { %>
        var toastEl = document.getElementById('myToast');
        var toast = new bootstrap.Toast(toastEl);
        toast.show();
    <% } %>
</script>
                

            </div>
        </div>
    </div>
</div>

</body>
</html>

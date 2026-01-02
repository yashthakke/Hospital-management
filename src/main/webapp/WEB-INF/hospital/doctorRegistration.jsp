<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Smart Hospital - Doctor Registration</title>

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
    <p class="text-center text-muted">Register a new doctor in the system</p>

    <div class="d-flex justify-content-center mt-3">
        <button class="btn btn-gradient w-100" data-bs-toggle="modal" data-bs-target="#doctorModal">
            Register Doctor
        </button>
    </div>
</div>

<!-- Doctor Registration Modal -->
<div class="modal fade" id="doctorModal" tabindex="-1">
    <div class="modal-dialog modal-xl modal-dialog-centered">
        <div class="modal-content">

            <!-- Header -->
            <div class="modal-header">
                <h5 class="modal-title">Doctor Registration</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>

            <!-- Body -->
            <div class="modal-body">

                <form action="signup" method="post">
                    <input type="hidden" name="role" value="DOCTOR">

                    <!-- USER ACCOUNT -->
                    <h5 class="text-primary fw-bold">User Account Details</h5>
                    <div class="row g-3">
                        <div class="col-md-6"><div class="form-floating">
                            <input type="text" name="username" class="form-control" placeholder=" " required>
                            <label>Username</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <input type="password" name="password" class="form-control" placeholder=" " required>
                            <label>Password</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <input type="email" name="email" class="form-control" placeholder=" " required>
                            <label>Email</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <input type="text" name="phone" class="form-control" placeholder=" " required>
                            <label>Phone</label>
                        </div></div>

                        <div class="col-md-12"><div class="form-floating">
                            <input type="text" name="address" class="form-control" placeholder=" " required>
                            <label>Address</label>
                        </div></div>
                    </div>

                    <hr>

                    <!-- DOCTOR INFO -->
                    <h5 class="text-primary fw-bold">Doctor Information</h5>
                    <div class="row g-3">

                        <div class="col-md-6"><div class="form-floating">
                            <input type="text" name="fullName" class="form-control" placeholder=" " required>
                            <label>Full Name</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <input type="text" name="registrationId" class="form-control" placeholder=" " required>
                            <label>MCI/NMC Registration ID</label>
                        </div></div>

                        <div class="col-md-4"><div class="form-floating">
                            <select name="gender" class="form-control" required>
                                <option hidden></option>
                                <option>Male</option><option>Female</option><option>Other</option>
                            </select>
                            <label>Gender</label>
                        </div></div>

                        <div class="col-md-4"><div class="form-floating">
                            <input type="date" name="dateOfBirth" class="form-control" placeholder=" " required>
                            <label>Date of Birth</label>
                        </div></div>

                        <div class="col-md-4"><div class="form-floating">
                            <select name="shiftTiming" class="form-control" required>
                                <option hidden></option>
                                <option>Morning</option><option>Evening</option><option>Night</option>
                            </select>
                            <label>Shift Timing</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <input type="text" name="specialization" class="form-control" placeholder=" " required>
                            <label>Specialization</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <input type="text" name="qualification" class="form-control" placeholder=" " required>
                            <label>Qualification</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <input type="number" name="experience" class="form-control" placeholder=" " required>
                            <label>Experience (Years)</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <input type="text" name="department" class="form-control" placeholder=" " required>
                            <label>Department</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <select name="availabilityStatus" class="form-control" required>
                                <option hidden></option>
                                <option>Available</option>
                                <option>Not Available</option>
                            </select>
                            <label>Availability</label>
                        </div></div>

                        <div class="col-md-6"><div class="form-floating">
                            <input type="number" name="consultationFee" step="0.01" class="form-control" placeholder=" " required>
                            <label>Consultation Fee</label>
                        </div></div>

                        <div class="col-md-12"><div class="form-floating">
                            <input type="text" name="languagesSpoken" class="form-control" placeholder=" ">
                            <label>Languages Spoken</label>
                        </div></div>

                    </div>

                    <div class="d-flex justify-content-end mt-4">
                        <button type="submit" class="btn btn-gradient">Register Doctor</button>
                    </div>

                </form>

            </div>
        </div>
    </div>
</div>

</body>
</html>

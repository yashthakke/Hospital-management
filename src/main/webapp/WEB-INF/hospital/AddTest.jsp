<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Test | Smart Hospital</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- AmsifySelect CSS for searchable dropdowns -->
    <link href="https://cdn.jsdelivr.net/npm/amsify-select/dist/css/amsify.bootstrap.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #f0f2f5, #e6e9f0);
            font-family: 'Poppins', sans-serif;
        }

        .container {
            margin: 50px auto;
            padding: 40px;
            background: #fff;
            border-radius: 20px;
            max-width: 800px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
        }

        .container:hover {
            box-shadow: 0 15px 40px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            font-weight: 700;
            color: #333;
            margin-bottom: 40px;
        }

        label {
            font-weight: 600;
            color: #555;
        }

        input.form-control,
        textarea.form-control,
        .amsify-select > .amsify-select-input,
        select.form-select {
            border-radius: 12px;
            border: 1px solid #ced4da;
            padding: 12px 15px;
            transition: all 0.3s ease;
            box-shadow: inset 0 2px 4px rgba(0,0,0,0.05);
        }

        input.form-control:focus,
        textarea.form-control:focus,
        .amsify-select > .amsify-select-input:focus,
        select.form-select:focus {
            border-color: #6a11cb;
            box-shadow: 0 0 10px rgba(106, 17, 203, 0.2);
            outline: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            border: none;
            border-radius: 12px;
            font-weight: 600;
            padding: 12px 25px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(106, 17, 203, 0.3);
        }

        /* Searchable select improvements */
        .amsify-select .option,
        .amsify-select .optgroup {
            padding: 8px 12px;
            border-radius: 8px;
            transition: background 0.2s;
        }

        .amsify-select .option:hover {
            background-color: rgba(106, 17, 203, 0.08);
        }

        /* Form spacing */
        .mb-3 {
            margin-bottom: 20px !important;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Add New Test</h2>
    <form action="saveTest" method="POST">
        <div class="mb-3">
            <label for="name" class="form-label">Test Name</label>
            <input type="text" name="name" id="name" class="form-control" required/>
        </div>

        <div class="mb-3">
            <label for="category" class="form-label">Category</label>
            <input type="text" name="category" id="category" class="form-control"/>
        </div>

        <div class="mb-3">
            <label for="type" class="form-label">Type</label>
            <select name="type" id="type" class="form-select searchable-select">
                <option value="">--Select Type--</option>
                <option value="Blood Test">Blood Test</option>
                <option value="Urine Test">Urine Test</option>
                <option value="Imaging">Imaging</option>
                <option value="Stool Test">Stool Test</option>
                <option value="Genetic Test">Genetic Test</option>
                <option value="Biopsy">Biopsy</option>
                <option value="Pathology">Pathology</option>
                <option value="Cardiac Test">Cardiac Test</option>
                <option value="Allergy Test">Allergy Test</option>
                <option value="Hormone Test">Hormone Test</option>
            </select>
        </div>

        <div class="mb-3">
            <label for="sample" class="form-label">Sample</label>
            <select name="sample" id="sample" class="form-select searchable-select">
                <option value="">--Select Sample--</option>
                <option value="Blood">Blood</option>
                <option value="Urine">Urine</option>
                <option value="Stool">Stool</option>
                <option value="Saliva">Saliva</option>
                <option value="Tissue/Biopsy">Tissue/Biopsy</option>
                <option value="Sputum">Sputum</option>
                <option value="CSF (Cerebrospinal Fluid)">CSF (Cerebrospinal Fluid)</option>
                <option value="Pleural Fluid">Pleural Fluid</option>
                <option value="Amniotic Fluid">Amniotic Fluid</option>
                <option value="Swab (Throat/Nasal)">Swab (Throat/Nasal)</option>
            </select>
        </div>

        <div class="mb-3">
            <label for="cost" class="form-label">Cost</label>
            <input type="number" step="0.01" name="cost" id="cost" class="form-control"/>
        </div>

        <div class="mb-3">
            <label for="description" class="form-label">Description</label>
            <textarea name="description" id="description" rows="3" class="form-control"></textarea>
        </div>

        <div class="mb-3">
            <label for="notes" class="form-label">Notes</label>
            <textarea name="notes" id="notes" rows="2" class="form-control"></textarea>
        </div>

        <div class="mb-3">
            <label for="testCode" class="form-label">Test Code</label>
            <input type="text" name="testCode" id="testCode" class="form-control"/>
        </div>

        <div class="mb-3">
            <label for="reportTime" class="form-label">Report Time</label>
            <input type="text" name="reportTime" id="reportTime" class="form-control"/>
        </div>

        <div class="mb-3">
            <label for="status" class="form-label">Status</label>
            <select name="status" id="status" class="form-select searchable-select">
                <option value="">--Select Status--</option>
                <option value="Active">Active</option>
                <option value="Inactive">Inactive</option>
            </select>
        </div>

        <div class="d-grid mt-4">
            <button type="submit" class="btn btn-primary btn-lg">Add Test</button>
        </div>
    </form>
</div>

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<!-- AmsifySelect JS -->
<script src="https://cdn.jsdelivr.net/npm/amsify-select/dist/js/amsify.select.min.js"></script>
<script>
    $(document).ready(function() {
        $('.searchable-select').amsifySelect({
            searchable: true,
            placeholderText: "--Select--"
        });
    });
</script>
</body>
</html>

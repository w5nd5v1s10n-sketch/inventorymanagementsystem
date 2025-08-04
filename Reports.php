<?php
session_start();
require_once "config.php";

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['selected_ids'])) {
    $selectedIds = array_map('intval', $_POST['selected_ids']);
    if (!empty($selectedIds)) {
        $placeholders = implode(',', array_fill(0, count($selectedIds), '?'));
        $query = "DELETE FROM report WHERE id IN ($placeholders)";
        $stmt = mysqli_prepare($conn, $query);
        mysqli_stmt_bind_param($stmt, str_repeat('i', count($selectedIds)), ...$selectedIds);
        mysqli_stmt_execute($stmt);
    }
    header("Location: Reports.php");
    exit;
}

isset($_SESSION['login']) && $_SESSION['login'] === true ? '' : header("Location:Login.php");
$c_category = count_by_id('category');
$c_inventory = count_by_id('inventory');
$c_users = count_by_id('users');

$companyId = 1; 
$query = "SELECT * FROM companyprofile WHERE id = ?";
$stmt = mysqli_prepare($conn, $query);
mysqli_stmt_bind_param($stmt, "i", $companyId);
mysqli_stmt_execute($stmt);
$result = mysqli_stmt_get_result($stmt);
$companyProfile = mysqli_fetch_assoc($result);
$companyProfileImagePath = $companyProfile['profilepicture'];
$companyName = $companyProfile['name'];
?>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="stylesheet" href="testin3.css">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.15.0/font/bootstrap-icons.css" rel="stylesheet">
  <style>
    .dashboard {
      background-color: #f1f1f1;
      padding: 20px;
    }
    .page-header h2 {
      font-size: 24px;
      font-weight: bold;
    }
    .btn {
      border-radius: 6px;
    }
  </style>
</head>
<body>
<nav>
<div class="logo">
<div class="logo-image">
    <!-- Display the company profile image fetched from the database -->
    <?php
    if (!empty($companyProfileImagePath)) {
        echo '<img src="' . $companyProfileImagePath . '" alt="Company Logo" class="logoimage">';
    } else {
        echo '<img src="path/to/placeholder/image.jpg" alt="No Image" style="">';
    }
    ?>
</div>

    <div class="logo-name">
    <?php echo $companyName; ?>
    </div>
</div>

        <div class="menu-items">
            <ul class="navLinks">
            <li class="navList">
    <a href="Dashboard.php">
    <ion-icon name="stats-chart"></ion-icon>
        <span class="links">Dashboard</span>
    </a>
</li>
<li class="navList">
    <a href="Inventory.php">
        <ion-icon name="file-tray-full"></ion-icon> <!-- Change to the desired icon name, e.g., "apps-outline" for inventory -->
        <span class="links">Inventory</span>
    </a>
</li>
<li class="navList">
    <a href="Product.php">
        <ion-icon name="add-circle"></ion-icon> <!-- Change to the desired icon name, e.g., "bag-outline" for product -->
        <span class="links">Add Product</span>
    </a>
</li>

    <li class="navList">
        <a href="Category.php">
            <ion-icon name="grid"></ion-icon> <!-- Change to the desired icon name, e.g., "person-outline" for account -->
            <span class="links">Category</span>
        </a>
    </li>  

    <li class="navList">
        <a href="Order.php">
        <ion-icon name="swap-horizontal"></ion-icon> <!-- Change to the desired icon name, e.g., "person-outline" for account -->
            <span class="links">Product Transfer</span>
        </a>
    </li> 

    <li class="navList active">
        <a href="Reports.php">
            <ion-icon name="reader"></ion-icon> <!-- Change to the desired icon name, e.g., "person-outline" for account -->
            <span class="links">Inventory Journal</span>
        </a>
    </li> 

    <li class="navList">
        <a href="audittrails.php">
        <ion-icon name="receipt"></ion-icon> <!-- Change to the desired icon name, e.g., "person-outline" for account -->
            <span class="links">Audit trails</span>
        </a>
    </li> 

    <li class="navList">
        <a href="Settings.php">
            <ion-icon name="cog"></ion-icon> <!-- Change to the desired icon name, e.g., "person-outline" for account -->
            <span class="links">Settings</span>
        </a>
    </li>          
            </ul>
            <ul class="bottom-link">
                <li>
                <a href="logout.php">
                    <ion-icon name="log-out"></ion-icon>
                    <span class="links">Logout</span>
                </a>

                </li>
        </div>
    </nav>

  <section class="dashboard">
    <div class="content-wrapper">
      <div class="container">
        <div class="page-header">
          <h2><ion-icon name="reader"></ion-icon> Inventory Journal</h2>
          <form method="POST" action="Reports.php" id="deleteForm">
            <div class="row">
              <div class="col-md-5">
                <label>Date:</label>
                <input type="date" class="form-control" name="date1" value="<?php echo isset($_POST['date1']) ? $_POST['date1'] : '' ?>" />
              </div>
              <div class="col-md-5">
                <label>To</label>
                <input type="date" class="form-control" name="date2" value="<?php echo isset($_POST['date2']) ? $_POST['date2'] : '' ?>" />
              </div>
              <div class="col-md-1">
                <button class="btn btn-primary" name="search" style="margin-top:24px; background: linear-gradient(to right, #064e18, #10b92c);">
                  <ion-icon name="search"></ion-icon>
                </button>
              </div>
              <div class="col-md-1">
                <a href="Reports.php" class="btn btn-success" style="margin-top:24px; margin-left:-40px; background: linear-gradient(to right, #064e18, #10b92c);">
                  <ion-icon name="refresh"></ion-icon>
                </a>
              </div>
            </div>

            <br />
            <div class="table-responsive">
              <table class="table table-striped">
                <thead class="table-light sticky-top">
                  <tr>
                    <th><input type="checkbox" id="select-all"></th>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Quantity</th>
                    <th>Action</th>
                    <th>Status</th>
                    <th>Variant</th>
                    <th>Date</th>
                  </tr>
                </thead>
                <tbody>
                  <?php
                  require 'config.php';
                  if (isset($_POST['search'])) {
                      $date1 = date("Y-m-d", strtotime($_POST['date1']));
                      $date2 = date("Y-m-d", strtotime($_POST['date2']));
                      $reportQuery = mysqli_query($conn, "SELECT * FROM report WHERE STR_TO_DATE(`date`, '%Y-%m-%d') BETWEEN '$date1' AND '$date2' ORDER BY `mainid` ASC");
                  } else {
                      $reportQuery = mysqli_query($conn, "SELECT * FROM report ORDER BY mainid DESC");
                  }
                  if (mysqli_num_rows($reportQuery) > 0) {
                      while ($reportFetch = mysqli_fetch_array($reportQuery)) {
                          echo '<tr>';
                          echo '<td><input type="checkbox" class="row-checkbox" name="selected_ids[]" value="' . $reportFetch['id'] . '"></td>';
                          echo '<td>' . $reportFetch['id'] . '</td>';
                          echo '<td>' . $reportFetch['name'] . '</td>';
                          echo '<td>' . $reportFetch['quantity'] . '</td>';
                          echo '<td>' . $reportFetch['Action'] . '</td>';
                          echo '<td>' . $reportFetch['status'] . '</td>';
                          echo '<td>' . $reportFetch['variant'] . '</td>';
                          echo '<td>' . $reportFetch['date'] . '</td>';
                          echo '</tr>';
                      }
                  } else {
                      echo '<tr><td colspan="8"><center>No Records Found</center></td></tr>';
                  }
                  ?>
                </tbody>
              </table>
              <button type="submit" name="delete_selected" class="btn btn-danger" onclick="return confirm('Are you sure you want to delete selected items?')">
                <ion-icon name="trash-outline" style="vertical-align: middle;"></ion-icon> Delete Selected
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </section>

  <script type="module" src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.esm.js"></script>
  <script nomodule src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.js"></script>
  <script>
    document.getElementById('select-all').addEventListener('click', function() {
      const checkboxes = document.querySelectorAll('.row-checkbox');
      checkboxes.forEach(checkbox => checkbox.checked = this.checked);
    });
  </script>
</body>
</html>

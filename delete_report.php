<?php
require 'config.php';

if (isset($_POST['delete_ids'])) {
    $idsToDelete = $_POST['delete_ids'];
    
    foreach ($idsToDelete as $id) {
        $safeId = mysqli_real_escape_string($conn, $id);
        mysqli_query($conn, "DELETE FROM report WHERE id = '$safeId'") or die(mysqli_error($conn));
    }

    header("Location: Reports.php");
    exit();
} else {
    header("Location: Reports.php");
    exit();
}
?>

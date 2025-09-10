<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);
$servername = "localhost";
$username = "phpquery";
$password = "2p3@q1NS";
$database = "shelter";
$conn = new mysqli($servername, $username, $password, $database);
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
$status = $_POST['status'];
$dog = $_POST['dog'];
echo "runs";
$query = "UPDATE user_dog_requests SET requestStatus = '$status'  WHERE requestID = 'dog';"
if ($stmt = $conn->prepare($query)) {
    // Bind parameters to the prepared statement
    $stmt->bind_param("si", $status, $dog);

    // Execute the update statement
    if ($stmt->execute()) {
        echo "Update successful";
    } else {
        echo "Failed to update";
    }

    // Close the statement
    $stmt->close();
} else {
    echo "Prepared statement error";
}
} else {
    echo "Missing POST variables";
}
// $result = $conn->query($query);

// Close connection
$conn->close();
?>
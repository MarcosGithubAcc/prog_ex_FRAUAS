<?php
//$servername = "localhost";
//$username = "your_username";
//$password = "your_password";
//$database = "your_database";
$servername = "localhost";
$username = "phpquery";
$password = "2p3@q1NS";
$database = "shelter";

// Create connection
$conn = new mysqli($servername, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $requestID = $_POST['comment'];
    $newComment = $_POST['newComment'];

    // Prepare and execute the update query
    $query = "UPDATE user_dog_requests SET requestComment = ? WHERE requestID = ?";
    $stmt = $conn->prepare($query);

    if ($stmt) {
        $stmt->bind_param("si", $newComment, $requestID);
        if ($stmt->execute()) {
            echo "Record updated successfully";
        } else {
            echo "Error updating record: " . $stmt->error;
        }
        $stmt->close();
    } else {
        echo "Error in prepared statement: " . $conn->error;
    }
}
// Redirect to the specified URL
header("Location: https://wuffifreun.de/requests");
// Ensure that subsequent code is not executed after the redirect

$conn->close();
exit;
?>
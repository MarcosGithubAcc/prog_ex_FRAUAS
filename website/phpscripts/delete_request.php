<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);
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
    $requestID = $_POST['delreq'];

    // Prepare and execute the update query
    $query = "UPDATE user_dog_requests SET isactive = 0  WHERE requestID = ?";
    $stmt = $conn->prepare($query);

    if ($stmt) {
        $stmt->bind_param("i", $requestID);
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
echo "Success : You will be redirected soon";
// Redirect to the specified URL
sleep(5);
//echo "5";
//sleep(1);
//echo "4";
header("Location: https://wuffifreun.de/requests");
// Ensure that subsequent code is not executed after the redirect

$conn->close();
exit;
?>
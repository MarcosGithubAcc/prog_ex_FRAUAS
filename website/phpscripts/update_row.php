<?php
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
// Assuming you have a database connection established

$data = json_decode(file_get_contents('php://input'), true);

$id = $data['id'];
$newValue = $data['newValue'];

// Update the specific row in your database table
$query = "UPDATE user_dog_requests SET requestStatus = '$newValue' WHERE id = $id";

if ($conn->query($query) === TRUE) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'error' => $conn->error]);
}
$conn->close();
?>
<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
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

$sql = "SELECT * FROM user_dog_requests where isactive = 1";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    echo "<table border='1'><tr><th>Request ID</th><th>Dog ID</th><th>Name</th><th>Telephone</th><th>Email</th><th>Information</th><th>Request Date</th><th>Request Status</th><th>Request Comment</th></tr>";
    while ($row = $result->fetch_assoc()) {
        echo "<tr><td>".$row["requestID"]."</td><td>".$row["dogID"]."</td><td>".$row["name"]."</td><td>".$row["tel"]."</td><td>".$row["email"]."</td><td>".$row["information"]."</td><td>".$row["requestDate"]."</td><td>".$row["requestStatus"]."</td><td>".$row["requestComment"]."</td></tr>";
    }
    echo "</table>";
} else {
    echo "0 results";
}
$conn->close();
?>
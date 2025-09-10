<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
// Database credentials
//$servername = "localhost";
//$username = "php_query";
//$password = "your_password";
//$dbname = "shelter";
$servername = "localhost";
$username = "phpquery";
$password = "2p3@q1NS";
$dbname = "shelter";
// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Query to retrieve dog names with status = 1
$sql = "SELECT requestID FROM user_dog_requests WHERE isactive = 1";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    // Open or create the dogs.txt file for writing
    $file = fopen("requests.txt", "w");
    if ($file) {
        while ($row = $result->fetch_assoc()) {
            // Write each dog name to the file
            fwrite($file, $row["requestID"] . "\n");
        }
        fclose($file);
        echo "Dog names written to requests.txt successfully";
    } else {
        echo "Error opening dogs.txt file";
    }
} else {
    echo "No dogs with status = 1 found";
}

$conn->close();
?>
<?php

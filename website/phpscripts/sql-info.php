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
$name = $_POST['name'];
$email = $_POST['email'];
$phone = $_POST['phone'];
$information = $_POST['info'];
$math_answer = $_POST['math'];
$dog = $_POST['dog'];

// Validate the math answer
$correct_answer = 5 + 3; // The correct answer is 8
if ($math_answer != $correct_answer) {
    die("Incorrect answer to the math question.");
}
$sql = "SELECT dogID FROM dog WHERE name = '$dog'";

$result = $conn->query($sql);
if ($result && $result->num_rows > 0) {
    // Fetch the result into an associative array
    $row = $result->fetch_assoc();
    $dogID = $row['dogID'];
// Execute the query

    $sql = "INSERT INTO user_dog_requests (name, email, tel, dogID, information)
        VALUES ('$name', '$email', '$phone', '$dogID', '$information')";
    $result2 = $conn->query($sql);
    echo 'alert("Ihre Anfrage ist bei uns angekommen, wir werden uns in den kommenden Tagen bei Ihnen melden!");'; // Display a basic alert popup
    echo '</script>';
    header("Location: https://wuffifreun.de/sucess");
}

// Close connection
$conn->close();
?>
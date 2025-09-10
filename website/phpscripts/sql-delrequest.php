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
$conn->query("DELETE FROM user_dog_requests WHERE requestID = " . $_POST['delreq']);

echo $conn->affected_rows > 0 ? "Record deleted successfully" : "Error deleting record: " . $conn->error;

$conn->close();
//if ($_SERVER["REQUEST_METHOD"] == "POST") {
//  $requestID = $_POST['delreq'];
//$newComment = $_POST['newComment'];

// Prepare and execute the update query
// $query = "DELETE FROM user_dog_requests WHERE requestID = ?;";
/// "DELETE FROM user_dog_requests WHERE `user_dog_requests`.`requestID` = 6"
//echo " $query";
// $stmt = $conn->prepare($query);

// if ($stmt) {
//   $stmt->bind_param("i", $requestID);
//  echo " $query ";
//  if ($stmt->execute()) {
//   echo "Record deleted successfully";
// } else {
//   echo "Error deleting record: " . $stmt->error;
// }
// $stmt->close();
// } else {
//   echo "Error in prepared statement: " . $conn->error;
// }
//}
// Redirect to the specified URL
//header("Location: https://wuffifreun.de/requests");
// Ensure that subsequent code is not executed after the redirect

//$conn->close();
?>
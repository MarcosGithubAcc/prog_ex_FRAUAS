<?php
$name = $_POST['name'];
$email = $_POST['email'];
$phone = $_POST['phone'];
$math_answer = $_POST['math'];
$dog = $_POST['dog'];

// Validate the math answer
$correct_answer = 5 + 3; // The correct answer is 8
if ($math_answer != $correct_answer) {
    die("Incorrect answer to the math question.");
}

// Combine values into a string
$request_data = "Name: $name, Email: $email, Phone Number: $phone Dog : $dog";
$file_content = date('Y-m-d H:i:s') . " - " . $request_data . "\n";

// Define the directory path relative to the current PHP file
$directory = __DIR__ . '/user_info/';

// Check if the directory exists or create it if not
if (!file_exists($directory)) {
    mkdir($directory, 0777, true);
}

// Create or append the information to the file
$file_path = $directory . 'requests.txt';
file_put_contents($file_path, $file_content, FILE_APPEND);
echo '<script>';
echo 'alert("Ihre Anfrage ist bei uns angekommen, wir werden uns in den kommenden Tagen bei Ihnen melden!");'; // Display a basic alert popup
echo '</script>';
header("Location: https://wuffifreun.de/sucess");
//echo "Informatio appended to 'requests.txt' in 'user_info' directory.";
?>
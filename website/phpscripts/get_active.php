<?php
$servername = "localhost";
$username = "phpquery";
$password = "2p3@q1NS";
$database = "shelter";

function calculateAge($birthdate) {
    // Convert the birthdate string to a DateTime object
    $dob = new DateTime($birthdate);

    // Get the current date
    $currentDate = new DateTime();

    // Calculate the difference between the current date and the birthdate
    $age = $currentDate->diff($dob);

    if ($age->y < 1) {
        // Return age in months if less than a year
        return $age->m . " Monate";
    } else {
        if ($age->m == 0) {
            // Return age in years if more than a year and no months
            return $age->y . " Jahre";
        } elseif ($age->y == 1) {
            // Return age in 1 year and months if it's exactly 1 year
            return $age->y . " Jahr und <br>" . $age->m . " Monate";
        } else {
            // Return age in years and months if more than a year
            return $age->y . " Jahre und <br> " . $age->m . " Monate";
        }
    }
}

// Create connection
$conn = new mysqli($servername, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// SQL query to fetch data
$sql = "SELECT dog.*, breed.name AS breed_name, color.name AS color_name, dog.height AS size, dog.weight AS weight, sex.name AS sex
        FROM dog
        JOIN breed ON dog.breedId = breed.id
        JOIN color ON dog.colorId = color.id
        JOIN sex ON dog.sexID = sex.id
        WHERE dog.statusId = 1;";
$result = $conn->query($sql);
$birthdate = '1990-05-15'; // Replace this with the actual birthdate in 'Y-m-d' format

if ($result->num_rows > 0) {
    // Output data of each row
    echo '<table border = "1">';
    echo '<tr><th>Picture</th><th>Name</th><th>Rasse</th><th>Fellfarbe</th><th>Größe</th><th>Gewicht</th><th>Geschlecht</th><th>Alter</th><th>Information</th></tr>';

    while ($row = $result->fetch_assoc()) {
        $dogID = $row["dogID"];
        $dogName = $row["name"];
        $breedName = $row["breed_name"];
        $color = $row["color_name"];
        $dob = $row["birthDate"];
        $size = $row["height"];
        $weight = $row["weight"];
        $sex = $row["sex"];
        $info = $row["information"];

        // Construct the image URL based on the dogID
        $imageURL = '/fileadmin/img/wuffis/' . $dogID . '.png';
        $filename =  'https://www.wuffifreun.de' . $imageURL;
        //if (!file_exists($imageURL)) {
        // Das Bild existiert, also zeige es an
        //$imageURL = 'fileadmin/img/wuffis/default.png';
        //}
        //.$dogID .
        // Output table row with dog information
        echo '<tr>';
//	if (file_exists($filename)) {
        echo '<td style="max-width: 100px; max-height: 100px; overflow: hidden;"><img src="' . $imageURL . '"  alt="' . $dogName . '"></td>';
        //      } else{
        //    echo '<td style="max-width: 100px; max-height: 100px; overflow: hidden;"><img src="/fileadmin/img/wuffis/default.png" alt="Default Image" >></td>';
//	}
        echo '<td>' . $dogName . '</td>';
        echo '<td>' . $breedName . '</td>';
        echo '<td>' . $color . '</td>';
        echo '<td>' . $size . ' cm</td>';
        echo '<td>' . $weight . ' kg</td>';
        echo '<td>' . $sex . '</td>';
        echo '<td>' . calculateAge($dob) . '</td>';
        $infoText  = wordwrap($info, 20, "<br>");
        echo '<td>' . $info . '</td>';
//    echo '<td>' . $infoText . '</td>';
        echo '</tr>';
    }

    echo '</table>';

} else {
    echo "0 results";
}

// Close connection
$conn->close();
?>
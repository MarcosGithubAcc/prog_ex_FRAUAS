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
        WHERE dog.statusId = 1
        ORDER BY RAND()
        LIMIT 1 ;";
$result = $conn->query($sql);
$birthdate = '1990-05-15'; // Replace this with the actual birthdate in 'Y-m-d' format

if ($result->num_rows > 0) {
    // Output data of each row
    // echo '<table style="background-color: #DAA520; width: 100%; border-collapse: collapse;">'
    // echo '<table border = "1";>';
    //echo '<div style="display: flex; justify-content: center;">';
//echo '<table border="1" style="margin: 0 auto;">';
    echo '<table border ="1"><tr><th>Dog of the Day</th></tr>';
    //echo '<table border="1" style="background-color: #ffffff;">';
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
        //.$dogID .
        // Output table row with dog information
        echo '<tr>';
        //  echo '<td style="max-width: 100px; max-height: 100px; overflow: hidden;">';
        echo '<td><img src="' . $imageURL . '" alt="' . $dogName . '">';
        echo '<p>Name: ' . $dogName . '</p>';
        echo '<p>Rasse: ' . $breedName . '</p>';
        echo '<p>Fell: ' . $color . '</p>';
        echo '<p>Größe: ' . $size . ' cm</p>';
        echo '<p>Gewicht: ' . $weight . ' kg</p>';
        echo '<p>Geschlecht <br>' . $sex . '</p>';
        echo '<p>Alter ' . calculateAge($dob) . '</p>';
        //$infoText  = wordwrap($info, 20, "<br>");
        //echo '<p>' . $infoText . '</p>';
        echo '</td>';
        echo '</tr>';
    }

    echo '</table>';
//echo '</div>';

} else {
    echo "0 results";
}

// Close connection
$conn->close();
?>

<?php
// $servername = "localhost";
// $username = "root";
// $password = "";
// $dbname = "my_database3";

$conn = new mysqli("localhost", "root", "", "my_database3");
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
$sql = "INSERT INTO users (name, email) VALUES ('Jane Doe', 'janedoe@example.com')";

    echo "Last inserted ID: " . $conn->insert_id;
if ($conn->query($sql) === TRUE) {
    echo "New record created successfully. Last inserted ID: " . $conn->insert_id;
} else {
    echo "Error: " . $conn->error;
}

$conn->close();
?>

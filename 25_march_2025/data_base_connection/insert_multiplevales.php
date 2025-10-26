<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "my_database3";

// Create connection
$conn = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "INSERT INTO users (name, email) VALUES 
                    ( 'kumar','kumar@example.com'),
                    ( 'mithu','mithu@example.com'),
                    ( 'deep','deep@example.com'),
                    ( 'abhi','abhi@example.com')";

if ($conn->query($sql) === TRUE) {
    echo "Multiple  record created successfully";
    echo "Multiple record created successfully. Last inserted ID: " . $conn->insert_id;
} else {
    echo "Error: " . $sql . "<br>" . $conn->error;
     
}

$conn->close();
?>

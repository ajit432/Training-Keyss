<?php
$conn = new mysqli("localhost", "root", "", "my_database3");

$stmt = $conn->prepare("INSERT INTO users (name, email) VALUES (?, ?)");
$stmt->bind_param("ss", $name, $email);

// Insert first user
$name = "David";
$email = "david@example.com";
$stmt->execute();

// Insert second user
$name = "Eve";
$email = "eve@example.com";
$stmt->execute();

echo "Prepared statement data inserted successfully";

$stmt->close();
$conn->close();
?>

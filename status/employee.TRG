TYPE=TRIGGERS
triggers='CREATE DEFINER=`root`@`localhost` TRIGGER `Copy Employee to Deleted Employee before delete` BEFORE DELETE ON `employee` FOR EACH ROW INSERT INTO Employee_deleted SELECT * FROM Employee WHERE emp_id=old.emp_id'
sql_modes=524288
definers='root@localhost'
client_cs_names='utf8mb4'
connection_cl_names='utf8mb4_general_ci'
db_cl_names='utf8mb4_general_ci'
created=1748595598622332

<html>

<head>
    <title>Ratipat 029</title>
</head>

<body>
    <?php
    require "connect.php";

    $sql = "SELECT term, years, course.course_ID, course_Name, course_credit, register_detail.Grade
    from register_detail
    left join course on register_detail.course_ID  = course.course_ID
    RIGHT join register on register_detail.regis_ID = register.regis_ID
    where student_ID = 'S01';";

    $stmt = $conn->prepare($sql);
    $stmt->execute();
    ?>

    <h2>ผลการเรียนของนาย สมศักดิ์ ชื่นชม</h2>

    <table width="800" border="1">
    <tr>
    <th>เทอม</th>
    <th>ปีการศึกษา</th>
    <th>รหัสวิชา</th>
    <th>ชื่อวิชา</th>
    <th>หน่วยกิต</th>
    <th>เกรด</th>
    </tr>

<?php
while ($result = $stmt->fetch(PDO::FETCH_ASSOC)) {
?>

    <tr>
    <td><?php echo $result["term"]; ?></td>
    <td><?php echo $result["years"]; ?></td>
    <td><?php echo $result["course_ID"]; ?></td>
    <td><?php echo $result["course_Name"]; ?></td>
    <td><?php echo $result["course_credit"]; ?></td>
    <td><?php echo $result["Grade"]; ?></td>
    </tr>

<?php
}
?>

    </table>

    <?php
    $conn = null;
?>

</body>
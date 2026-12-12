<?php
ob_start();
include 'config/database.php'; // your PDO database.php

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $name = sanitize($_POST['name']);
    $email = sanitize($_POST['email']);
    $subject = sanitize($_POST['subject']);
    $msg = sanitize($_POST['message']);

    try {
        $stmt = $pdo->prepare("INSERT INTO contact_messages (name, email, subject, message) VALUES (?, ?, ?, ?)");
        $stmt->execute([$name, $email, $subject, $msg]);
        $message = "<div class='success'>Message sent successfully!</div>";
    } catch (PDOException $e) {
        $message = "<div class='error'>Failed to send message: " . $e->getMessage() . "</div>";
    }
}
?>

<style>
/* ===== Contact Info Section ===== */
.info-wrapper{
    width:100%;
    display:flex;
    justify-content:center;
    margin-top:40px;
    padding:0 15px;
}
.info-grid{
    width:900px;
    display:grid;
    grid-template-columns: 1fr 1fr;
    gap:20px;
}
.info-card{
    background:#fff;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 12px rgba(0,0,0,0.08);
}
.info-card h3{
    margin-top:0;
    margin-bottom:12px;
    font-size:20px;
    text-align:left;
}
.info-item{
    margin:8px 0;
    color:#333;
    line-height:1.6;
}
.info-item strong{
    color:#111;
}
/* ===== Contact Form ===== */
.contact-wrapper{
    width:100%;
    display:flex;
    justify-content:center;
    align-items:center;
    margin-top:25px;
    padding:0 15px 60px;
}
.contact-box{
    width:520px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 12px rgba(0,0,0,0.08);
}
.contact-box h2{
    text-align:center;
    margin-bottom:20px;
}
.contact-box label{
    font-weight:bold;
}
.contact-box input,
.contact-box textarea{
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    border:1px solid #ccc;
    border-radius:6px;
    outline:none;
}
.contact-box input:focus,
.contact-box textarea:focus{
    border-color:#3498db;
}
.contact-box button{
    width:100%;
    padding:12px;
    background:#3498db;
    color:white;
    border:none;
    border-radius:6px;
    cursor:pointer;
    font-size:16px;
}
.contact-box button:hover{
    background:#2980b9;
}
.success{
    color:green;
    text-align:center;
    margin-bottom:10px;
}
.error{
    color:red;
    text-align:center;
    margin-bottom:10px;
}
/* ===== Responsive ===== */
@media (max-width: 900px){
    .info-grid{ width:100%; }
}
@media (max-width: 700px){
    .info-grid{
        grid-template-columns: 1fr;
    }
    .contact-box{
        width:100%;
        max-width:520px;
    }
}
</style>

<div class="info-wrapper">
    <div class="info-grid">
        <div class="info-card">
            <h3>Admin Information</h3>
            <div class="info-item"><strong>Name:</strong> Mr. Admin</div>
            <div class="info-item"><strong>Email:</strong> admin@primehotel.com</div>
            <div class="info-item"><strong>Phone:</strong> +880 1XXXXXXXXX</div>
            <div class="info-item"><strong>Office Time:</strong> 10:00 AM - 6:00 PM</div>
        </div>
        <div class="info-card">
            <h3>Receptionist Contact</h3>
            <div class="info-item"><strong>Name:</strong> Ms. Receptionist</div>
            <div class="info-item"><strong>Email:</strong> reception@primehotel.com</div>
            <div class="info-item"><strong>Phone:</strong> +880 1XXXXXXXXX</div>
            <div class="info-item"><strong>Service:</strong> 24/7 Available</div>
        </div>
    </div>
</div>

<div class="contact-wrapper">
    <div class="contact-box">

        <h2>Contact Us</h2>
        <?php echo $message; ?>

        <form method="POST">
            <label>Name</label>
            <input type="text" name="name" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Subject</label>
            <input type="text" name="subject" required>

            <label>Message</label>
            <textarea name="message" rows="5" required></textarea>

            <button type="submit">Send Message</button>
        </form>

    </div>
</div>

<?php
$content = ob_get_clean();
include 'includes/layout.php';
?>
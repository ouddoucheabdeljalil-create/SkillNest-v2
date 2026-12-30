
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - SkillNest</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="student-layout">

    <aside class="sidebar">
        <h2 class="logo">SkillNest</h2>

        <nav class="sidebar-nav">
            <a href="ApprenantDash.php">Dashboard</a>
            <a href="mesCours.php">My Courses</a>
            <a href="browserCours.php">Browse Courses</a>
            <a href="profile.php" class="active">My Profile</a>
        </nav>

        <a href="logout.php" class="logout">Logout</a>
    </aside>

    <main class="main-content">

        <header class="top-header">
            <div>
                <h1>My Profile</h1>
                <p>Manage your personal information.</p>
            </div>
            <div class="user-avatar">A</div>
        </header>

        <section class="profile-container">

            <div class="profile-card">
                <div class="big-avatar">A</div>
                <h2>Ahmed Amrani</h2>
                <p>Student Account</p>
                <span class="account-badge">Apprenant</span>
            </div>

            <div class="profile-form-card">
                <h2>Personal Information</h2>
                <p class="form-description">Update your account information.</p>

                <form action="#" method="POST">

                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" value="Ahmed Amrani">
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" value="ahmed@example.com">
                    </div>

                    <div class="form-group">
                        <label>Role</label>
                        <input type="text" value="Apprenant" disabled>
                    </div>

                    <div class="form-group">
                        <label>New Password</label>
                        <input type="password" placeholder="Enter new password">
                    </div>

                    <div class="form-group">
                        <label>Confirm Password</label>
                        <input type="password" placeholder="Confirm new password">
                    </div>

                    <button type="submit" class="primary-btn save-btn">
                        Save Changes
                    </button>

                </form>
            </div>

        </section>

    </main>
</div>

</body>
</html>

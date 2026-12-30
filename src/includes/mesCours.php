
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Courses - SkillNest</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="student-layout">

    <aside class="sidebar">
        <h2 class="logo">SkillNest</h2>

        <nav class="sidebar-nav">
            <a href="ApprenantDash.php">Dashboard</a>
            <a href="mesCours.php" class="active">My Courses</a>
            <a href="browserCours.php">Browse Courses</a>
            <a href="profile.php">My Profile</a>
        </nav>

        <a href="logout.php" class="logout">Logout</a>
    </aside>

    <main class="main-content">

        <header class="top-header">
            <div>
                <h1>My Courses</h1>
                <p>All the courses you are enrolled in.</p>
            </div>
            <div class="user-avatar">A</div>
        </header>

        <section class="page-intro">
            <h2>Welcome to your learning space! 👋</h2>
            <p>Here you can find all your enrolled courses.</p>
        </section>

        <section class="content-section">
            <div class="section-title">
                <h2>My Enrolled Courses</h2>
                <span>3 Courses</span>
            </div>

            <div class="course-grid">

                <article class="course-card">
                    <div class="course-cover cover-blue">💻</div>
                    <div class="course-body">
                        <span class="tag">Development</span>
                        <h3>HTML & CSS</h3>
                        <p>Learn how to build modern web pages using HTML and CSS.</p>
                        <div class="course-meta">
                            <span>📚 12 Lessons</span>
                            <span>⏱ 8 Hours</span>
                        </div>
                        <a href="apprendre.php" class="primary-btn">View Course</a>
                    </div>
                </article>

                <article class="course-card">
                    <div class="course-cover cover-green">⚡</div>
                    <div class="course-body">
                        <span class="tag">Development</span>
                        <h3>JavaScript Basics</h3>
                        <p>Discover JavaScript and learn programming fundamentals.</p>
                        <div class="course-meta">
                            <span>📚 10 Lessons</span>
                            <span>⏱ 6 Hours</span>
                        </div>
                        <a href="apprendre.php" class="primary-btn">View Course</a>
                    </div>
                </article>

                <article class="course-card">
                    <div class="course-cover cover-purple">🎨</div>
                    <div class="course-body">
                        <span class="tag">Design</span>
                        <h3>UI/UX Design</h3>
                        <p>Learn the fundamentals of user interface and experience.</p>
                        <div class="course-meta">
                            <span>📚 8 Lessons</span>
                            <span>⏱ 5 Hours</span>
                        </div>
                        <a href="apprendre.php" class="primary-btn">View Course</a>
                    </div>
                </article>

            </div>
        </section>

    </main>
</div>

</body>
</html>

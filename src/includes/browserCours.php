
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Courses - SkillNest</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="student-layout">

    <aside class="sidebar">
        <h2 class="logo">SkillNest</h2>

        <nav class="sidebar-nav">
            <a href="ApprenantDash.php">Dashboard</a>
            <a href="mesCours.php">My Courses</a>
            <a href="browseCours.php" class="active">Browse Courses</a>
            <a href="profile.php">My Profile</a>
        </nav>

        <a href="logout.php" class="logout">Logout</a>
    </aside>

    <main class="main-content">

        <header class="top-header">
            <div>
                <h1>Browse Courses</h1>
                <p>Discover new skills and start learning.</p>
            </div>
            <div class="user-avatar">A</div>
        </header>

        <section class="page-intro">
            <h2>Explore Our Courses 🚀</h2>
            <p>Find the right course for your learning journey.</p>
        </section>

        <section class="filters">
            <input type="search" placeholder="Search for a course...">

            <select>
                <option value="">All Categories</option>
                <option>Development</option>
                <option>Data Science</option>
                <option>Design</option>
                <option>Marketing</option>
                <option>Languages</option>
            </select>

            <select>
                <option value="">All Levels</option>
                <option>Beginner</option>
                <option>Intermediate</option>
                <option>Advanced</option>
            </select>
        </section>

        <section class="content-section">
            <div class="section-title">
                <h2>Available Courses</h2>
                <span>6 Courses</span>
            </div>

            <div class="course-grid">

                <article class="course-card">
                    <div class="course-cover cover-blue">💻</div>
                    <div class="course-body">
                        <span class="tag">Development</span>
                        <h3>HTML & CSS</h3>
                        <p>Build your first responsive websites from scratch.</p>
                        <div class="course-meta">
                            <span>📚 12 Lessons</span>
                            <span>⏱ 8 Hours</span>
                        </div>
                        <div class="course-bottom">
                            <strong>Free</strong>
                            <a href="inscription.php" class="primary-btn">Enroll Now</a>
                        </div>
                    </div>
                </article>

                <article class="course-card">
                    <div class="course-cover cover-green">⚡</div>
                    <div class="course-body">
                        <span class="tag">Development</span>
                        <h3>JavaScript Basics</h3>
                        <p>Learn programming and make interactive websites.</p>
                        <div class="course-meta">
                            <span>📚 10 Lessons</span>
                            <span>⏱ 6 Hours</span>
                        </div>
                        <div class="course-bottom">
                            <strong>150 DH</strong>
                            <a href="inscription.php" class="primary-btn">Enroll Now</a>
                        </div>
                    </div>
                </article>

                <article class="course-card">
                    <div class="course-cover cover-purple">🎨</div>
                    <div class="course-body">
                        <span class="tag">Design</span>
                        <h3>UI/UX Design</h3>
                        <p>Discover the world of modern interface design.</p>
                        <div class="course-meta">
                            <span>📚 8 Lessons</span>
                            <span>⏱ 5 Hours</span>
                        </div>
                        <div class="course-bottom">
                            <strong>200 DH</strong>
                            <a href="inscription.php" class="primary-btn">Enroll Now</a>
                        </div>
                    </div>
                </article>

                <article class="course-card">
                    <div class="course-cover cover-orange">📊</div>
                    <div class="course-body">
                        <span class="tag">Data Science</span>
                        <h3>Introduction to Python</h3>
                        <p>Start your journey into data and programming.</p>
                        <div class="course-meta">
                            <span>📚 15 Lessons</span>
                            <span>⏱ 10 Hours</span>
                        </div>
                        <div class="course-bottom">
                            <strong>Free</strong>
                            <a href="inscription.php" class="primary-btn">Enroll Now</a>
                        </div>
                    </div>
                </article>

                <article class="course-card">
                    <div class="course-cover cover-pink">📱</div>
                    <div class="course-body">
                        <span class="tag">Marketing</span>
                        <h3>Digital Marketing</h3>
                        <p>Learn how to promote products online.</p>
                        <div class="course-meta">
                            <span>📚 9 Lessons</span>
                            <span>⏱ 7 Hours</span>
                        </div>
                        <div class="course-bottom">
                            <strong>180 DH</strong>
                            <a href="inscription.php" class="primary-btn">Enroll Now</a>
                        </div>
                    </div>
                </article>

                <article class="course-card">
                    <div class="course-cover cover-teal">🌍</div>
                    <div class="course-body">
                        <span class="tag">Languages</span>
                        <h3>English for Beginners</h3>
                        <p>Improve your English communication skills.</p>
                        <div class="course-meta">
                            <span>📚 14 Lessons</span>
                            <span>⏱ 9 Hours</span>
                        </div>
                        <div class="course-bottom">
                            <strong>Free</strong>
                            <a href="inscription.php" class="primary-btn">Enroll Now</a>
                        </div>
                    </div>
                </article>

            </div>
        </section>

    </main>
</div>

</body>
</html>

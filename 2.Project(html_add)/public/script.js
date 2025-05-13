const API_BASE = "http://localhost:3000/api/auth";

// Register User
document.getElementById("registerForm")?.addEventListener("submit", async (e) => {
    e.preventDefault();
    
    const first_name = document.getElementById("first_name").value;
    const last_name = document.getElementById("last_name").value;
    const email = document.getElementById("email").value;
    const phone_number = document.getElementById("phone_number").value;
    const password = document.getElementById("password").value;

    const response = await fetch(`${API_BASE}/register`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ first_name, last_name, email, phone_number, password })
    });

    const data = await response.json();
    alert(data.message);
    if (response.ok) window.location.href = "login.html";
});

// Login User
document.getElementById("loginForm")?.addEventListener("submit", async (e) => {
    e.preventDefault();

    const email = document.getElementById("login_email").value;
    const password = document.getElementById("login_password").value;

    const response = await fetch(`${API_BASE}/login`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ email, password })
    });

    const data = await response.json();
    alert(data.message);

    if (response.ok) {
        localStorage.setItem("token", data.token);
        window.location.href = "dashboard.html";
    }
});

// Load Dashboard
if (window.location.pathname.includes("dashboard.html")) {
    fetch(`${API_BASE}/dashboard`, {
        method: "GET",
        headers: { "Authorization": "Bearer " + localStorage.getItem("token") }
    })
    .then(response => response.json())
    .then(data => {
        // if (data.message) {
        //     document.getElementById("dashboardMessage").innerText = data.message;

// --------------------------------------------------------------------------------------
            if (data.user) {
                document.getElementById("dashboardMessage").innerText = data.message;
                document.getElementById("username").innerText = data.user.first_name;
                document.getElementById("phone").innerText = data.user.phone;
                document.getElementById("email").innerText = data.user.email;
// --------------------------------------------------------------------------------------

        } else {
            window.location.href = "login.html";
        }
    })
    .catch(() => window.location.href = "login.html");
}

// Logout User
function logout() {
    localStorage.removeItem("token");
    window.location.href = "login.html";
}

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login Page</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background: linear-gradient(135deg, #6dd5ed, #2193b0);
      display: flex;
      height: 100vh;
      justify-content: center;
      align-items: center;
      margin: 0;
    }
    .login-container {
      background: white;
      padding: 30px;
      border-radius: 12px;
      box-shadow: 0px 8px 16px rgba(0,0,0,0.2);
      width: 320px;
      text-align: center;
    }
    .login-container h2 {
      margin-bottom: 20px;
      color: #333;
    }
    .login-container input {
      width: 100%;
      padding: 12px;
      margin: 8px 0;
      border: 1px solid #ccc;
      border-radius: 8px;
      outline: none;
      font-size: 14px;
    }
    .login-container input:focus {
      border-color: #2193b0;
    }
    .login-container button {
      width: 100%;
      padding: 12px;
      margin-top: 10px;
      border: none;
      border-radius: 8px;
      background: #2193b0;
      color: white;
      font-size: 16px;
      cursor: pointer;
      transition: 0.3s;
    }
    .login-container button:hover {
      background: #176d80;
    }
    .checkbox {
      text-align: left;
      margin-top: 10px;
    }
    .error {
      color: red;
      font-size: 14px;
      margin-top: 5px;
    }
  </style>
</head>
<body>

  <div class="login-container">
    <h2>Login</h2>
    <form id="loginForm">
      <input type="text" id="username" placeholder="Username" required>
      <input type="password" id="password" placeholder="Password" required>
      
      <div class="checkbox">
        <input type="checkbox" id="showPassword"> Show Password
      </div>
      
      <button type="submit">Login</button>
      <p class="error" id="errorMsg"></p>
    </form>
  </div>

  <script>
    const loginForm = document.getElementById("loginForm");
    const username = document.getElementById("username");
    const password = document.getElementById("password");
    const errorMsg = document.getElementById("errorMsg");
    const showPassword = document.getElementById("showPassword");

    // Show / Hide password
    showPassword.addEventListener("change", () => {
      password.type = showPassword.checked ? "text" : "password";
    });

    // Form Validation
    loginForm.addEventListener("submit", function(event) {
      event.preventDefault();

      if (username.value.trim() === "" || password.value.trim() === "") {
        errorMsg.textContent = "⚠️ Username and Password cannot be empty!";
      } else if (username.value === "admin" && password.value === "1234") {
        errorMsg.style.color = "green";
        errorMsg.textContent = "✅ Login Successful!";
      } else {
        errorMsg.style.color = "red";
        errorMsg.textContent = "❌ Invalid Username or Password!";
      }
    });
  </script>

</body>
</html>

(function () {
  const VALID_USER = "mohammad";
  const VALID_PASS = "0000";

  function findInputs() {
    const inputs = Array.from(document.querySelectorAll("input"));
    const passwordInput =
      inputs.find((el) => el.type === "password") ||
      inputs.find((el) => /pass|pwd|كلمة|سر/i.test((el.id || "") + " " + (el.name || "") + " " + (el.placeholder || "")));

    const userInput =
      inputs.find((el) => el !== passwordInput && el.type !== "hidden" && el.type !== "checkbox" && el.type !== "radio") ||
      null;

    return { userInput, passwordInput };
  }

  function showDashboard() {
    const loginBox =
      document.querySelector("#login, #login-section, .login-container, .login-box, .auth-container, form") || null;
    const dashBox =
      document.querySelector("#dashboard, #app, #main-app, .dashboard, .main-content, [data-dashboard]") || null;

    if (loginBox && dashBox && loginBox !== dashBox) {
      loginBox.style.display = "none";
      dashBox.style.display = "block";
      dashBox.classList.remove("hidden", "d-none");
      return true;
    }

    if (dashBox) {
      dashBox.style.display = "block";
      dashBox.classList.remove("hidden", "d-none");
    }

    if (loginBox) {
      loginBox.style.display = "none";
      loginBox.classList.add("hidden", "d-none");
    }

    return Boolean(loginBox || dashBox);
  }

  function handleLoginAttempt(event) {
    if (event && typeof event.preventDefault === "function") {
      event.preventDefault();
    }

    const { userInput, passwordInput } = findInputs();
    const username = userInput ? userInput.value.trim() : "";
    const password = passwordInput ? passwordInput.value.trim() : "";

    if (username === VALID_USER && password === VALID_PASS) {
      localStorage.setItem("alhayat_auth", "true");
      localStorage.setItem("alhayat_user", VALID_USER);
      showDashboard();
    } else {
      alert("اسم المستخدم أو كلمة المرور غير صحيحة");
    }
  }

  document.addEventListener("DOMContentLoaded", function () {
    if (localStorage.getItem("alhayat_auth") === "true") {
      showDashboard();
    }

    document.addEventListener("submit", function (e) {
      handleLoginAttempt(e);
    });

    document.addEventListener("click", function (e) {
      const target = e.target.closest("button, input[type='submit'], a");
      if (!target) return;
      const text = (target.innerText || target.value || "").trim();
      if (/دخول|تسجيل|login|sign\s*in/i.test(text) || target.type === "submit") {
        handleLoginAttempt(e);
      }
    });
  });
})();

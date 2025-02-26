window.onload = function() {

    //点击登录显示登陆弹窗，点击其他地方隐藏登陆弹窗
    var loginBtn = document.getElementById("login-btn");
    var loginModal = document.getElementById("loginModal");
    var loginSpan = document.getElementsByClassName("login-close")[0];

    document.getElementById("redirectTo").value = decodeURIComponent("my.jsp");
    document.getElementById("backTo").value = decodeURIComponent("my.jsp");


    loginBtn.onclick = function() {
        loginModal.style.display = "block";
    }

    loginSpan.onclick = function() {
        loginModal.style.display = "none";
    }

    //错误登录时输出3秒提示信息
    var loginPrompt = document.getElementById("loginPrompt");

    if (loginPrompt && loginPrompt.innerHTML.trim() !== "") {
        loginModal.style.display = "block";
        showMessage((loginPrompt.innerHTML))

    }


    //点击注册显示注册弹窗，点击其他地方隐藏注册弹窗
    var registerModal = document.getElementById("registerModal");
    var registerBtn = document.getElementById("register-btn");
    var registerSpan = document.getElementsByClassName("register-close")[0];

    registerBtn.onclick = function() {
        registerModal.style.display = "block";
        loginModal.style.display = "none";
    }

    registerSpan.onclick = function() {
        registerModal.style.display = "none";
        loginModal.style.display = "block";
    }

    //输出错误注册信息，并显示注册弹窗
    var registerErrorPrompt = document.getElementById("registerErrorPrompt");
    if (registerErrorPrompt && registerErrorPrompt.innerHTML.trim() !== "") {
        registerModal.style.display = "block";
        showMessage((registerErrorPrompt.innerHTML))
    }

    //输出成功注册信息，并显示登录弹窗
    var registerPrompt = document.getElementById("registerPrompt");
    if (registerPrompt && registerPrompt.innerHTML.trim() !== "") {
        loginModal.style.display = "block";
        showMessage((registerPrompt.innerHTML))

    }


    window.onclick = function(event) {
        if (event.target === loginModal) {
            loginModal.style.display = "none";
        }
        if (event.target === registerModal) {
            registerModal.style.display = "none";
            loginModal.style.display = "block";
        }
    }

    function showMessage(message) {
        var messageContainer = document.getElementById("message-container");
        var messageText = document.getElementById("message-text");

        messageText.textContent = message;
        messageContainer.style.display = "block";

        // 2秒后隐藏提示信息
        setTimeout(function() {
            messageContainer.style.display = "none";
        }, 3000);  // 3秒后隐藏提示
    }

};
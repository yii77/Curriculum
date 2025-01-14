window.onload = function() {

    //点击登录显示登陆弹窗，点击其他地方隐藏登陆弹窗
    var loginBtn = document.getElementById("login-btn");
    var loginModal = document.getElementById("loginModal");
    var loginSpan = document.getElementsByClassName("login-close")[0];

    loginBtn.onclick = function() {
        loginModal.style.display = "block";
    }

    loginSpan.onclick = function() {
        loginModal.style.display = "none";
    }

    //错误登录时输出3秒提示信息
    var loginPrompt = document.getElementById("loginPrompt");

    if (loginPrompt && loginPrompt.innerHTML.trim() !== "") {
        loginPrompt.style.display = "block";
        loginModal.style.display = "block";
        setTimeout(function() {
            loginPrompt.style.display = "none";
        }, 3000); // 3000毫秒后执行，即3秒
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
        registerErrorPrompt.style.display = "block";
        registerModal.style.display = "block";
        setTimeout(function() {
            registerErrorPrompt.style.display = "none";
        }, 3000); // 3000毫秒后执行，即3秒
    }

    //输出成功注册信息，并显示登录弹窗
    var registerPrompt = document.getElementById("registerPrompt");
    if (registerPrompt && registerPrompt.innerHTML.trim() !== "") {
        registerPrompt.style.display = "block";
        loginModal.style.display = "block";
        setTimeout(function() {
            registerPrompt.style.display = "none";
        }, 3000); // 3000毫秒后执行，即3秒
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
};
window.onload = function() {

    var isMember = document.getElementById("isMemberMeta").getAttribute("data-isMember") === "true";
    var success = document.getElementById("successMeta").getAttribute("data-success") === "true";

    //修改头像
    var avatarModificationBtn = document.getElementById("avatar-modification");
    var avatarInput = document.getElementById("avatar-input");
    avatarModificationBtn.onclick = function() {
        if(isMember){
            avatarInput.click();
            avatarInput.onchange = function(e) {
                var file = e.target.files[0];
                saveChanges("avatar",file);
            }

        }else {
            showMessage("该功能是会员专属，注册一个吧~");
        }
    }

    //修改昵称
    var nicknameModificationBtn = document.getElementById("nickname-modification");
    nicknameModificationBtn.onclick = function() {
        if(isMember){
            var nicknameText = document.getElementById("nickname-text");
            var nicknameInput = document.getElementById("nickname-input");

            nicknameText.style.display = "none";
            nicknameInput.style.display = "block";

            nicknameInput.onkeypress = function(event) {
                if (event.keyCode === 13) {
                    event.preventDefault();
                    saveChanges('nickname', nicknameInput.value);
                    nicknameText.style.display = "block";
                    nicknameInput.style.display = "none";
                }
            };

            nicknameInput.onblur = function() {
                saveChanges('nickname', nicknameInput.value);
                nicknameText.style.display = "block";
                nicknameInput.style.display = "none";
            };

        }else {
            showMessage("该功能是会员专属，注册一个吧~");
        }
    }

    //修改性别
    var genderModificationBtn = document.getElementById("gender-modification");
    var genderText = document.getElementById("gender-text");
    var genderSelect = document.getElementById("gender-select");
    genderModificationBtn.onclick = function() {
        if(isMember){
            genderText.style.display = "none";
            genderSelect.style.display = "block";
            genderSelect.onchange = function() {
                saveChanges('gender', genderSelect.value);
            };

        }else {
            showMessage("该功能是会员专属，注册一个吧~");
        }
    }

    //修改生日
    var birthdayModificationBtn = document.getElementById("birthday-modification");
    var birthdayText = document.getElementById("birthday-text");
    var birthdaySelect = document.getElementById("birthday-select");
    birthdayModificationBtn.onclick = function() {
        if(isMember){
            birthdayText.style.display = "none";
            birthdaySelect.style.display = "block";
            birthdaySelect.onchange = function() {
                saveChanges('birthday', birthdaySelect.value);
            };
        }else {
            showMessage("该功能是会员专属，注册一个吧~");
        }
    }

    //地址一览、地址删除或修改，新增地址
    var AddressBtn = document.getElementById("address");
    var showAddressModal = document.getElementById("showAddressModal");
    var showAddressSpan = document.getElementsByClassName("show-address-close")[0];
    var AddressOperateBtn = document.getElementById("operateAddressModal");
    var addressOperateSpan = document.getElementsByClassName("operate-close")[0];
    var AddAddressBtn = document.getElementById("add-address");
    var addAddressModal = document.getElementById("addAddressModal");
    AddressBtn.onclick = function() {
        if(isMember){
            showAddressModal.style.display = "block";
            var addressRows = document.getElementById("address-row");
            for(var i = 0 ; i<addressRows.length ; i++) {
                (function(index) {
                    addressRows[index].onclick = function () {
                        console.log('Address clicked', this);
                        showAddressModal.style.display = "none";
                        var name = this.getElementsByClassName('info-item')[0].textContent.split('：')[1];
                        var phoneNumber = this.getElementsByClassName('info-item')[1].textContent.split('：')[1];
                        var address = this.getElementsByClassName('info-item')[2].textContent.split('：')[1];
                        name = name.trim();
                        phoneNumber = phoneNumber.trim();
                        address = address.trim();
                        AddressOperateBtn.getElementsByClassName("form-group")[0].getElementsByTagName("input")[0].value = name;
                        AddressOperateBtn.getElementsByClassName("form-group")[1].getElementsByTagName("input")[0].value = phoneNumber;
                        AddressOperateBtn.getElementsByClassName("form-group")[2].getElementsByTagName("textarea")[0].value = address;

                        var addressIndexInput = document.querySelector('.addressIndex');
                        addressIndexInput.value = index; // 确保 i 是一个有效的整数

                        AddressOperateBtn.style.display = "block";
                    }})(i);
            }
        }else {
            showMessage("该功能是会员专属，注册一个吧~");
        }
    }

    AddAddressBtn.onclick = function() {
        showAddressModal.style.display = "none";
        addAddressModal.style.display = "block";
    }

    if(success){
        AddressBtn.click();
    }

    showAddressSpan.onclick = function() {
        showAddressModal.style.display = "none";
    }

    addressOperateSpan.onclick = function() {
        AddressOperateBtn.style.display = "none";
        showAddressModal.style.display = "block";
    }



    //申请成为会员
    var memberApplicationBtn = document.getElementById("member-application");
    var memberApplicationModal = document.getElementById("memberApplicationModal");
    var memberSpan = document.getElementsByClassName("member-close")[0];
    memberApplicationBtn.onclick = function() {
        if(isMember){
            showMessage("您已是会员~");
        }else {
            memberApplicationModal.style.display = "block";
        }
    }
    memberSpan.onclick = function() {
        memberApplicationModal.style.display = "none";
    }

    //申请成为商家
    var merchantApplicationBtn = document.getElementById("merchant-application");
    var merchantApplicationModal = document.getElementById("merchantApplicationModal");
    var merchantSpan = document.getElementsByClassName("merchant-close")[0];
    merchantApplicationBtn.onclick = function() {
        merchantApplicationModal.style.display = "block";
        showMessage("成为商家后您的消息、购物车、订单都会被清空哦");

        var logoBtn = document.getElementById("logo");
        var logoInput = document.getElementById("logo-input");
        logoBtn.onclick = function() {
            logoInput.click();
            logoInput.onchange = function(e) {
                var file = e.target.files[0];
                var formData = new FormData();
                formData.append("value", file);

                var xhr = new XMLHttpRequest();
                xhr.open("POST", "http://localhost:8080/Curriculum_war_exploded/submitLogo", true);

                xhr.onload = function() {
                    if (xhr.status == 200) {
                        localStorage.setItem("showModal", "true");
                        location.reload(); // 刷新页面
                    } else {
                        showMessage("信息更新失败，请稍后再试。");
                    }
                };

                xhr.send(formData);
            }

        }

    }

    merchantSpan.onclick = function() {
        merchantApplicationModal.style.display = "none";
    }

    if (localStorage.getItem("showModal") === "true") {
        document.getElementById("merchantApplicationModal").style.display = "block";
        localStorage.removeItem("showModal"); // 用完后清除状态
    }


    //var merchantApplicationBtn = document.getElementById("merchant-application");
    //var accountModificationBtn = document.getElementById("account-modification");
    //var passwordModificationBtn = document.getElementById("password-modification");



    //显示提示信息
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

    //保存修改
    function saveChanges(field, value) {
        var userId = parseInt(document.getElementById("userId").getAttribute("data-userId"), 10);
        var formData = new FormData();
        formData.append("field", field);
        formData.append("value", value);
        formData.append("userId", userId);

        var xhr = new XMLHttpRequest();
        xhr.open("POST", "http://localhost:8080/Curriculum_war_exploded/updateMemberInfo", true);

        xhr.onload = function() {
            if (xhr.status == 200) {
                location.reload();  // 刷新页面以显示新的信息
            } else {
                showMessage("信息更新失败，请稍后再试。");
            }
        };

        xhr.send(formData);
    }

    window.onclick = function(event) {
        if (event.target === memberApplicationModal) {
            memberApplicationModal.style.display = "none";
        }

        if (event.target === showAddressModal) {
            showAddressModal.style.display = "none";
        }

        if (event.target === AddressOperateBtn) {
            AddressOperateBtn.style.display = "none";
            showAddressModal.style.display = "block";
        }

        if (event.target === addAddressModal) {
            addAddressModal.style.display = "none";
            showAddressModal.style.display = "block";
        }

        if (event.target === merchantApplicationModal) {
            merchantApplicationModal.style.display = "none";
        }


    }

}
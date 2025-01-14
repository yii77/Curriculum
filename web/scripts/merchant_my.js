window.onload = function() {
    var categoryBtn = document.getElementById("category-btn");
    var categoryModal = document.getElementById("categoryModal");
    var categorySpan = document.getElementsByClassName("category-close")[0];

    categoryBtn.onclick= function() {
        categoryModal.style.display = "block";
    }

    var categoryCards = document.querySelectorAll('.category-card');
    categoryCards.forEach(function(card) {
        card.addEventListener('click', function() {
            sendCategoryData(card);
        });
    });

    // sendCategoryData function
    function sendCategoryData(categoryElement) {
        console.log('Category Clicked');
        var categoryId = categoryElement.getAttribute('data-id');
        var categoryName = categoryElement.querySelector('.category').textContent;


        var xhr = new XMLHttpRequest();
        xhr.open("POST", "subcategory.jsp", true);
        xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4 && xhr.status === 200) {
                console.log(xhr.responseText);


                // 确保返回的是正确的 HTML 内容，并替换 modal-content 部分的内容
                var originSubcategoryModal = document.getElementById("subcategoryModal");
                originSubcategoryModal.outerHTML = xhr.responseText; // 替换 modal-content 部分的内容

                // 显示弹窗
                categoryModal.style.display = "none";
                var subcategoryModal = document.getElementById('subcategoryModal');
                subcategoryModal.style.display = "block";
                var subcategorySpan = document.getElementsByClassName("subcategory-close")[0];
                subcategorySpan.onclick = function() {
                    subcategoryModal.style.display = "none";
                    categoryModal.style.display = "block";
                }


                var deleteModal = document.getElementById("deleteSubcategoryModal");
                var confirmButton = document.getElementById("confirmDeleteButton");
                var cancelButton = document.getElementById("cancelDeleteButton");

                var deleteButtons = document.querySelectorAll(".delete-button");
                deleteButtons.forEach(function (deletebutton)  {
                    deletebutton.addEventListener("click", function () {
                        const subcategoryCard = deletebutton.closest(".subcategory-card");
                        // 从父元素中获取 data-id
                        const currentIdForDelete = subcategoryCard.getAttribute("data-id");
                        deleteModal.style.display = "block";
                        confirmButton.onclick = function (){
                            deleteSubcategory(currentIdForDelete);
                            deleteModal.style.display = "none";
                        }
                        cancelButton.onclick = function (){
                            deleteModal.style.display = "none";
                        }
                    });
                });

                var editButtons = document.querySelectorAll(".edit-button");
                editButtons.forEach(function (editbutton)  {
                    editbutton.addEventListener("click", function () {
                        const subcategoryCard = editbutton.closest(".subcategory-card");
                        const currentIdForEdit = subcategoryCard.getAttribute("data-id");

                        var subcategoryNameText =subcategoryCard.querySelector("p");
                        var subcategoryNameInput = subcategoryCard.querySelector(".subcategory-name");
                        subcategoryNameText.style.display = "none";
                        subcategoryNameInput.style.display = "block";

                        subcategoryNameInput.onkeypress = function(event) {
                            if (event.keyCode === 13) {
                                event.preventDefault();
                                const newName = subcategoryNameInput.value.trim();

                                saveChanges(currentIdForEdit, newName);
                                subcategoryNameText.textContent = newName;
                                subcategoryNameText.style.display = "block";
                                subcategoryNameInput.style.display = "none";
                            }
                        };

                        subcategoryNameInput.onblur = function() {
                            const newName = subcategoryNameInput.value.trim();

                            saveChanges(currentIdForEdit, newName);

                            // 更新 UI
                            subcategoryNameText.textContent = newName;
                            subcategoryNameText.style.display = "block";
                            subcategoryNameInput.style.display = "none";
                        };
                    });
                });

                function deleteSubcategory(id) {
                    console.log(id);
                    const xhr = new XMLHttpRequest();
                    xhr.open("POST", "http://localhost:8080/Curriculum_war_exploded/deleteSubcategory", true);
                    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
                    console.log(id);
                    xhr.onreadystatechange = function () {
                        if (xhr.readyState === 4 && xhr.status === 200) {
                            console.log(xhr.responseText);
                            if (xhr.responseText.includes("成功")) {
                                // 删除对应的卡片
                                document.querySelector(`.subcategory-card[data-id="${id}"]`).remove();
                            } else {
                                alert("删除失败！");
                            }
                        }
                    };

                    xhr.send("id=" + encodeURIComponent(id));
                }

                function saveChanges(currentIdForEdit, newName) {
                    // 检查名称是否有效
                    if (!newName.trim()) {
                        alert("子分类名称不能为空！");
                        return;
                    }

                    // 调用后端 API 更新名称
                    const xhr = new XMLHttpRequest();
                    xhr.open("POST", "http://localhost:8080/Curriculum_war_exploded/editSubcategory", true);
                    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

                    xhr.onreadystatechange = function () {
                        if (xhr.readyState === 4) {
                            if (xhr.status === 200 && xhr.responseText === "更新成功") {
                                console.log("更新成功");
                            } else {
                                alert("更新失败，请重试！");
                            }
                        }
                    };

                    xhr.send("id=" + encodeURIComponent(currentIdForEdit) + "&name=" + encodeURIComponent(newName));
                }


                window.onclick = function(event) {
                    if (event.target === subcategoryModal) {
                        subcategoryModal.style.display = "none";
                        categoryModal.style.display = "block";
                    }
                    if (event.target === categoryModal) {
                        categoryModal.style.display = "none";
                    }
                    if (event.target === deleteModal) {
                        deleteModal.style.display = "none";
                        subcategoryModal.style.display = "block";
                    }

                }

            }
        };

        var data = "categoryId=" + encodeURIComponent(categoryId) + "&categoryName=" + encodeURIComponent(categoryName);
        xhr.send(data);
    }


    categorySpan.onclick = function() {
        categoryModal.style.display = "none";
    }



    window.onclick = function(event) {
        if (event.target === categoryModal) {
            categoryModal.style.display = "none";
        }
    }
}
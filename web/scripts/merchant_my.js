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
                let subcategoryToDelete = null;
                var confirmButton = document.getElementById("confirmDeleteButton");
                var cancelButton = document.getElementById("cancelDeleteButton");

                document.querySelectorAll(".delete-button").forEach(button => {
                    button.addEventListener("click", function () {
                        const currentId = button.getAttribute("data-id"); // 当前卡片 IDsubcategoryModal.style.display = "none";
                        deleteModal.style.display = "block";
                        confirmButton.onclick = function (){
                            deleteSubcategory(currentId); // 使用闭包保存的 ID
                            deleteModal.style.display = "none";
                        }
                        cancelButton.onclick = function (){
                            deleteModal.style.display = "none";
                        }
                    });
                });

                function deleteSubcategory(id) {
                    const xhr = new XMLHttpRequest();
                    xhr.open("POST", "/deleteSubcategory", true);
                    xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");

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
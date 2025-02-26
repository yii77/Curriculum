window.onload = function() {
    // 获取所有子分类信息
    const allSubcategories = JSON.parse(document.getElementById('all-subcategories').textContent);

    // 为每个分类添加点击事件
    document.querySelectorAll('.categories-container a').forEach(element => {
        element.addEventListener('click', function () {
            loadSubcategories(this);
        });
    });

    // 加载指定分类的子分类
    function loadSubcategories(element) {
        const categoryId = element.getAttribute('data-id');
        const horizontalNav = document.getElementById('horizontal-nav');
        const productsContainer = document.getElementById('products-container');

        // 清空当前显示的横向导航栏和商品容器
        horizontalNav.innerHTML = '';
        productsContainer.innerHTML = '';

        // 移除所有大分类的选中状态
        document.querySelectorAll('.categories-container a').forEach(a => {
            a.classList.remove('selected-category');
        });

        // 添加选中状态到当前点击的大分类
        element.classList.add('selected-category');

        // 过滤出当前分类的子分类
        const currentSubcategories = allSubcategories.filter(subcategory => subcategory.category_id === parseInt(categoryId));

        // 显示横向导航栏
        currentSubcategories.forEach(subcategory => {
            const subcategoryElement = document.createElement('a');
            subcategoryElement.href = "javascript:void(0);";
            subcategoryElement.textContent = subcategory.name;
            subcategoryElement.setAttribute('data-id', subcategory.id);
            subcategoryElement.addEventListener('click', function () {
                loadSubcategoryDetails(this);
            });
            horizontalNav.appendChild(subcategoryElement);
        });

        // 默认选中第一个子分类并加载商品
        const firstSubcategory = horizontalNav.querySelector('a');
        if (firstSubcategory) {
            firstSubcategory.classList.add('selected-subcategory');
            loadSubcategoryDetails(firstSubcategory); // 加载商品
        }
    }

    // 解析商品信息
    const initialProducts = JSON.parse(document.getElementById('initial-products').textContent);
    const productsContainer = document.getElementById('products-container');

    // 加载商品卡片
    function loadProducts(subcategoryId) {
        // 清空当前显示的商品
        productsContainer.innerHTML = '';

        // 请求获取商品数据（模拟后端返回数据）
        fetch(`getProducts?subcategoryId=${subcategoryId}`)
            .then(response => response.json())
            .then(products => {
                products.forEach(product => {
                    const card = createProductCard(product);
                    productsContainer.appendChild(card);
                });
            })
            .catch(error => {
                console.error('Error loading products:', error);
            });
    }

    // 创建商品卡片
    function createProductCard(product) {
        const card = document.createElement('div');
        card.className = 'product-card';

        const image = document.createElement('img');
        image.src = JSON.parse(product.images)[0];
        image.alt = product.name;

        const name = document.createElement('h3');
        name.textContent = product.name;

        const price = document.createElement('p');
        price.textContent = `价格: ¥${product.price}`;

        const description = document.createElement('p');
        description.textContent = product.description;

        card.appendChild(image);
        card.appendChild(name);
        card.appendChild(price);
        card.appendChild(description);

        return card;
    }

    // 监听子分类的点击事件
    function loadSubcategoryDetails(element) {
        const subcategoryId = element.getAttribute('data-id');

        // 清空当前显示的商品
        loadProducts(subcategoryId);

        // 移除所有子分类的选中状态
        document.querySelectorAll('#horizontal-nav a').forEach(a => {
            a.classList.remove('selected-subcategory');
        });

        // 添加选中状态到当前点击的子分类
        element.classList.add('selected-subcategory');
    }

    // 页面加载时默认加载初始商品
    initialProducts.forEach(product => {
        const card = createProductCard(product);
        productsContainer.appendChild(card);
    });

    // 默认选中第一个大分类
    const firstCategory = document.querySelector('.categories-container a');
    if (firstCategory) {
        firstCategory.classList.add('selected-category');
        loadSubcategories(firstCategory); // 加载默认的子分类
    }

    var addProjectBtn = document.getElementById("add-button");
    var addProjectModal= document.getElementById("addAddressModal");
    var addProjectSpan = document.getElementsByClassName("add-project-close")[0];
    const fileInput = document.getElementById('file-input');
    let previewFiles = [];
    addProjectBtn.onclick = function() {
        addProjectModal.style.display = "block";

        const imagePreview = document.getElementById('image-preview');
        const uploadBtn = document.getElementById('upload-btn');
        let imageCount = 0;

        // 监听文件上传
        fileInput.addEventListener('change', function () {
            const files = fileInput.files;
            const imagePreview = document.getElementById('image-preview');
            // 限制最多上传 5 张图片
            if (imageCount + files.length > 5) {
                alert('最多只能上传 5 张图片！');
                return;
            }

            Array.from(files).forEach(file => {
                const reader = new FileReader();
                reader.onload = function (e) {
                    const imgContainer = document.createElement('div');
                    imgContainer.style.position = 'relative';

                    const img = document.createElement('img');
                    img.src = e.target.result;

                    const deleteBtn = document.createElement('button');
                    deleteBtn.textContent = '×';
                    deleteBtn.className = 'delete-btn';

                    deleteBtn.addEventListener('click', function () {
                        imgContainer.remove();
                        previewFiles = previewFiles.filter(f => f !== file);
                        imageCount--;
                        uploadBtn.classList.remove('hidden');
                    });

                    imgContainer.appendChild(img);
                    imgContainer.appendChild(deleteBtn);
                    imagePreview.appendChild(imgContainer);

                    previewFiles.push(file);
                    imageCount++;

                    if (imageCount >= 5) {
                        uploadBtn.classList.add('hidden');
                    }
                };
                reader.readAsDataURL(file);
            });

            // 清空文件输入框，避免重复上传同一文件
            fileInput.value = '';
        });
    };

    document.getElementById("addProductForm").addEventListener("submit", function(event) {
        event.preventDefault(); // 阻止默认的表单提交

        const formData = new FormData();

        // 获取当前选中的分类和子分类 ID
        const selectedCategory = document.querySelector('.categories-container a.selected-category');
        const selectedSubcategory = document.querySelector('#horizontal-nav a.selected-subcategory');

        const categoryId = selectedCategory ? selectedCategory.getAttribute('data-id') : null;
        const subcategoryId = selectedSubcategory ? selectedSubcategory.getAttribute('data-id') : null;

        // 将分类和子分类 ID 添加到 formData 中
        if (categoryId) formData.append("category_id", categoryId);
        if (subcategoryId) formData.append("subcategory_id", subcategoryId);

        // 手动收集表单字段的值并添加到 FormData 中
        const productName = document.querySelector('input[name="product_name"]').value;
        const productPrice = document.querySelector('input[name="product_price"]').value;
        const productDescription = document.querySelector('input[name="product_description"]').value;

        // 添加到 formData 中
        formData.append("product_name", productName);
        formData.append("product_price", productPrice);
        formData.append("product_description", productDescription);

        previewFiles.forEach(file => {
            console.log("Adding preview file:", file.name);  // 打印每个文件名
            formData.append("product_images", file);  // 将预览文件添加到 FormData 中
        });

        // 检查 FormData 内容
        for (let [key, value] of formData.entries()) {
            console.log(key, value);
        }

        var xhr = new XMLHttpRequest();
        xhr.open("POST", "http://localhost:8080/Curriculum_war_exploded/addProduct", true);

        xhr.onload = function() {
            if (xhr.status == 200) {
                location.reload();  // 刷新页面以显示新的信息
            }
        };

        xhr.send(formData);
    });


    addProjectSpan.onclick = function() {
        addProjectModal.style.display = "none";
    }

    window.onclick = function(event) {
        if (event.target === addProjectModal) {
            addProjectModal.style.display = "none";
        }
    }
}

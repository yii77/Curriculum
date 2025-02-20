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

    var addProjectBtn = document.getElementById("add-button");
    var addProjectModal= document.getElementById("addAddressModal");
    var addProjectSpan = document.getElementsByClassName("add-project-close")[0];
    addProjectBtn.onclick = function() {
        addProjectModal.style.display = "block";
    }

    addProjectSpan.onclick = function() {
        addProjectModal.style.display = "none";
    }

    window.onclick = function(event) {
        if (event.target === addProjectModal) {
            addProjectModal.style.display = "none";
        }


}
}
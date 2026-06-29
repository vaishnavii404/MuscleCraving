function addToCart(button) {
    button.style.display = "none";
    let quantityBox = button.nextElementSibling;
    quantityBox.classList.remove("d-none");

    saveCartItem(button, 1);
}

function increaseQty(button) {
    let qtySpan = button.parentElement.querySelector(".qty");
    let qty = parseInt(qtySpan.innerText) + 1;
    qtySpan.innerText = qty;

    let addBtn = button.closest(".card-body").querySelector(".add-btn");
    saveCartItem(addBtn, qty);
}

function decreaseQty(button) {
    let qtySpan = button.parentElement.querySelector(".qty");
    let qty = parseInt(qtySpan.innerText);

    if (qty > 1) {
        qty--;
        qtySpan.innerText = qty;

        let addBtn = button.closest(".card-body").querySelector(".add-btn");
        saveCartItem(addBtn, qty);
    } else {
        button.parentElement.classList.add("d-none");
        button.parentElement.previousElementSibling.style.display = "inline-block";
    }
}

function saveCartItem(button, quantity) {
    let card = button.closest(".card");
    let itemName = card.querySelector(".card-title").innerText;
    let price = card.querySelector(".text-success").innerText.replace("₹", "").trim();

    fetch("CartServlet", {
        method: "POST",
        headers: {
            "Content-Type": "application/x-www-form-urlencoded"
        },
        body: "itemName=" + encodeURIComponent(itemName) +
              "&price=" + encodeURIComponent(price) +
              "&quantity=" + encodeURIComponent(quantity)
    })
    .then(response => response.text())
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error("Error:", error);
    });
}

function goToOrder(button) {
    let cardBody = button.parentElement;
    let qtyBox = cardBody.querySelector(".quantity-box");

    if (qtyBox.classList.contains("d-none")) {
        alert("Please add item in cart");
    } else {
        window.location.href = "OrderServlet";
    }
}

function validateOrder() {
    var emptyCart = document.querySelector(".text-muted");

    if (emptyCart != null) {
        alert("Please add items to cart");
        return false;
    }

    var fullName = document.getElementById("fullName").value.trim();
    var mobile = document.getElementById("mobile").value.trim();
    var house = document.getElementById("house").value.trim();
    var street = document.getElementById("street").value.trim();
    var city = document.getElementById("city").value.trim();
    var pincode = document.getElementById("pincode").value.trim();

    if (fullName == "" || mobile == "" || house == "" || street == "" || city == "" || pincode == "") {
        alert("Please fill delivery details");
        return false;
    }
	document.getElementById("orderForm").submit();
}

document.addEventListener("DOMContentLoaded", function () {

    const elements = document.querySelectorAll(".scroll-fade");

    const observer = new IntersectionObserver((entries) => {
        entries.forEach((entry, index) => {
            if (entry.isIntersecting) {

                // stagger effect (important)
                setTimeout(() => {
                    entry.target.classList.add("show");
                }, index * 120);
            }
        });
    }, {
        threshold: 0.15
    });

    elements.forEach(el => observer.observe(el));
});
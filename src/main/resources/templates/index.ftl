<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>PerPubs</title>
</head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.5/dist/css/bootstrap.min.css" rel="stylesheet"
      integrity="sha384-SgOJa3DmI69IUzQ2PVdRZhwQ+dy64/BUtbMJw1MZ8t5HZApcHrRKUc4W0kG879m7" crossorigin="anonymous">
<body>
<header>
    <nav class="navbar navbar-expand-lg bg-body-tertiary">
        <div class="container-fluid">
            <a class="navbar-brand" href="/">PerPubs</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                    data-bs-target="#navbarSupportedContent"
                    aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="/publications">Publications</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="/subscriptions">Subscriptions</a>
                    </li>
                </ul>
                <a href="/login" style="text-decoration: none">
                    <img height="24" width="24" src="/static/icons/user.svg" alt="user"/>
                    <span class="d-lg-none" style="margin-left: 5px; text-decoration: none; color: black; border: none">Profile</span>
                </a>
            </div>
        </div>
    </nav>
</header>
<div class="container-fluid" style="margin-top: 10px;">
    <div class="row">
        <div class="col-2">
            <form action="/" method="get" class="border rounded" style="width: fit-content; padding: 15px;">
                <h3>Filters</h3>
                <h4>
                    Categories
                </h4>
                <#if categories??>
                    <#list categories as category>
                        <div class="form-check">
                            <input class="form-check-input" type="checkbox" name="category" value="${category.name}"
                                   <#if paramCategory?seq_contains(category.name)>checked</#if>
                                    <#if !paramCategory?has_content>checked</#if>
                                   id="${category.id}_${category.name}">
                            <label class="form-check-label" for="${category.id}_${category.name}">
                                ${category.name}
                            </label>
                        </div>
                    </#list>
                </#if>
                <h4>Frequency</h4>
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="frequency" value="Daily"
                           <#if paramFrequency?seq_contains("Daily")>checked</#if>
                            <#if !paramFrequency?has_content>checked</#if> id="Daily">
                    <label class="form-check-label" for="Daily">
                        Daily
                    </label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="frequency" value="Weekly"
                           <#if paramFrequency?seq_contains("Weekly")>checked</#if>
                            <#if !paramFrequency?has_content>checked</#if> id="Weekly">
                    <label class="form-check-label" for="Weekly">
                        Weekly
                    </label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="frequency" value="Monthly"
                           <#if paramFrequency?seq_contains("Monthly")>checked</#if>
                            <#if !paramFrequency?has_content>checked</#if> id="Monthly">
                    <label class="form-check-label" for="Monthly">
                        Monthly
                    </label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="frequency" value="Twice_a_Week"
                           <#if !paramFrequency?has_content>checked</#if>
                            <#if paramFrequency?seq_contains("Twice_a_Week")>checked</#if> id="Twice_a_Week"
                            <#if !paramFrequency?has_content>checked</#if>>
                    <label class="form-check-label" for="Twice_a_Week">
                        Twice a Week
                    </label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="frequency" value="Three_Times_a_Week"
                           <#if paramFrequency?seq_contains("Three_Times_a_Week")>checked</#if>
                            <#if !paramFrequency?has_content>checked</#if>
                           id="Three_Times_a_Week">
                    <label class="form-check-label" for="Three_Times_a_Week">
                        Three Times a Week
                    </label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="checkbox" name="frequency" value="Four_Times_a_Week"
                           <#if paramFrequency?seq_contains("Four_Times_a_Week")>checked</#if>
                            <#if !paramFrequency?has_content>checked</#if>
                           id="Four_Times_a_Week">
                    <label class="form-check-label" for="Four_Times_a_Week">
                        Four Times a Week
                    </label>
                </div>
                <button class="btn btn-primary"
                        style="margin-top: 5px; margin-right: auto; margin-left: auto; display: block">
                    Submit
                </button>
            </form>
        </div>
        <div class="col">
            <h4>Publishers</h4>
            <div class="justify-content-start d-flex" style="flex-wrap: wrap; gap: 10px">

                <#if publishers??>
                    <#list publishers as publisher>
                        <div class="card mb-3" style="max-width: 250px">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-center"
                                     style="margin-bottom: 5px">
                                    <img src="${publisher.logoImg}" alt="logo" style="width: 100px; height: 100px;">
                                    <button data-publisherName="${publisher.name}" data-publisherId="#{publisher.id}"
                                            data-publisherPrice="${publisher.subscription_price}"
                                            data-publisherFrequency="${publisher.frequency}"
                                            data-publisherLogo="${publisher.logoImg}"
                                            class="btn btn-outline-primary fs-3 add-to-cart"
                                            style="height: fit-content;">+
                                    </button>
                                </div>
                                <p style="margin: 0"><small class="text-body-secondary">${publisher.frequency}</small>
                                </p>
                                <h5 class="card-title">${publisher.name}</h5>
                                <p class="card-text" style="margin-bottom: 5px">${publisher.description}</p>
                                <#if (publisher.publications?size > 0)>
                                    <p class="card-text ">
                                        <small class="text-body-secondary" style="color: blue !important;">
                                            <a href="/publications/${publisher.id}/">
                                                View posts
                                            </a>
                                        </small>
                                    </p>
                                </#if>
                            </div>
                        </div>
                    </#list>
                </#if>
            </div>
        </div>
        <div class="col-3 d-flex justify-content-end">
            <form action="/subscriptions" id="cartForm" method="post" class="border rounded d-flex"
                  style="padding: 15px; min-width: 200px; width: 100%; flex-direction: column">
                <h4>Cart</h4>
                <div id="cartList" style="text-align: center">

                </div>
                <div id="cartSummary" class="d-flex justify-content-between align-items-center"
                     style="margin-top: auto">
                    <span id="cartTotal" class=d-block">0$</span>
                    <button class="btn btn-primary" type="submit">Subscribe</button>
                </div>
            </form>
        </div>
    </div>
</div>
<#--Cart Logic Local Storage-->
<#noparse>
    <script defer>
        document.addEventListener("DOMContentLoaded", function () {
            const publicationsBtn = document.querySelectorAll(".add-to-cart");
            const cartList = document.getElementById("cartList");
            const totalPrice = document.getElementById("cartTotal");

            function saveCartToLocalStorage() {
                localStorage.setItem("cart", JSON.stringify(cart));
            }

            function loadCartFromLocalStorage() {
                const savedCart = localStorage.getItem("cart");
                if (savedCart) {
                    const parsedCart = JSON.parse(savedCart);
                    for (const id in parsedCart) {
                        cart[id] = parsedCart[id];
                    }
                    updateCartUI();
                }
            }

            const cart = {};
            loadCartFromLocalStorage();

            function updateCartUI() {
                cartList.innerHTML = "";

                let total = 0;
                const entries = Object.values(cart);

                if (entries.length === 0) {
                    cartList.innerHTML = "The cart is empty";
                    return;
                }


                entries.forEach(item => {
                    total += parseFloat(item.price.replace(",", "."));

                    const itemDiv = document.createElement("div");
                    itemDiv.className = "card mb-3";

                    itemDiv.innerHTML = `
                        <input type="hidden" value="${item.id}" name="ids">
                        <div class="row g-0 d-flex" style="position: relative; height: 100px ">
                            <div style="height: 100px; width: 100px">
                                <img src="${item.logo}" style="height: 100px; width: 100px" class="img-fluid rounded-start" alt="logo">
                            </div>
                            <div style="width: calc(100% - 140px)">
                                <div class="card-body" style="padding: 5px; text-align: start; width: calc(100% - 30px)">
                                    <h5 class="card-title">${item.name}</h5>
                                    <p class="card-text" style="margin-bottom: 5px"><small class="text-body-secondary">${item.frequency}</small></p>
                                    <p class="card-text">Price: ${item.price}$ Per month</p>
                                </div>
                            </div>
                            <button data-publisherid="${item.id}" type="button" style="position: absolute; width: fit-content; height: fit-content; top: 50%;  transform: translateY(-50%); right: 5px" class="btn remove-from-cart btn-outline-primary">-</button>
                        </div>
                    `;
                    cartList.appendChild(itemDiv);
                });

                totalPrice.innerText = (parseFloat(total).toFixed(2)).toString() + "$";
            }

            function addToCart(pub) {
                const id = pub.id;
                cart[id] = pub

                saveCartToLocalStorage();
                updateCartUI();
            }

            publicationsBtn.forEach(btn => {
                btn.addEventListener("click", (e) => {
                    const data = e.target.dataset
                    const pubData = {
                        id: data.publisherid,
                        name: data.publishername,
                        price: data.publisherprice,
                        frequency: data.publisherfrequency,
                        logo: data.publisherlogo
                    };

                    addToCart(pubData);

                });
            });

            cartList.addEventListener("click", function (e) {
                const target = e.target;
                const id = target.dataset.publisherid;
                if (!id) return;

                delete cart[id];

                saveCartToLocalStorage();
                updateCartUI();
            });
        });
    </script>
</#noparse>
<#--Order Logic-->
<#noparse>
    <script>
        document.getElementById("cartForm").addEventListener("submit", () => {
            localStorage.removeItem("cart")
        })
    </script>
</#noparse>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.5/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-k6d4wzSIapyDyv1kpU366/PK5hCdSbCRGRCMv+eplOQJWyd1fbcAu9OCUj5zNLiq"
        crossorigin="anonymous"></script>
</body>
</html>
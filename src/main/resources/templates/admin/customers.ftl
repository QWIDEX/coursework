<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Document</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.5/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-SgOJa3DmI69IUzQ2PVdRZhwQ+dy64/BUtbMJw1MZ8t5HZApcHrRKUc4W0kG879m7" crossorigin="anonymous">
</head>
<body>
<nav class="navbar navbar-expand-lg bg-body-tertiary">
    <div class="container-fluid">
        <a class="navbar-brand" href="/">PerPubs</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent"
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
                <img height="24" width="24" src="/static/icons/user.svg"/>
                <span class="d-lg-none" style="margin-left: 5px; text-decoration: none; color: black; border: none">Profile</span>
            </a>
        </div>
    </div>
</nav>

<main class="row" style="width: 100%">
    <ul class="list-group col-3">
        <li class="list-group-item"><a href="/admin" style="color: inherit; text-decoration: none">Recent
                publications</a></li>
        <li class="list-group-item"><a href="/admin/publishers"
                                       style="color: inherit; text-decoration: none">Publishers</a></li>
        <li class="list-group-item"><a href="/admin/users"
                                       style="color: inherit; text-decoration: none">Users</a></li>
        <li class="list-group-item active"><a href="/admin/customers"
                                              style="color: inherit; text-decoration: none">Customers</a></li>
        <#--        <li class="list-group-item">And a fifth one</li>-->
    </ul>
    <div class="col">
        <div class="container row" style="margin-top: 20px">
            <div class="col-3" style="width: calc(0.25/5*100%)">
                Id
            </div>
            <div class="col-3" style="width: calc(1/5*100%)">
                Name
            </div>
            <div class="col-3" style="width: calc(1/5*100%)">
                Address
            </div>
            <div class="col-3" style="width: calc(2/5*100%)">
                Subscriptions
            </div>
            <div class="col-3" style="width: calc(0.75/5*100%)">
                Actions
            </div>
        </div>
        <hr>
        <#if customers??>
            <#list customers as customer>
                <form action="/admin/customers/${customer.id}" method="post" class="container row">
                    <div class="col-3" style="width: calc((0.25/5)*100%)">
                        ${customer.id}
                    </div>
                    <input class="col-3" placeholder="Name" value="${customer.name}" name="name"
                           style="width: calc(1/5*100%); display: block; height: fit-content">
                    <input class="col-3" placeholder="Address" value="${customer.address}" name="address"
                           style="width: calc(1/5*100%); display: block; height: fit-content">
                    <div class="col-3" style="width: calc(2/5*100%)">
                        <#assign today = .now?date>
                        <#if customer.subscriptions??>
                            <div id="subscriptions-container">
                                <#list customer.subscriptions as subscription>
                                    <#assign index = subscription_index>
                                    <#assign dueToDate = subscription.dueTo?date>
                                    <div class="subscription-entry"
                                         style="display: <#if index < 3> flex <#else> none </#if>; justify-content: space-between; margin-bottom: 4px;">
                                        <span>
                                            ${subscription.publisher.name}
                                        </span>
                                        <span <#if dueToDate < today> style="color: lightcoral" <#else> style="color: lightgreen" </#if>>
                                            ${subscription.dueTo?string("dd.MM")}
                                        </span>
                                    </div>
                                </#list>
                            </div>
                        <#if (customer.subscriptions?size > 3)>
                            <button id="see-more-button" type="button" class="btn" style="color: blue" onclick="showAllSubscriptions()">
                                See more
                            </button>
                            <script>
                                function showAllSubscriptions() {
                                    const items = document.querySelectorAll('#subscriptions-container .subscription-entry');
                                    items.forEach(item => item.style.display = 'flex');
                                    document.getElementById('see-more-button').style.display = 'none';
                                }
                            </script>
                        </#if>
                        </#if>
                    </div>
                    <div class="col-3" style="width: calc(0.75/5*100%)">
                        <button type="submit" class="btn btn-primary">
                            Save changes
                        </button>
                        <a href="/admin/customers/edit-subscriptions/${customer.id}" class="btn btn-outline-secondary" style="margin-top: 10px" >
                            Edit subscriptions
                        </a>
                    </div>
                </form>
                <hr>
            </#list>
        </#if>
    </div>
</main>

</body>
</html>
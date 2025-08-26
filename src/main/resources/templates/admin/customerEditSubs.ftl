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
        <li class="list-group-item "><a href="/admin" style="color: inherit; text-decoration: none">Recent
                publications</a></li>
        <li class="list-group-item"><a href="/admin/publishers"
                                       style="color: inherit; text-decoration: none">Publishers</a></li>
        <li class="list-group-item"><a href="/admin/users" style="color: inherit; text-decoration: none">Users</a></li>
        <li class="list-group-item active"><a href="/admin/customers"
                                       style="color: inherit; text-decoration: none">Customers</a></li>
        <#--        <li class="list-group-item">And a fifth one</li>-->
    </ul>
    <div class="col">
        <div class="d-flex" style="flex-direction: column; gap: 10px">
            <h3>Customer</h3>
            <div style="font-weight: 600">
                Id: ${customer.id} <br>
                Name: ${customer.name} <br>
                Address: ${customer.address} <br>
            </div>
            <h5>Subscriptions</h5>
            <div class="row">
                <div class="col" style="font-weight: bolder">
                    Publisher
                </div>
                <div class="col" style="font-weight: bolder">
                    Due to
                </div>
                <div class="col" style="font-weight: bolder">
                    Payments
                </div>
                <div class="col" style="font-weight: bolder">
                    Action
                </div>
            </div>
            <#if customer.subscriptions??>
                <#list customer.subscriptions as subscription>
                    <form class="row" action="/admin/customers/edit-subscriptions/${subscription.id}" method="post">
                        <div class="col">
                            ${subscription.publisher.name}
                        </div>
                        <div class="col">
                            <input type="date" name="dueTo" value="${subscription.dueTo?string("yyyy-MM-dd")}">
                        </div>
                        <div class="col" style="flex-direction: column; display: flex; justify-content: center">
                            <#if subscription.payments??>
                                <#list subscription.payments as payment>
                                    <span <#if payment.finished>style="color: lightgreen" <#else> style="color: lightcoral"</#if>>
                                        Created at ${payment.date?string("yyyy.MM.dd")}, amount: ${payment.amount}
                                    </span>
                                </#list>
                            </#if>
                        </div>
                        <div class="col">
                            <button type="submit" class="btn btn-primary">
                                Save changes
                            </button>
                        </div>
                    </form>
                </#list>
            </#if>
        </div>
    </div>
</main>

</body>
</html>
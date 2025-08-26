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
        <li class="list-group-item"><a href="/admin" style="color: inherit; text-decoration: none">Recent publications</a></li>
        <li class="list-group-item active"><a href="/admin/publishers" style="color: inherit; text-decoration: none">Publishers</a></li>
        <li class="list-group-item"><a href="/admin/users" style="color: inherit; text-decoration: none">Users</a></li>
        <li class="list-group-item"><a href="/admin/customers"
                                       style="color: inherit; text-decoration: none">Customers</a></li>        <#--        <li class="list-group-item">And a fifth one</li>-->
    </ul>
    <div class="col">
        <div class="justify-content-start d-flex" style="flex-wrap: wrap; gap: 10px">

            <#if publishers??>
                <#list publishers as publisher>
                    <div class="card mb-3" style="max-width: 250px">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center"
                                 style="margin-bottom: 5px">
                                <img src="${publisher.logoImg}" alt="logo" style="width: 100px; height: 100px;">
                                <div style="display: flex; flex-direction: column; gap: 3px">
                                    <a href="/admin/publishers/${publisher.id}" class="btn btn-outline-primary fs-9"
                                       style="height: fit-content; text-decoration: none">View pubs
                                    </a>
                                    <a href="/admin/publisher/edit/${publisher.id}" class="btn btn-outline-primary">Edit</a>
                                    <a href="/admin/publisher/new-publication/${publisher.id}" class="btn btn-outline-primary">New pub</a>
                                </div>
                            </div>
                            <p style="margin: 0"><small class="text-body-secondary">${publisher.frequency}</small>
                            </p>
                            <h5 class="card-title">${publisher.name}</h5>
                            <p class="card-text" style="margin-bottom: 5px">${publisher.description}</p>
                            <small class="text-body-secondary">Publications total: ${publisher.publications?size}</small>
                        </div>
                    </div>
                </#list>
            </#if>
        </div>
    </div>
</main>

</body>
</html>
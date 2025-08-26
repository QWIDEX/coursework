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
        <li class="list-group-item active"><a href="/admin/users"
                                              style="color: inherit; text-decoration: none">Users</a></li>
        <li class="list-group-item"><a href="/admin/customers"
                                       style="color: inherit; text-decoration: none">Customers</a>
        </li> <#--        <li class="list-group-item">And a fifth one</li>-->
    </ul>
    <div class="col">
        <div class="container row" style="margin-top: 20px">
            <div class="сol-3" style="width: calc(0.25/5*100%)">
                Id
            </div>
            <div class="сol-3" style="width: calc(1/5*100%)">
                Username
            </div>
            <div class="сol-3" style="width: calc(1/5*100%)">
                Email
            </div>
            <div class="col" style="width: calc(1/5*100%)">
                New password
            </div>
            <div class="сol-3" style="width: calc(1/5*100%)">
                Roles
            </div>
            <div class="сol-3" style="width: calc(0.75/5*100%)">
                Actions
            </div>
        </div>
        <hr>
        <#if users??>
            <#list users as user>
                <form action="/admin/users" method="post" class="container row">
                    <input type="hidden" value="${user.id}" name="id">
                    <div class="сol" style="width: calc(0.25/5*100%)">
                        ${user.id}
                    </div>
                    <input class="сol" placeholder="Username" value="${user.username}" name="username"
                           style="width: calc(1/5*100%); display: block">
                    <input class="сol" placeholder="Email" value="${user.email}" name="email"
                           style="width: calc(1/5*100%); display: block">
                    <input class="col" name="password" placeholder="New password"
                           style="width: calc(1/5*100%); display: block">
                    <div class="сol" style="width: calc(1/5*100%)">
                        <#if roles??>
                            <#list roles as role>
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" name="roles"
                                           value="${role.name}"
                                            <#assign roleNames = []>
                                            <#list user.rolesset as r>
                                                <#assign roleNames += [r.name]>
                                            </#list>
                                            <#if roleNames?seq_contains(role.name)>checked</#if>
                                           id="${user.id}_${role.name}">
                                    <label class="form-check-label" for="${user.id}_${role.name}">
                                        ${role.name}
                                    </label>
                                </div>
                            </#list>
                        </#if>
                    </div>
                    <div class="сol" style="width: calc(0.75/5*100%)">
                        <button type="submit" class="btn btn-primary">
                            Save changes
                        </button>
                    </div>
                </form>
                <hr>
            </#list>
        </#if>
    </div>
</main>

</body>
</html>
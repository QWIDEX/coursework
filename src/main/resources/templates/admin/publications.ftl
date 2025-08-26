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
        <#if publisher??>
            <div>
                <div class="d-flex" style="margin-bottom: 20px">
                    <img src="${publisher.logoImg}" alt="logo" style="width: 100px; height: 100px; margin-right: 15px">
                    <div class="d-flex justify-content-around" style="flex-direction: column">
                        <h3>${publisher.name} </h3><span><small>${publisher.frequency}</small></span>
                        <p>${publisher.description}</p>
                    </div>
                </div>
                <#if (publisher.getPublications()?size > 0)>
                    <div class="d-flex" style="flex-wrap: wrap; gap: 10px">
                        <#list publisher.getPublications() as publication>
                            <a href="/admin/publications/${publisher.id}/${publication.id}" class="card mb-3 btn"
                               style="max-width: 600px; max-height: 200px">
                                <div class="card-body d-flex" style="height: 100%">
                                    <div class="d-flex justify-content-start align-items-center"
                                         style="margin-bottom: 5px; margin-right: 10px;">
                                        <img src="${publication.postImage}" alt="logo"
                                             style="aspect-ratio: 1/1; height: 100%;">
                                    </div>
                                    <div>
                                        <h5 style="text-align: start">${publication.name}</h5>
                                        <p style="margin-bottom: 5px; text-align: start">${publication.shortDesc}</p>
                                    </div>
                                </div>
                            </a>
                        </#list>
                    </div>
                <#else>
                    <h6>Publisher not published anything yet</h6>
                </#if>
            </div>
            <hr>
        </#if>
    </div>
</main>

</body>
</html>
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
<div class="justify-content-start d-flex" style="gap: 10px; padding: 10px; flex-wrap: wrap">

    <#if subscriptions??>
        <#list subscriptions as subscription>
            <#assign publisher = subscription.publisher>
            <form method="post" action="/payment" class="card mb-3" style="max-width: 250px">
                <input type="hidden" value="${subscription.id}" name="id">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center"
                         style="margin-bottom: 5px">
                        <img src="${publisher.logoImg}" alt="logo" style="width: 100px; height: 100px;">
                        <#if subscription.dueTo?date < .now?date>
                            <button
                                    class="btn btn-outline-primary"
                                    style="height: fit-content;"> Pay
                            </button>
                        </#if>
                    </div>
                    <p style="margin: 0"><small class="text-body-secondary">${publisher.frequency}</small>
                    </p>
                    <h5 class="card-title">${publisher.name}</h5>
                    <p class="card-text" style="margin-bottom: 5px">${publisher.description}</p>
                    <p class="card-text ">
                        <small class="text-body-secondary">
                            <#if subscription.dueTo?string("yyyy-MM-dd") == "1970-01-01">
                                Not paid yet
                            <#elseif subscription.dueTo?date < .now?date>
                                expired
                            <#else>
                                ${subscription.dueTo?string("dd.MM.yyyy")}
                            </#if>
                        </small>
                    </p>
                </div>
            </form>
        </#list>
    </#if>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.5/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-k6d4wzSIapyDyv1kpU366/PK5hCdSbCRGRCMv+eplOQJWyd1fbcAu9OCUj5zNLiq"
        crossorigin="anonymous"></script>
</body>
</html>
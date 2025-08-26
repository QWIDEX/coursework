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
        <li class="list-group-item active"><a href="/admin/publishers" style="color: inherit; text-decoration: none">Publishers</a>
        </li>
        <li class="list-group-item"><a href="/admin/users" style="color: inherit; text-decoration: none">Users</a></li>
        <li class="list-group-item"><a href="/admin/customers"
                                       style="color: inherit; text-decoration: none">Customers</a></li>
        <#--        <li class="list-group-item">And a fifth one</li>-->
    </ul>
    <div class="col">
        <#if publisher??>
            <div class="d-flex justify-content-center" style="margin-bottom: 20px;">
                <div class="d-flex" style="width: 100%; max-width: 600px">
                    <img src="${publisher.logoImg}" alt="logo"
                         style="width: 100px; height: 100px; margin-right: 15px">
                    <div class="d-flex justify-content-around" style="flex-direction: column">
                        <h3>${publisher.name}</h3>
                        <p>${publisher.description}</p>
                    </div>
                </div>
            </div>
        </#if>
        <form action="/admin/publisher/new-publication/${publisherId}" method="post"
              style="display: flex; justify-content: center; flex-direction: column; align-items: center; width: 100%; height: auto; margin-bottom: 20px">
            <div style="width: 100%; max-width: 600px; display: flex; justify-content: center; flex-direction: column; align-items: center;">
                <div style="display: flex; justify-content: center; align-items: center; background-color: lightgray; max-width: 500px; height: 500px; width: 100%; margin-bottom: 5px">
                    Image
                </div>
                <label style="width: 100%; margin-bottom: 5px">
                    <input placeholder="Title" name="title" type="text" style="text-align: start; width: 100%">
                </label>
                <label style="width: 100%; margin-bottom: 5px">
                    <input type="text" name="imageUrl" placeholder="Image url">
                </label>
                <label style="width: 100%; margin-bottom: 5px">
                    <textarea rows="5" cols="30" placeholder="Short description" name="desc"></textarea>
                </label>
                <label>
                    <textarea rows="20" cols="80" placeholder="Main text" name="text"></textarea>
                </label>
                <button class="btn btn-primary" type="submit">Submit</button>
            </div>
        </form>
    </div>
</main>

</body>
</html>
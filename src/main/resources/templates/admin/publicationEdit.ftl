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

<form method="post" action="/admin/publications/edit/${publication.id}" class="row" style="width: 100%">
    <div class="col-3">
        <ul class="list-group">
            <li class="list-group-item "><a href="/admin" style="color: inherit; text-decoration: none">Recent
                    publications</a></li>
            <li class="list-group-item active"><a href="/admin/publishers" style="color: inherit; text-decoration: none">Publishers</a>
            </li>
            <li class="list-group-item"><a href="/admin/users" style="color: inherit; text-decoration: none">Users</a>
            <li class="list-group-item"><a href="/admin/customers"
                                           style="color: inherit; text-decoration: none">Customers</a></li>
        </ul>
        <#if publisher?? && publication?? >
            <div style="display: flex; justify-content: space-around; margin-top: 20px">
                <button type="submit" class="btn btn-primary">
                    Save Changes
                </button>
                <a href="/admin/publications/${publisher.id}/${publication.id}" class="btn btn-danger">Discard changes</a>
            </div>
        </#if>
    </div>
    <div class="col">
        <div style="padding: 20px">
            <#if publisher??>
                <div>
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
                    <#if publication??>
                        <div style="display: flex; justify-content: center; flex-direction: column; align-items: center; width: 100%; height: auto">
                            <div style="width: 100%; max-width: 600px; display: flex; justify-content: center; flex-direction: column; align-items: center;">
                                <label style="width: 100%">
                                    <img src="${publication.postImage}"
                                         style="height: 100%; max-height: 500px; width: 100%; max-width: 500px"
                                         alt="${publication.name}">
                                    <span style="display: block">Image url</span>
                                    <input placeholder="Image url" name="postImage" type="text"
                                           value="${publication.postImage}">
                                </label>
                                <label style="width: 100%">
                                    <span style="display: block">Title</span>
                                    <input style="text-align: start; width: 100%" name="name"
                                           value="${publication.name}"/>
                                </label>
                                <label style="width: 100%" for="desc">
                                    <span style="display: block">Description</span>
                                    <textarea name="desc" placeholder="Description" id="desc" cols="70"
                                              rows="10">${publication.shortDesc}</textarea>
                                </label>
                                <label style="width: 100%" for="text">
                                    <span style="display: block">Text</span>
                                    <textarea name="text" placeholder="Text" id="text" cols="70"
                                              rows="20">${publication.text}</textarea>
                                </label>
                            </div>
                        </div>
                    </#if>
                </div>
                <hr>
            </#if>
        </div>
    </div>
</form>

</body>
</html>
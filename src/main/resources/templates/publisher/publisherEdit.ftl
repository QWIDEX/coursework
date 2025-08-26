<!doctype html>
<html lang="en" xmlns="http://www.w3.org/1999/html">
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

<main>
    <form method="post" action="/publisher/edit/${publisher.id}" class="row" style="width: 100%">
        <div class="col-3" style="display: flex; align-items: center; flex-direction: column">
            <ul class="list-group" style="width: 100%">
                <li class="list-group-item active"><a href="/publisher" style="color: inherit; text-decoration: none">Profile</a>
                </li>
                <li class="list-group-item"><a href="/publisher/publications"
                                               style="color: inherit; text-decoration: none">Publications</a></li>
                <li class="list-group-item"><a href="/publisher/new-publication"
                                               style="color: inherit; text-decoration: none">New publication</a></li>
                <li class="list-group-item"><a href="/publisher/subscribers"
                                               style="color: inherit; text-decoration: none">Subscribers</a></li>
            </ul>
            <#if publisher??>
                <div style="display: flex; justify-content: space-around; margin-top: 20px; width: 100%">
                    <button type="submit" class="btn btn-primary">
                        Save Changes
                    </button>
                    <a href="/publisher" class="btn btn-danger">Discard changes</a>
                </div>
            </#if>
        </div>

        <div class="col">
            <div style="padding: 20px">
                <#if publisher??>
                    <div>
                        <div class="d-flex justify-content-center" style="margin-bottom: 20px;">
                            <div class="d-flex" style="width: 100%; max-width: 600px">
                                <label for="logoImg">
                                    <img src="${publisher.logoImg}" alt="logo"
                                         style="width: 100px; height: 100px; margin-right: 15px">
                                </label>
                                <div class="d-flex justify-content-around" style="flex-direction: column">
                                    <label>
                                        <span style="display: block">Logo url</span>
                                        <input type="text" name="logoImg" placeholder="Logo url" id="logoImg"
                                               value="${publisher.logoImg}">
                                    </label>
                                    <span style="display: block">Categories</span>
                                    <#if categories??>
                                        <#list categories as category>
                                            <div class="form-check">
                                                <input class="form-check-input" type="checkbox" name="category"
                                                       value="${category.name}"
                                                       <#if publisherCategories?seq_contains(category.name)>checked</#if>
                                                       id="${category.id}_${category.name}">
                                                <label class="form-check-label"
                                                       for="${category.id}_${category.name}">
                                                    ${category.name}
                                                </label>
                                            </div>
                                        </#list>
                                    </#if>
                                    <label>
                                        <span style="display: block">Posting frequency</span>
                                        <select name="frequency">
                                            <option value="Daily">Daily</option>
                                            <option value="Weekly">Weekly</option>
                                            <option value="Monthly">Monthly</option>
                                            <option value="Twice a Week">Twice a Week</option>
                                            <option value="Three Times a Week">Three Times a Week</option>
                                            <option value="Four Times a Week">Four Times a Week</option>
                                        </select>
                                    </label>
                                    <label>
                                        <span style="display: block">Subscription price</span>
                                        <input type="number" id="subscription_price" step="0.01"
                                               placeholder="Subscription price"
                                               value="${publisher.subscription_price?string}"
                                               name="subscription_price">
                                    </label>
                                    <label>
                                        <span style="display: block">Name</span>
                                        <input type="text" name="name" placeholder="Name" value="${publisher.name}">
                                    </label>
                                    <label>
                                        <span style="display: block">Description</span>
                                        <textarea name="description" cols="50"
                                                  rows="5">${publisher.description}</textarea>
                                    </label>
                                </div>
                            </div>
                        </div>
                    </div>
                    <hr>
                </#if>
            </div>
        </div>
    </form>
</main>
<script>
    window.addEventListener("load", () => {
        document.getElementById("subscription_price").value = document.getElementById("subscription_price").attributes["value"].value.toString().replace(",", ".");
    })
</script>
</body>
</html>
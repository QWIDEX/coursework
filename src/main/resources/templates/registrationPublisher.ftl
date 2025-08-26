<#import "/spring.ftl" as s>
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

<h2> Registration </h2>

<form action="/registration/publisher" method="post">

    <@s.bind "users"/>

    <label for="username">Username</label><br>
    <@s.formInput "users.username"/><br>
    <@s.showErrors "<br>"/><br>

    <label for="password">Password</label><br>
    <@s.formInput "users.password"/><br>
    <@s.showErrors "<br>"/><br>

    <label for="email">Email</label><br>
    <@s.formInput "users.email"/><br>
    <@s.showErrors "<br>"/><br>

    <@s.bind "publishers"/>
    <label for="name">Name</label><br>
    <@s.formInput "publishers.name"/><br>
    <@s.showErrors "<br>"/><br>

    <label for="description">Description</label> <br>
    <@s.formTextarea "publishers.description"  /> <br>
    <@s.showErrors "<br>"/><br>

    <label for="subscription_price">Subscription price</label><br>
    <@s.formInput "publishers.subscription_price"/><br>
    <@s.showErrors "<br>"/><br>

    <label for="frequency">Frequency</label><br>
    <@s.formInput "publishers.frequency"/><br>
    <@s.showErrors "<br>"/><br>

    <label for="logoImg">Logo url</label><br>
    <@s.formInput "publishers.logoImg"/><br>
    <@s.showErrors "<br>"/><br>

    <a href="/login"> to login </a><br>
    <a href="/registration"> to registration as user </a><br>

    <input type="submit" value="Register">

</form>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.5/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-k6d4wzSIapyDyv1kpU366/PK5hCdSbCRGRCMv+eplOQJWyd1fbcAu9OCUj5zNLiq"
        crossorigin="anonymous"></script>
</body>
</html>
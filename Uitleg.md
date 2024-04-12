# PHP
Debuggen met PHP kan een uitdaging zijn, in deze uitleg behandelen we diverse technieken.

## Foutcodes
Wil je alle foutcodes zien? Zet dit dan boven aan elke PHP-pagina. Gebruik dit echter nooit in productie!

```PHP
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);
```

## print_r / var_dump / echo?!
Hieronder enkele voorbeelden over wanneer je welke functie gebruikt.

### print_r();
Wil je weten of je formulier wel werkt? En je data geposted wordt?
```PHP
<form method="post">
  ...
</form>
<?php
    if ($_SERVER["REQUEST_METHOD" === "POST"] {
        print_r($_POST);
    }
```

### var_dump();
Wil je kijken of je verbinding met MySQL wel echt werkt?

```PHP
$host = '127.0.0.1';
$db   = 'test';
$user = 'root';
$pass = '';
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [];
$pdo = new PDO($dsn, $user, $pass, $options);

var_dump($pdo);
```

### echo "";
Doet je ```if``` statement het wel?!
```PHP
if (isset($_POST["number"]) {
    echo "Does it work?!";
} else {
    echo "It does not work...";
}
```
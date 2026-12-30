include 'pages/' . $_GET['p'];
include_once("lib/" . $_POST['p']);
require 'ok.php';
include 'pages/' . $page;

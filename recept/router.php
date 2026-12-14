<?php
// Router for PHP's local development server, not a production server.
if(PHP_SAPI!=='cli-server'){http_response_code(404);exit;}
$root=realpath(__DIR__.'/public');$path=rawurldecode(parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH));$candidate=realpath($root.$path);
if($candidate!==false&&str_starts_with($candidate,$root.DIRECTORY_SEPARATOR)&&is_file($candidate)&&!str_ends_with(strtolower($candidate),'.php'))return false;
require $root.'/index.php';

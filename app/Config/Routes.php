<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->setDefaultNamespace('App\Controllers');
$routes->setDefaultController('Home');
$routes->setDefaultMethod('index');
$routes->setTranslateURIDashes(false);
$routes->set404Override();

// Aktifkan Auto Routing (Legacy)
$routes->setAutoRoute(true);

$routes->get('/', 'Pages::index');


$routes->get('/hobby/create', 'Hobby::create');
$routes->post('/hobby/save', 'Hobby::save');
$routes->get('/hobby/edit/(:segment)', 'Hobby::edit/$1');
$routes->delete('/hobby/(:num)', 'hobby::delete/$1');
$routes->get('/hobby/(:any)', 'Hobby::detail/$1');

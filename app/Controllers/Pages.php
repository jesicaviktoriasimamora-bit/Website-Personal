<?php

namespace App\Controllers;

class Pages extends BaseController
{
    public function index()
    {

        $data = [
            'title' => 'Home | WebProgrammingJ'
        ];
        return view('pages/home', $data);
    }

    public function about()
    {
        $data = [
            'title' => 'About Me'
        ];
        return view('pages/about', $data);
    }

    public function contact()
    {
        $data = [
            'title' => 'Contact Me',
            'sosial' =>  [
                [
                    'platform' => 'WhatsApp',
                    'link' => 'https://wa.me/628126870731'
                ],
                [
                    'platform' => 'Instagram',
                    'link' => 'https://www.instagram.com/girl_jza?igsh=MTZxdDlkY3JkeW1yOA=='
                ],
                [
                    'platform' => 'TikTok',
                    'link' => 'https://www.tiktok.com/@cimoryychocolateee?_r=1&_t=ZS-921plf8zFTM'
                ]
            ]
        ];
        return view('pages/contact', $data);
    }
}

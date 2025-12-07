<?php

namespace App\Controllers;

use App\Models\HobbyModel;

class Hobby extends BaseController
{
    protected $hobbyModel;
    public function __construct()
    {
        $this->hobbyModel = new HobbyModel();
    }

    public function index()
    {
        $data = [
            'title' => 'Hobbies',
            'hobby' => $this->hobbyModel->getHobby()
        ];

        return view('hobby/index', $data);
    }

    public function detail($slug)
    {
        $data = [
            'title' => 'Detail Hobby',
            'hobby' => $this->hobbyModel->getHobby($slug)
        ];

        if (empty($data['hobby'])) {
            throw new \CodeIgniter\Exceptions\PageNotFoundException('Name Hobby ' . $slug . ' tidak ditemukan.');
        }
        return view('hobby/detail', $data);
    }

    public function create()
    {
        $data = [
            'title' => 'Form Tambah Data Hobby',
            'validation' => \Config\Services::validation()
        ];

        return view('hobby/create', $data);
    }

    public function save()
    {
        if (! $this->validate([
            'name' => [
                'rules'  => 'required|is_unique[hobby.name]',
                'errors' => [
                    'required'  => 'name wajib diisi.',
                    'is_unique' => 'name sudah terdaftar.'
                ]
            ],
            'description' => [
                'rules' => 'required|min_length[10]',
                'errors' => [
                    'required' => 'Kolom Description harus diisi.',
                    'min_length' => 'Description minimal 10 karakter.'
                ]
            ],
            'moment' => [
                'rules'  => 'max_size[moment,1024]|is_image[moment]|mime_in[moment,image/jpg,image/jpeg,image/png]',
                'errors' => [
                    'max_size' => 'Ukuran gambar terlalu besar.',
                    'is_image' => 'File harus berupa gambar.',
                    'mime_in'  => 'Format gambar tidak valid.'
                ]
            ]
        ])) {
            return redirect()->back()
                ->withInput()
                ->with('errors', $this->validator->getErrors());
        }

        // ambil gambar
        $fileMoment = $this->request->getFile('moment');
        //apakah tidak ada gambar yang diupload
        if ($fileMoment->getError() == 4) {
            $namaMoment = 'default.jpg';
        } else {

            //pindah ke public img dan nama random
            $namaMoment = $fileMoment->getRandomName();
            $fileMoment->move('img', $namaMoment);
        }

        // slug
        $slug = url_title($this->request->getVar('name'), '-', true);

        // save DB
        $this->hobbyModel->save([
            'name' => $this->request->getVar('name'),
            'slug' => $slug,
            'description' => $this->request->getVar('description'),
            'moment' => $namaMoment
        ]);

        session()->setFlashdata('pesan', 'Data berhasil ditambahkan.');
        return redirect()->to('/hobby');
    }

    public function delete($id)
    {
        // cari gambar berdasarkan id
        $hobby = $this->hobbyModel->find($id);

        //cek jika file gambar default
        if ($hobby['moment'] != 'default.jpg') {
            //hapus gambar
            unlink('img/' . $hobby['moment']);
        }


        $this->hobbyModel->delete($id);
        session()->setFlashdata('pesan', 'Data berhasil dihapus.');
        return redirect()->to('/hobby');
    }

    public function edit($slug)
    {
        $data = [
            'title' => 'Form Ubah Data Hobby',
            'validation' => \Config\Services::validation(),
            'hobby' => $this->hobbyModel->getHobby($slug)
        ];

        return view('hobby/edit', $data);
    }


    public function update($id)
    {
        $hobbyLama = $this->hobbyModel->find($id);

        $rule_name = ($hobbyLama['name'] == $this->request->getVar('name'))
            ? 'required'
            : 'required|is_unique[hobby.name]';

        $rules = [
            'name' => [
                'rules' => $rule_name,
                'errors' => [
                    'required'  => 'Name wajib diisi.',
                    'is_unique' => 'Name sudah terdaftar.'
                ]
            ],
            'description' => [
                'rules' => 'required|min_length[10]',
                'errors' => [
                    'required'   => 'Kolom Description harus diisi.',
                    'min_length' => 'Description minimal 10 karakter.'
                ]
            ],
            'moment' => [
                'rules'  => 'max_size[moment,1024]|is_image[moment]|mime_in[moment,image/jpg,image/jpeg,image/png]',
                'errors' => [
                    'max_size' => 'Ukuran gambar terlalu besar.',
                    'is_image' => 'File harus berupa gambar.',
                    'mime_in'  => 'Format gambar tidak valid.'
                ]
            ]
        ];

        if (! $this->validate($rules)) {
            return redirect()->back()
                ->withInput()
                ->with('errors', $this->validator->getErrors());
        }

        $fileMoment = $this->request->getFile('moment');

        if ($fileMoment->getError() == 4) {
            $namaMoment = $hobbyLama['moment'];
        } else {
            $namaMoment = $fileMoment->getRandomName();
            $fileMoment->move('img', $namaMoment);
            unlink('img/' . $this->request->getVar('momentLama'));
        }

        $slug = url_title($this->request->getVar('name'), '-', true);

        $this->hobbyModel->save([
            'id'          => $id,
            'name'        => $this->request->getVar('name'),
            'slug'        => $slug,
            'description' => $this->request->getVar('description'),
            'moment'      => $namaMoment
        ]);

        session()->setFlashdata('pesan', 'Data berhasil diubah.');
        return redirect()->to('/hobby');
    }
}

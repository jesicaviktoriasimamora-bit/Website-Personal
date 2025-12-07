<?php

namespace App\Models;

use CodeIgniter\Model;

class HobbyModel extends Model
{
    protected $table = 'hobby';
    protected $useTimestamps = true;
    protected $allowedFields = ['name', 'slug', 'description', 'moment'];

    public function getHobby($slug = false)
    {
        if ($slug == false) {
            return $this->findAll();
        }

        return $this->where(['slug' => $slug])->first();
    }
}

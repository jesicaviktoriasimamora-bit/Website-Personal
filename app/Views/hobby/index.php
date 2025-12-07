<?= $this->extend('layout/template'); ?>

<?= $this->section('content'); ?>
<div class="ms-5">
    <a href="/hobby/create" class="btn btn-primary mt-3">Tambah Data Hobby</a>
    <h1 class="mt-2">Daftar Hobby</h1>
    <?php if (session()->getFlashdata('pesan')) : ?>
        <div class="alert alert-info" role="alert">
            <?= session()->getFlashdata('pesan'); ?>
        </div>
    <?php endif; ?>
    <table class="table table-hover">
        <thead>
            <tr>
                <th scope="col">#</th>
                <th scope="col">Moment</th>
                <th scope="col">Name</th>
                <th scope="col">See More</th>
            </tr>
        </thead>
        <tbody>
            <?php $i = 1; ?>
            <?php foreach ($hobby as $h) : ?>
                <tr>
                    <th scope="row"><?= $i++; ?></th>
                    <td><img src="/img/<?= $h['moment']; ?>" alt="" class="moment"></td>
                    <td><?= $h['name']; ?></td>
                    <td>
                        <a href="/hobby/<?= $h['slug']; ?>" class="btn btn-success">Detail</a>
                    </td>
                </tr>
            <?php endforeach; ?>
        </tbody>
    </table>
</div>
<?= $this->endSection(); ?>
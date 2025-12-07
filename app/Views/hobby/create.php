<?= $this->extend('layout/template'); ?>

<?= $this->section('content'); ?>

<div class="container">
    <div class="row">
        <div class="col-8">
            <h2 class="my-3">Form Tambah Data Hobby</h2>
            <form action="/hobby/save" method="post" enctype="multipart/form-data">
                <?= csrf_field(); ?>

                <div class="row mb-3">
                    <label for="name" class="col-sm-2 col-form-label">
                        Name
                    </label>
                    <div class="col-sm-10">
                        <input
                            type="text"
                            class="form-control <?= session()->getFlashdata('errors') && isset(session()->getFlashdata('errors')['name']) ? 'is-invalid' : ''; ?>"
                            id="name"
                            name="name"
                            autofocus
                            value="<?= old('name'); ?>">
                        <?php if (session()->getFlashdata('errors') && isset(session()->getFlashdata('errors')['name'])) : ?>
                            <div class="invalid-feedback">
                                <?= session()->getFlashdata('errors')['name']; ?>
                            </div>
                        <?php endif; ?>
                    </div>
                </div>


                <div class="row mb-3">
                    <label for="description" class="col-sm-2 col-form-label">description</label>
                    <div class="col-sm-10">
                        <textarea
                            class="form-control <?= (session('errors.description')) ? 'is-invalid' : '' ?>"
                            id="description"
                            name="description"><?= old('description'); ?></textarea>

                        <div class="invalid-feedback">
                            <?= session('errors.description'); ?>
                        </div>
                    </div>
                </div>


                <div class="row mb-3">
                    <label for="moment" class="col-sm-2 col-form-label">
                        Moment
                    </label>
                    <div class="col-sm-2">
                        <img src="/img/default.jpg" class="img-thumbnail img-preview">
                    </div>
                    <div class="col-sm-8">
                        <div class="custom-file">
                            <input type="file" class="custom-file-input <?= session()->getFlashdata('errors') && isset(session()->getFlashdata('errors')['moment']) ? 'is-invalid' : ''; ?>" id="moment" name="moment" onchange="previewImg()">
                            <?php if (session()->getFlashdata('errors') && isset(session()->getFlashdata('errors')['moment'])) : ?>
                                <div class="invalid-feedback">
                                    <?= session()->getFlashdata('errors')['moment']; ?>
                                </div>
                            <?php endif; ?>
                            <label class="custom-file-label" for="moment"></label>
                        </div>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary">Tambah Data</button>
            </form>

        </div>
    </div>
</div>

<?= $this->endSection(); ?>
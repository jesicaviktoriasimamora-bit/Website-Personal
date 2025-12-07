<?= $this->extend('layout/template'); ?>

<?= $this->section('content'); ?>
<div class="container">
    <div class="row">
        <div class="col-8">
            <h2 class="my-3">Form Ubah Data Hobby</h2>

            <?php $errors = session('errors'); ?>



            <form action="/hobby/update/<?= $hobby['id']; ?>" method="post" enctype="multipart/form-data">
                <?= csrf_field(); ?>
                <input type="hidden" name="slug" value="<?= $hobby['slug']; ?>">
                <input type="hidden" name="momentLama" value="<?= $hobby['moment']; ?>">
                <div class="mb-3">
                    <label for="name" class="form-label">Name</label>
                    <input type="text"
                        class="form-control <?= isset($errors['name']) ? 'is-invalid' : ''; ?>"
                        name="name"
                        value="<?= old('name', $hobby['name']); ?>">

                    <div class="invalid-feedback">
                        <?= $errors['name'] ?? ''; ?>
                    </div>

                </div>

                <div class="mb-3">
                    <label for="deskripsi" class="form-label">Description</label>
                    <textarea
                        class="form-control <?= isset($errors['description']) ? 'is-invalid' : ''; ?>"
                        name="description"
                        rows="3"><?= old('description', $hobby['description']); ?></textarea>

                    <div class="invalid-feedback">
                        <?= $errors['description'] ?? ''; ?>
                    </div>

                </div>

                <div class="mb-3">
                    <label for="moment" class="form-label">Moment</label>

                    <div class="col-sm-2">
                        <img src="/img/<?= $hobby['moment']; ?>" class="img-thumbnail img-preview">
                    </div>
                    <div class="col-sm-8">
                        <div class="custom-file">
                            <input type="file" class="custom-file-input <?= session()->getFlashdata('errors') && isset(session()->getFlashdata('errors')['moment']) ? 'is-invalid' : ''; ?>" id="moment" name="moment" onchange="previewImg()">
                            <?php if (session()->getFlashdata('errors') && isset(session()->getFlashdata('errors')['moment'])) : ?>
                                <div class="invalid-feedback">
                                    <?= session()->getFlashdata('errors')['moment']; ?>
                                </div>
                            <?php endif; ?>
                            <label class="custom-file-label" for="moment"><?= $hobby['moment']; ?></label>
                        </div>
                    </div>

                </div>

                <button type="submit" class="btn btn-primary">Ubah Data</button>
            </form>
        </div>
    </div>
</div>
<?= $this->endSection(); ?>
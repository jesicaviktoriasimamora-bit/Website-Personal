<?= $this->extend('layout/template'); ?>

<?= $this->section('content'); ?>
<div class="container">
    <div class="row">
        <div class="col">
            <h2>Contact Me</h2>
            <?php foreach ($sosial as $s) : ?>
                <ul>
                    <li>
                        <a href="<?= $s['link']; ?>" target="_blank">
                            <?= $s['platform']; ?>
                        </a>
                    </li>
                </ul>
            <?php endforeach; ?>

        </div>
    </div>
</div>
<?= $this->endSection(); ?>
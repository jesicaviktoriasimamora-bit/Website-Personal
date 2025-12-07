<?= $this->extend('layout/template'); ?>
<?= $this->section('content'); ?>

<div class="container mt-5">

    <!-- Hero Section -->
    <div class="text-center mb-5">
        <h1 class="fade-in">Halo, Saya Jesica 👋</h1>
        <p class="lead fade-in">
            Seorang mahasiswi yang sedang belajar Web Development dengan PHP & CodeIgniter 4.
        </p>
    </div>

    <!-- About Preview -->
    <div class="row text-center mb-5">
        <div class="col-md-6 fade-in">
            <h4>💻 Web Development</h4>
            <p>Saya belajar membuat website menggunakan PHP dan framework CodeIgniter 4.</p>
        </div>
        <div class="col-md-6 fade-in">
            <h4>🎨 Design</h4>
            <p>Saat ini saya membuat tampilan website tentang list hobby saya yang rapi dan menarik.</p>
        </div>

    </div>

</div>

<?= $this->endSection(); ?>
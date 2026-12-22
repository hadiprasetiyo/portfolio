-- Data contoh untuk D1 lokal saja. Jangan jalankan ke --remote: konten asli diisi lewat admin.
-- Gagal kalau dijalankan dua kali (UNIQUE), sengaja, supaya tidak menimpa data yang sudah ada.

INSERT INTO profile (id, full_name, headline_en, headline_id, bio_en, bio_id, location, public_email, github_url, linkedin_url) VALUES (
  1,
  'Hadi Prasetiyo',
  'Building web apps and REST APIs, from the database to the interface.',
  'Membangun aplikasi web dan REST API, dari database sampai tampilan.',
  'I''m Hadi, a Full Stack Web Developer and Information Systems graduate from Universitas Mulawarman. I build web apps and *REST APIs* with Laravel, PHP, JavaScript, and MySQL, from database design to interfaces that are easy to use. Through the MSIB program, I have also led a team as Project Manager.',
  'Saya Hadi, Full Stack Web Developer lulusan Sistem Informasi Universitas Mulawarman. Saya membangun aplikasi web dan *REST API* dengan Laravel, PHP, JavaScript, dan MySQL, dari rancangan database sampai tampilan yang nyaman dipakai. Lewat program MSIB, saya juga pernah memimpin tim sebagai Project Manager.',
  'Cikarang, Bekasi',
  'hadiiyok01@gmail.com',
  'https://github.com/hadiprasetiyo',
  'https://www.linkedin.com/in/hadiprasetiyo'
);

INSERT INTO skills (id, name, category, sort_order) VALUES
  (1, 'HTML & CSS', 'language', 1),
  (2, 'JavaScript', 'language', 2),
  (3, 'PHP', 'language', 3),
  (4, 'Python', 'language', 4),
  (5, 'Java', 'language', 5),
  (6, 'Laravel', 'framework', 1),
  (13, 'Tailwind CSS', 'framework', 2),
  (14, 'Bootstrap', 'framework', 3),
  (11, 'React', 'framework', 4),
  (12, 'FastAPI', 'framework', 5),
  (7, 'MySQL', 'database', 1),
  (15, 'PostgreSQL', 'database', 2),
  (8, 'Git/GitHub', 'tool', 1),
  (9, 'Postman', 'tool', 2),
  (10, 'Figma', 'tool', 3),
  (16, 'Docker', 'tool', 4);

INSERT INTO experiences (kind, organization, title_en, title_id, description_en, description_id, location, started_on, ended_on, sort_order) VALUES
  ('work', 'PT Yunta Mandiri Grup', 'Mastering Full-Stack Development (MSIB Batch 6)', 'Mastering Full-Stack Development (MSIB Batch 6)',
   'Developed web app features with Laravel, PHP, JavaScript, and MySQL, and designed the database around what each app needed. Finished a case study project with the team. Graded 93 (A).',
   'Mengembangkan fitur aplikasi web dengan Laravel, PHP, JavaScript, dan MySQL, serta merancang database sesuai kebutuhan aplikasi. Menyelesaikan proyek studi kasus bersama tim. Lulus dengan nilai 93 (predikat A).',
   '', '2024-02', '2024-06', 1),
  ('work', 'Disdukcapil Kota Samarinda', 'Internship', 'Praktik Kerja Lapangan',
   'Verified civil registration documents such as birth certificates, then entered and updated the records in the information system accurately.',
   'Memverifikasi dokumen kependudukan seperti akta kelahiran, lalu menginput dan memperbarui datanya ke sistem informasi secara akurat.',
   'Samarinda', '2024-02', '2024-04', 2),
  ('work', 'PT Nurul Fikri Cipta Inovasi', 'Fullstack Web Developer (MSIB Batch 5)', 'Fullstack Web Developer (MSIB Batch 5)',
   'Built full-stack web apps and REST APIs with Laravel, PHP, JavaScript, and MySQL, tested with Postman. Finished a team final project using Git/GitHub. Graded 91 (A).',
   'Membangun aplikasi web full-stack dan REST API dengan Laravel, PHP, JavaScript, dan MySQL, lalu mengujinya dengan Postman. Proyek akhir dikerjakan bersama tim dengan Git/GitHub. Lulus dengan nilai 91 (predikat A).',
   '', '2023-08', '2023-12', 3),
  ('education', 'Universitas Mulawarman', 'Bachelor of Information Systems', 'S1 Sistem Informasi',
   'GPA 3.82 out of 4.00.',
   'IPK 3,82 dari 4,00.',
   'Samarinda', '2021-07', '2026-02', 4);

INSERT INTO certifications (name, issuer, issued_on, credential_url, sort_order) VALUES
  ('Mastering Full-Stack Development (MSIB Batch 6)', 'PT Yunta Mandiri Grup', '2024-06', NULL, 1),
  ('Fullstack Web Developer (MSIB Batch 5)', 'PT Nurul Fikri Cipta Inovasi', '2023-12', NULL, 2),
  ('Praktik Kerja Lapangan', 'Disdukcapil Kota Samarinda', '2024-04', NULL, 3),
  ('Database Programming with SQL', 'Oracle Academy', '2022-11', NULL, 4),
  ('Command Line Course', 'Progate', '2022-03', NULL, 5);

INSERT INTO projects (id, slug, title_en, title_id, summary_en, summary_id, body_en, body_id, live_url, repo_url, featured, sort_order, published_at) VALUES
  (1, 'skybarbershop',
   'SkyBarbershop', 'SkyBarbershop',
   'Online barbershop booking. Customers pick a free time slot and barber, admins run the schedule from one dashboard.',
   'Booking barbershop online. Pelanggan memilih jam dan capster yang masih kosong, admin mengatur jadwal dari satu dashboard.',
   'Without a booking system, customers only find out which slots and barbers are free once they walk in. SkyBarbershop moves that queue to the web.

## What I built

- Booking flow: the customer picks a time, then only barbers who are still free at that time are shown.
- A clash check before saving, so one barber can never be booked twice for the same slot.
- Admins open time slots per date and move each booking through pending, confirmed, done, or cancelled.
- An admin dashboard in Filament: total bookings, top services, top customers, favourite barbers, and recent activity.
- Two roles, admin and customer, handled with spatie/laravel-permission.

## Stack

Laravel 12, Filament 3, Tailwind CSS 4, and Vite.',
   'Tanpa sistem booking, pelanggan baru tahu jam dan capster mana yang kosong setelah datang ke tempat. SkyBarbershop memindahkan antrean itu ke web.

## Yang saya bangun

- Alur booking: pelanggan memilih jam, lalu hanya capster yang belum dipesan di jam itu yang ditampilkan.
- Pengecekan bentrok sebelum menyimpan, jadi satu capster tidak bisa dipesan dua kali di jam yang sama.
- Admin membuka slot jam per tanggal dan mengubah status booking: menunggu, dikonfirmasi, selesai, atau dibatalkan.
- Dashboard admin dengan Filament: total booking, layanan terlaris, pelanggan teratas, capster favorit, dan aktivitas terbaru.
- Dua peran, admin dan pengguna, diatur dengan spatie/laravel-permission.

## Teknologi

Laravel 12, Filament 3, Tailwind CSS 4, dan Vite.',
   NULL, 'https://github.com/hadiprasetiyo/skybarbershop', 1, 1, '2025-07-01T00:00:00Z'),
  (2, 'civicpulse',
   'CivicPulse', 'CivicPulse',
   'A public complaint website, the MSIB Batch 5 final project I led as Project Manager. Citizens file complaints, admins respond and export reports.',
   'Website pengaduan masyarakat, proyek akhir MSIB Batch 5 yang saya pimpin sebagai Project Manager. Warga mengirim aduan, admin menanggapi dan mengekspor laporannya.',
   'The final project of MSIB Batch 5 at PT Nurul Fikri Cipta Inovasi, built by a team of four with me as Project Manager. Besides leading the team, I also wrote code and made the most commits in the repository (130 of 159).

## Features

- Citizens sign up, file complaints, and follow the history and responses to each one.
- Admins see every complaint, respond to it, and manage user data.
- Complaint reports export to Excel and PDF.
- JSON endpoints for user and complaint data, with token based login and registration.

## My part

I set up the project skeleton and data models, built token based login and registration for the API and the admin profile page, then cleaned up routes and fixed bugs before release. I also reviewed and merged my teammates'' pull requests.',
   'Proyek akhir MSIB Batch 5 di PT Nurul Fikri Cipta Inovasi, dikerjakan berempat dengan saya sebagai Project Manager. Selain memimpin tim, saya juga ikut menulis kode dan menjadi penyumbang commit terbanyak di repositori (130 dari 159).

## Fitur

- Warga mendaftar, mengirim aduan, lalu memantau riwayat dan tanggapan atas aduannya.
- Admin melihat semua aduan, memberi tanggapan, dan mengelola data pengguna.
- Laporan aduan bisa diekspor ke Excel dan PDF.
- Endpoint JSON untuk data pengguna dan aduan, dengan login dan registrasi berbasis token.

## Bagian saya

Saya menyiapkan struktur awal proyek dan model datanya, membuat login dan registrasi lewat token API, halaman profil admin, lalu merapikan route dan memperbaiki bug menjelang rilis. Pull request dari anggota tim juga saya review dan gabungkan.',
   NULL, 'https://github.com/ValleryUniverse/CivicPulse', 1, 2, '2023-12-01T00:00:00Z'),
  (3, 'task-tracker',
   'Task Tracker', 'Task Tracker',
   'A team task app with a FastAPI REST API and a React interface. Database, backend, and frontend start with one Docker Compose command.',
   'Aplikasi tugas tim dengan REST API FastAPI dan antarmuka React. Database, backend, dan frontend jalan dengan satu perintah Docker Compose.',
   'An app for managing a team''s internal tasks, split into a REST API and a frontend.

## Features

- Create, edit, and delete tasks, with title validation.
- Filter by Todo, In Progress, and Done, with a count for each.
- Change status right from the card. The screen updates at once and rolls back if the request fails.
- A stats card fed by a summary endpoint.

## Technical notes

- REST API with FastAPI, SQLAlchemy 2, and Pydantic v2: `GET`, `POST`, `PUT`, `DELETE /tasks` and `GET /tasks/stats`.
- React 19 and Vite on the frontend, with no UI library.
- Docker Compose runs PostgreSQL 16, the backend, and the frontend. The backend only starts once the database passes its healthcheck.',
   'Aplikasi untuk mengelola tugas internal tim, dipisah menjadi REST API dan frontend.

## Fitur

- Tambah, ubah, dan hapus tugas, dengan validasi judul.
- Filter status Todo, In Progress, dan Done, lengkap dengan jumlah tiap status.
- Status bisa diganti langsung dari kartu. Tampilan langsung berubah, dan kembali seperti semula kalau request gagal.
- Kartu statistik dari endpoint ringkasan.

## Teknis

- REST API dengan FastAPI, SQLAlchemy 2, dan Pydantic v2: `GET`, `POST`, `PUT`, `DELETE /tasks` serta `GET /tasks/stats`.
- Frontend React 19 dan Vite, tanpa library UI.
- Docker Compose menjalankan PostgreSQL 16, backend, dan frontend. Backend baru menyala setelah database lolos healthcheck.',
   NULL, 'https://github.com/hadiprasetiyo/task-tracker', 0, 3, '2026-08-01T00:00:00Z'),
  (4, 'sneaksavenue',
   'SneaksAvenue', 'SneaksAvenue',
   'A catalogue of international shoe brands with an admin panel for products, prices, brands, and photos.',
   'Katalog sepatu merek internasional dengan panel admin untuk mengelola produk, harga, merek, dan foto.',
   'A catalogue of international shoe brands, built with Laravel 11.

## Features

- An admin panel to add, edit, and delete products with their photo, price, and brand.
- Photos are removed from storage along with their product, and the old photo stays when an edit does not replace it.
- Each product links to a brands table through a database relation.',
   'Katalog sepatu dari berbagai merek internasional, dibuat dengan Laravel 11.

## Fitur

- Panel admin untuk menambah, mengubah, dan menghapus produk beserta foto, harga, dan mereknya.
- Foto ikut terhapus dari penyimpanan saat produknya dihapus, dan foto lama tetap dipakai kalau tidak diganti saat edit.
- Setiap produk terhubung ke tabel merek lewat relasi database.',
   NULL, 'https://github.com/hadiprasetiyo/SneaksAvenue', 0, 4, '2024-06-01T00:00:00Z'),
  (5, 'draft-project',
   'Unpublished draft', 'Draft belum terbit',
   'This project must not appear anywhere on the public site.', 'Proyek ini tidak boleh muncul di situs publik.',
   '', '', NULL, NULL, 0, 5, NULL);

INSERT INTO project_skill (project_id, skill_id) VALUES
  (1, 3), (1, 6), (1, 13), (2, 3), (2, 6), (2, 14), (2, 7), (3, 4), (3, 2), (3, 11), (3, 12), (3, 15), (3, 16), (4, 1), (4, 3), (4, 6);

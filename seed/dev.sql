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
  NULL
);

INSERT INTO skills (id, name, category, sort_order) VALUES
  (1, 'HTML & CSS', 'language', 1),
  (2, 'JavaScript', 'language', 2),
  (3, 'PHP', 'language', 3),
  (4, 'Python', 'language', 4),
  (5, 'Java', 'language', 5),
  (6, 'Laravel', 'framework', 1),
  (7, 'MySQL', 'database', 1),
  (8, 'Git/GitHub', 'tool', 1),
  (9, 'Postman', 'tool', 2),
  (10, 'Figma', 'tool', 3);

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
  (1, 'inventory-reconciliation',
   'Inventory reconciliation for a retail chain', 'Rekonsiliasi stok untuk jaringan ritel',
   'Cut stock reconciliation from two days to forty minutes by moving counts to a shared database.',
   'Rekonsiliasi stok dari dua hari jadi empat puluh menit dengan memindahkan hitungan ke database bersama.',
   '## Problem

Each store counted stock in its own spreadsheet. Head office merged them by hand every month, and the numbers never matched.

## What I built

- A Laravel app where stores submit counts directly
- Indexed reporting queries instead of a nightly batch job
- A mismatch view that shows only the items that need a recount

## Result

The monthly report went from **two days** to **forty minutes**.

<script>alert("raw html harus di-escape")</script>',
   '## Masalah

Setiap toko menghitung stok di spreadsheet masing-masing. Kantor pusat menggabungkannya manual setiap bulan, dan angkanya tidak pernah cocok.

## Yang saya bangun

- Aplikasi Laravel tempat toko mengirim hitungan langsung
- Query laporan berindeks, menggantikan batch job malam
- Tampilan selisih yang hanya menunjukkan barang yang perlu dihitung ulang

## Hasil

Laporan bulanan dari **dua hari** jadi **empat puluh menit**.',
   NULL, 'https://github.com/hadiprasetiyo/sample-inventory', 1, 1, '2025-08-01T00:00:00Z'),
  (2, 'room-booking',
   'Room booking for four faculties', 'Peminjaman ruangan untuk empat fakultas',
   'Replaced a shared spreadsheet that double-booked rooms every week.',
   'Menggantikan spreadsheet bersama yang membuat ruangan terpesan ganda setiap minggu.',
   'A booking tool with a database constraint that makes double booking impossible, not just unlikely. [Try a bad link](javascript:alert(1)).',
   'Aplikasi peminjaman dengan constraint database yang membuat pesanan ganda mustahil, bukan sekadar jarang terjadi.',
   'https://example.com', NULL, 0, 2, '2024-12-15T00:00:00Z'),
  (3, 'draft-project',
   'Unpublished draft', 'Draft belum terbit',
   'This project must not appear anywhere on the public site.', 'Proyek ini tidak boleh muncul di situs publik.',
   '', '', NULL, NULL, 0, 3, NULL);

INSERT INTO project_skill (project_id, skill_id) VALUES
  (1, 3), (1, 6), (1, 7), (2, 2), (2, 7), (2, 1);

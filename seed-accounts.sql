-- Studio contact details and sign-in accounts.
-- Passwords are stored as plain text because login compares them directly.

UPDATE contacts SET
  label = 'Riverside Studio',
  address = '14 Riverside Drive, Westlands, Nairobi',
  phone = '+254 711 440 218',
  email = 'studio@alluringdecors.co.ke',
  map_url = 'https://maps.google.com/?q=Riverside+Drive+Westlands+Nairobi',
  is_primary = 1,
  is_active = 1
WHERE contact_id = 1;

UPDATE site_settings SET
  email = 'studio@alluringdecors.co.ke',
  phone = '+254 711 440 218',
  support_email = 'desk@alluringdecors.co.ke'
WHERE setting_id = 1;

UPDATE users SET username = 'admin', password = 'GoldDesk2026', email = 'studio@alluringdecors.co.ke', full_name = 'Amina Hassan', phone = '+254 711 440 218', address = '14 Riverside Drive, Westlands, Nairobi', role = 'admin', is_active = 1 WHERE user_id = 1;
UPDATE users SET username = 'nora.kimani', password = 'Lavington26', email = 'nora.kimani@mail.co.ke', full_name = 'Nora Kimani', phone = '+254 722 180 441', address = 'Lavington, Nairobi', role = 'client', is_active = 1 WHERE user_id = 2;
UPDATE users SET username = 'j.muthoni', password = 'Kilimani26', email = 'joseph.muthoni@mail.co.ke', full_name = 'Joseph Muthoni', phone = '+254 733 220 118', address = 'Kilimani, Nairobi', role = 'client', is_active = 1 WHERE user_id = 3;
UPDATE users SET username = 'a.odhiambo', password = 'Runda26', email = 'asha.odhiambo@mail.co.ke', full_name = 'Asha Odhiambo', phone = '+254 701 334 902', address = 'Runda, Nairobi', role = 'client', is_active = 1 WHERE user_id = 4;
UPDATE users SET username = 'h.akinyi', password = 'Nyali26', email = 'halima.akinyi@mail.co.ke', full_name = 'Halima Akinyi', phone = '+254 740 556 221', address = 'Nyali, Mombasa', role = 'client', is_active = 1 WHERE user_id = 5;
UPDATE users SET username = 'b.chege', password = 'Westlands26', email = 'ben.chege@mail.co.ke', full_name = 'Ben Chege', phone = '+254 715 667 330', address = 'Westlands, Nairobi', role = 'client', is_active = 1 WHERE user_id = 6;
UPDATE users SET username = 'f.wambui', password = 'Thika26', email = 'faith.wambui@mail.co.ke', full_name = 'Faith Wambui', phone = '+254 726 778 441', address = 'Thika Road, Nairobi', role = 'client', is_active = 1 WHERE user_id = 7;
UPDATE users SET username = 'd.omondi', password = 'Kisumu26', email = 'daniel.omondi@mail.co.ke', full_name = 'Daniel Omondi', phone = '+254 737 889 552', address = 'Kisumu', role = 'client', is_active = 1 WHERE user_id = 8;
UPDATE users SET username = 'l.atieno', password = 'Karen26', email = 'lillian.atieno@mail.co.ke', full_name = 'Lillian Atieno', phone = '+254 748 990 663', address = 'Karen, Nairobi', role = 'client', is_active = 1 WHERE user_id = 9;
UPDATE users SET username = 'p.kamau', password = 'Parklands26', email = 'paul.kamau@mail.co.ke', full_name = 'Paul Kamau', phone = '+254 759 101 774', address = 'Parklands, Nairobi', role = 'client', is_active = 1 WHERE user_id = 10;
UPDATE users SET username = 'm.jepkorir', password = 'Nakuru26', email = 'miriam.jepkorir@mail.co.ke', full_name = 'Miriam Jepkorir', phone = '+254 768 212 885', address = 'Nakuru', role = 'client', is_active = 1 WHERE user_id = 11;
UPDATE users SET username = 's.gitonga', password = 'Eldoret26', email = 'samuel.gitonga@mail.co.ke', full_name = 'Samuel Gitonga', phone = '+254 779 323 996', address = 'Eldoret', role = 'client', is_active = 1 WHERE user_id = 12;
UPDATE users SET username = 'northline', password = 'Northline26', email = 'desk@northline.co.ke', full_name = 'Northline Labs', phone = '+254 20 389 1100', address = 'Upper Hill, Nairobi', role = 'client', is_active = 1 WHERE user_id = 13;
UPDATE users SET username = 'housetides', password = 'Tides26', email = 'stay@housetides.co.ke', full_name = 'House of Tides', phone = '+254 41 220 3344', address = 'Nyali, Mombasa', role = 'client', is_active = 1 WHERE user_id = 14;
UPDATE users SET username = 'supperclub', password = 'Supper26', email = 'book@supperclubwest.co.ke', full_name = 'Supper Club West', phone = '+254 711 555 908', address = 'Westlands, Nairobi', role = 'client', is_active = 1 WHERE user_id = 15;

UPDATE service_requests r
JOIN users u ON r.user_id = u.user_id
SET r.client_name = u.full_name,
    r.client_email = u.email,
    r.client_phone = u.phone;

UPDATE feedbacks f
JOIN users u ON f.user_id = u.user_id
SET f.name = u.full_name,
    f.email = u.email
WHERE f.user_id IS NOT NULL;

UPDATE feedbacks SET name = 'Neema Otieno', email = 'neema.otieno@mail.co.ke' WHERE feedback_id = 3;
UPDATE feedbacks SET name = 'Chris Adeyemi', email = 'chris.adeyemi@mail.co.ke' WHERE feedback_id = 5;
UPDATE feedbacks SET name = 'Grace Njeri', email = 'grace.njeri@mail.co.ke' WHERE feedback_id = 7;
UPDATE feedbacks SET name = 'Robert Kiptoo', email = 'robert.kiptoo@mail.co.ke' WHERE feedback_id = 11;
UPDATE feedbacks SET name = 'Amina Said', email = 'amina.said@mail.co.ke' WHERE feedback_id = 17;

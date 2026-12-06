-- Refresh public catalog copy and photographs.
-- Keeps ids, prices, accounts, and payments.

UPDATE heroes SET
  title = 'A Room Composed, Not Decorated.',
  subtitle = 'Quiet luxury for the way you actually live.',
  body_text = 'Alluring Decors plans each room as one composition: light, joinery, and furniture chosen together. Bring the brief and we return a space that feels settled from the first evening.',
  background_image = 'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=1920&q=80',
  primary_button = 'Start a brief',
  secondary_button = 'See the rooms'
WHERE hero_id = 4;

UPDATE heroes SET
  title = 'Workrooms with a Clear Line.',
  subtitle = 'Studios, offices, and halls drawn to one standard.',
  body_text = 'From a Kilimani studio to a full floor in Upper Hill, we set the plan, the materials, and the lighting before anyone lifts a tool. The room should still hold its shape after opening week.',
  background_image = 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=1920&q=80',
  primary_button = 'Review the work',
  secondary_button = 'Ask for a fee'
WHERE hero_id = 5;

UPDATE heroes SET
  title = 'Finish That Stays Calm.',
  subtitle = 'Materials chosen to last past the first season.',
  body_text = 'Stone, timber, and cloth are specified to wear evenly, then installed by the same crew that drew the plan. A year on, the room should still look considered.',
  background_image = 'https://images.unsplash.com/photo-1616594039964-ae9021a400a0?auto=format&fit=crop&w=1920&q=80',
  primary_button = 'Browse services',
  secondary_button = 'About the studio'
WHERE hero_id = 6;

UPDATE domains SET
  description = 'Living rooms, kitchens, bedrooms, and gardens planned as one house, so the rooms agree with each other.',
  icon_url = 'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?auto=format&fit=crop&w=900&q=80'
WHERE domain_id = 1;

UPDATE domains SET
  description = 'Floors for firms that need a clear reception, quiet rooms, and desks that can be rearranged without a second fit-out.',
  icon_url = 'https://images.unsplash.com/photo-1497366412874-3415097a27e7?auto=format&fit=crop&w=900&q=80'
WHERE domain_id = 2;

UPDATE domains SET
  description = 'Halls dressed for weddings, seminars, and dinners. Seating, light, and a backdrop that can be struck overnight.',
  icon_url = 'https://images.unsplash.com/photo-1519167758481-83f550bb49b3?auto=format&fit=crop&w=900&q=80'
WHERE domain_id = 3;

UPDATE domains SET
  description = 'Dining rooms, bars, and the pass between kitchen and table. The layout comes first, then the materials guests touch.',
  icon_url = 'https://images.unsplash.com/photo-1559339352-11d035aa65de?auto=format&fit=crop&w=900&q=80'
WHERE domain_id = 4;

UPDATE projects SET
  title = 'Westlands Penthouse Refit',
  short_description = 'A full floor rewritten in stone, oak, and a quieter plan.',
  full_description = 'The penthouse was opened into one long room facing the city, then closed again only where sleep and work needed a door. Custom oak, a stone hearth, and concealed lighting replaced the previous fit-out.',
  client_name = 'A private household',
  location = 'Westlands, Nairobi',
  thumbnail_url = 'https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 1;

UPDATE projects SET
  title = 'Upper Hill Studio Floor',
  short_description = 'An open floor broken into rooms a growing firm can use.',
  full_description = 'A leased floor in Upper Hill was replanned as desks, two phone rooms, and a board table that does not need a separate suite. Glass screens carry the firm name without a reception desk the size of a lobby.',
  client_name = 'Northline Labs',
  location = 'Upper Hill, Nairobi',
  thumbnail_url = 'https://images.unsplash.com/photo-1524758631624-e2822e304c36?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 2;

UPDATE projects SET
  title = 'Karen Courtyard House',
  short_description = 'A family house with a long table and a shaded court.',
  full_description = 'The brief was a house that could take muddy shoes and Sunday lunch. Storage is built into the walls, the court is shaded, and the palette stays warm without turning the rooms brown.',
  client_name = 'The Achieng Household',
  location = 'Karen, Nairobi',
  thumbnail_url = 'https://images.unsplash.com/photo-1560185007-cde436f6a4d0?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 3;

UPDATE projects SET
  title = 'Nyali House Lobby',
  short_description = 'A small hotel lobby in limewash, brass, and local timber.',
  full_description = 'The lobby, lounge, and desk were redrawn for a short-stay house near the coast. Limewash walls, brass lamps, and timber from the coast replace a generic hotel scheme.',
  client_name = 'House of Tides',
  location = 'Nyali, Mombasa',
  thumbnail_url = 'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 4;

UPDATE projects SET
  title = 'Westlands Supper Room',
  short_description = 'A dining room with a short menu wall and an evening terrace.',
  full_description = 'Banquette seating, a visible pass, and a terrace that stays open after dusk. The room is planned for two sittings without feeling like a canteen.',
  client_name = 'Supper Club West',
  location = 'Westlands, Nairobi',
  thumbnail_url = 'https://images.unsplash.com/photo-1466978913421-dad2ebd01d17?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 5;

UPDATE projects SET
  title = 'Runda Five-House Court',
  short_description = 'Five villas sharing a pool court, each with its own interior.',
  full_description = 'The compound shares a pool and a gate, but each villa keeps a different timber and stone key so the houses are not copies of one show home.',
  client_name = 'Runda Court Ltd',
  location = 'Runda, Nairobi',
  thumbnail_url = 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 6;

UPDATE projects SET
  title = 'CBD Clinic Rooms',
  short_description = 'Waiting and consult rooms finished to read as calm.',
  full_description = 'A city clinic was replanned for shorter walks, washable surfaces, and a waiting room that does not feel like a corridor. Signage is set into the wall rather than stuck on afterwards.',
  client_name = 'Lavington Practice',
  location = 'Nairobi CBD',
  thumbnail_url = 'https://images.unsplash.com/photo-1538108149393-fbbd81895907?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 7;

UPDATE projects SET
  title = 'Naivasha Weekend House',
  short_description = 'A lake house opened to the view, with a long verandah.',
  full_description = 'The plan turns the main room toward the water and keeps the kitchen small and exact. A verandah takes the afternoon, and the bedrooms stay simple.',
  client_name = 'A private client',
  location = 'Lake Naivasha',
  thumbnail_url = 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 8;

UPDATE projects SET
  title = 'Kilimani Work Loft',
  short_description = 'Desks, phone rooms, and one long table for a shared studio.',
  full_description = 'A Kilimani loft is being fitted as a shared studio: quiet desks, two call rooms, and a table long enough for a critique. Amenities stay plain so the rent can stay reasonable.',
  client_name = 'Kilimani Atelier',
  location = 'Kilimani, Nairobi',
  thumbnail_url = 'https://images.unsplash.com/photo-1527192491265-7e15c55b1ed2?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 9;

UPDATE projects SET
  title = 'Old Town House Repair',
  short_description = 'A coral-stone house kept, then fitted for present-day living.',
  full_description = 'Original openings and stair are kept. Wiring, water, and a modest kitchen are brought up to date without lining the rooms in new plaster that hides the stone.',
  client_name = 'Old Town Trust',
  location = 'Mombasa Old Town',
  thumbnail_url = 'https://images.unsplash.com/photo-1564013799919-ab600027ffc6?auto=format&fit=crop&w=900&q=80'
WHERE project_id = 10;

UPDATE services SET name = 'Joined Furniture and Glass', description = 'Cabinets, shelves, and glass pieces drawn for the room they sit in, not bought as a matching set.', image_url = 'https://images.unsplash.com/photo-1567016432779-094069958ea5?auto=format&fit=crop&w=800&q=80' WHERE service_id = 1;
UPDATE services SET name = 'Kitchen Planning', description = 'A working kitchen: storage, a clear run of counter, and a finish that can take daily use.', image_url = 'https://images.unsplash.com/photo-1556911220-bff31c812dba?auto=format&fit=crop&w=800&q=80' WHERE service_id = 2;
UPDATE services SET name = 'Floors and Layout', description = 'Timber, tile, or a quieter sheet floor, set out so the joints follow the room.', image_url = 'https://images.unsplash.com/photo-1581858726788-75bc0f6a952d?auto=format&fit=crop&w=800&q=80' WHERE service_id = 3;
UPDATE services SET name = 'Light Studies', description = 'Ambient, task, and a few accents, placed so the room does not depend on one downlight grid.', image_url = 'https://images.unsplash.com/photo-1524484485831-a92ffc0de03f?auto=format&fit=crop&w=800&q=80' WHERE service_id = 4;
UPDATE services SET name = 'Window Dressing', description = 'Shades and sheers sized to the opening, for privacy in the day and a dark room at night.', image_url = 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=800&q=80' WHERE service_id = 5;
UPDATE services SET name = 'Palette and Paint', description = 'A short palette for walls, joinery, and metal, tested in the actual daylight of the room.', image_url = 'https://images.unsplash.com/photo-1615529328331-f8917597711f?auto=format&fit=crop&w=800&q=80' WHERE service_id = 6;
UPDATE services SET name = 'Curtain Work', description = 'Cloth, heading, and a track or pole specified together, then hung to the floor line.', image_url = 'https://images.unsplash.com/photo-1615874959474-d609969a20ed?auto=format&fit=crop&w=800&q=80' WHERE service_id = 7;
UPDATE services SET name = 'Plan Changes', description = 'Walls moved only where the plan gains a real room, with the structure checked before demolition.', image_url = 'https://images.unsplash.com/photo-1600585152220-90363fe7e115?auto=format&fit=crop&w=800&q=80' WHERE service_id = 8;
UPDATE services SET name = 'Indoor Planting', description = 'A few plants placed where they will live, with pots that belong to the room.', image_url = 'https://images.unsplash.com/photo-1485955900006-10f4d324d411?auto=format&fit=crop&w=800&q=80' WHERE service_id = 9;
UPDATE services SET name = 'Seating Plans', description = 'Sofas and chairs set for conversation, not lined up against the longest wall.', image_url = 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=800&q=80' WHERE service_id = 10;
UPDATE services SET name = 'Desks and Glass Screens', description = 'Workstations and glass partitions for a floor that still needs private calls.', image_url = 'https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=800&q=80' WHERE service_id = 11;
UPDATE services SET name = 'Office Floors', description = 'A floor finish that can take trolleys and daily traffic without looking institutional.', image_url = 'https://images.unsplash.com/photo-1497215728101-856f4ea42174?auto=format&fit=crop&w=800&q=80' WHERE service_id = 12;
UPDATE services SET name = 'Desk Lighting', description = 'Light at the desk and a softer wash for the room, so screens stay readable after dusk.', image_url = 'https://images.unsplash.com/photo-1600880292203-757bb62b4baf?auto=format&fit=crop&w=800&q=80' WHERE service_id = 13;
UPDATE services SET name = 'Office Shades', description = 'Shades that cut glare on monitors and still leave the street visible.', image_url = 'https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=800&q=80' WHERE service_id = 14;
UPDATE services SET name = 'Firm Palettes', description = 'A restrained set of colours tied to the firm, used on walls, felt, and signage.', image_url = 'https://images.unsplash.com/photo-1571624436279-b272aff752b5?auto=format&fit=crop&w=800&q=80' WHERE service_id = 15;
UPDATE services SET name = 'Hall Furniture', description = 'Tables, cloth, and a few decorative pieces that can be reset between events.', image_url = 'https://images.unsplash.com/photo-1478146896981-b80fe463b330?auto=format&fit=crop&w=800&q=80' WHERE service_id = 16;
UPDATE services SET name = 'Hall Lighting', description = 'Light for speeches, dinner, and dancing, on separate circuits so the room can change in a minute.', image_url = 'https://images.unsplash.com/photo-1519741497674-611481863552?auto=format&fit=crop&w=800&q=80' WHERE service_id = 17;
UPDATE services SET name = 'Stage and Cloth', description = 'A backdrop and a low stage that photograph cleanly and pack down after the night.', image_url = 'https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?auto=format&fit=crop&w=800&q=80' WHERE service_id = 18;
UPDATE services SET name = 'Guest Seating', description = 'A seating plan that keeps aisles clear and puts the hosts where guests can find them.', image_url = 'https://images.unsplash.com/photo-1464366400600-7168b8af9bc3?auto=format&fit=crop&w=800&q=80' WHERE service_id = 19;
UPDATE services SET name = 'Dining Furniture', description = 'Chairs and tables specified for a service, not for a showroom photograph.', image_url = 'https://images.unsplash.com/photo-1550966871-3ed3cdb5ed0c?auto=format&fit=crop&w=800&q=80' WHERE service_id = 20;
UPDATE services SET name = 'Service Kitchen', description = 'A line, a pass, and storage placed for the way the kitchen actually runs.', image_url = 'https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=800&q=80' WHERE service_id = 21;
UPDATE services SET name = 'Table Layout', description = 'Covers planned so the room fills without blocking the pass or the door.', image_url = 'https://images.unsplash.com/photo-1424847651672-bf20a4b0982b?auto=format&fit=crop&w=800&q=80' WHERE service_id = 22;
UPDATE services SET name = 'Dining Light', description = 'Light low enough for dinner and bright enough for the pass during service.', image_url = 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?auto=format&fit=crop&w=800&q=80' WHERE service_id = 23;
UPDATE services SET name = 'Bar and Pass', description = 'A bar and a service counter that read as part of the room, not a later addition.', image_url = 'https://images.unsplash.com/photo-1470337458703-46ad1756a187?auto=format&fit=crop&w=800&q=80' WHERE service_id = 24;

UPDATE service_models SET name = 'Brass chandelier', description = 'A single brass chandelier for a long table.', image_url = 'https://images.unsplash.com/photo-1543198126-a8ad8e47fb22?auto=format&fit=crop&w=600&q=80' WHERE model_id = 1;
UPDATE service_models SET name = 'Recessed LED', description = 'A hidden LED strip in a ceiling slot.', image_url = 'https://images.unsplash.com/photo-1565814329452-e1efa11c5b89?auto=format&fit=crop&w=600&q=80' WHERE model_id = 2;

UPDATE content_sections SET title = 'Why the studio', content = 'The studio has spent five years fitting houses, offices, halls, and dining rooms in Kenya. We start from how the room is used, then choose a short list of materials and stay with them through installation. Fees are stated before work begins, and one person stays on the job from the first visit to handover.' WHERE section_key = 'home_center';
UPDATE content_sections SET title = 'The studio', content = 'Alluring Decors plans and fits interiors for private houses and small commercial rooms. The work ranges from a single kitchen to a full floor. Each job is drawn, priced, and built by the same team, so the finished room matches the drawing.' WHERE section_key = 'about_us';
UPDATE content_sections SET title = 'What we aim for', content = 'Rooms that feel specific to the people in them, and that still look right after the furniture has been lived with. We would rather be known for a few careful jobs than for a style that can be copied from a photograph.' WHERE section_key = 'our_vision';
UPDATE content_sections SET title = 'How we take a job', content = 'Listen, draw, price, then build. We do not start demolition on a mood and a handshake. The proposal names the rooms, the fee, and the weeks, and we keep to that unless you ask for a change in writing.' WHERE section_key = 'our_mission';
UPDATE content_sections SET title = 'The way of working', content = 'The first meeting is on site when we can manage it. We measure, note what should stay, and only then produce a plan. Samples are viewed in the room, not only under studio light.' WHERE section_key = 'our_approach';
UPDATE content_sections SET title = 'What can be commissioned', content = 'Planning, furniture, colour, light, planting, and the running of the job. A commission can be one room or several domains at once. The fee follows the area and the model you choose, and it is confirmed before we order.' WHERE section_key = 'services_overview';

UPDATE site_settings SET tagline = 'Rooms planned, then built.' WHERE setting_id = 1;

UPDATE faqs SET question = 'Which rooms can the studio take on?', answer = 'Houses, offices, halls, and dining rooms. A job can be one kitchen or a whole floor. We plan, specify furniture and light, and stay through installation.' WHERE faq_id = 1;
UPDATE faqs SET question = 'How many weeks should we allow?', answer = 'A single room is often two to four weeks on site. A house is commonly eight to twelve. A full office floor can run longer. The proposal names the weeks before you commit.' WHERE faq_id = 2;
UPDATE faqs SET question = 'Is there a minimum fee?', answer = 'Smaller rooms often begin around KES 500,000. Larger commercial floors can pass KES 10 million. We say what the fee covers, and we do not add a new line without a written change.' WHERE faq_id = 3;
UPDATE faqs SET question = 'Can existing furniture stay?', answer = 'Yes. We list what is worth keeping, what should be repaired, and what should go. Keeping good pieces is usually the better room, and it lowers the fee.' WHERE faq_id = 4;
UPDATE faqs SET question = 'What happens between the first visit and handover?', answer = 'A site visit, a drawn concept, a priced plan, then the build, then a walk-through. You see samples before they are ordered, and you have one person to call.' WHERE faq_id = 5;
UPDATE faqs SET question = 'Do you obtain permits for a commercial fit-out?', answer = 'For offices, halls, and dining rooms we prepare the drawings the county asks for and follow them through. We have done this in Nairobi, Mombasa, and Nakuru.' WHERE faq_id = 6;
UPDATE faqs SET question = 'How is the fee paid?', answer = 'Bank transfer, M-Pesa, card, or cash. A typical split is 30 percent to begin, 40 percent when work starts on site, and 30 percent at handover.' WHERE faq_id = 7;
UPDATE faqs SET question = 'Can the first meeting be on a call?', answer = 'Yes. We can work from photographs, a measured plan, and a video walk-through when you are outside Nairobi. Samples can still be sent.' WHERE faq_id = 8;
UPDATE faqs SET question = 'What should we expect that other firms skip?', answer = 'One person owns the job from the first visit to the last snag. Materials are named, not described as similar to. The weeks in the proposal are the weeks we schedule.' WHERE faq_id = 9;
UPDATE faqs SET question = 'Is there cover after we move in?', answer = 'Workmanship and the materials we supplied carry one year. Small adjustments in the first weeks are part of the handover, not a new invoice.' WHERE faq_id = 10;
UPDATE faqs SET question = 'Do you travel outside Nairobi?', answer = 'Yes. Mombasa, Kisumu, Nakuru, Naivasha, and Eldoret are regular. Travel is named in the fee so it is not a surprise later.' WHERE faq_id = 11;
UPDATE faqs SET question = 'How do we begin?', answer = 'Write or call for a first visit. There is no fee for that conversation. If the brief suits the studio, you receive a proposal with rooms, a fee, and a start week.' WHERE faq_id = 12;
UPDATE faqs SET question = 'Can the specification be quieter on materials?', answer = 'Yes. We can specify timber from known mills, LED fittings, and low-odour paint. Planting and cross-ventilation are part of the same conversation, not an add-on brochure.' WHERE faq_id = 13;
UPDATE faqs SET question = 'What if the brief changes on site?', answer = 'We price the change and the extra days, and we wait for a yes in writing. The original rooms continue while that is settled.' WHERE faq_id = 14;
UPDATE faqs SET question = 'Will we see the room before it is built?', answer = 'For most jobs, yes: a set of views and a simple walk-through, enough to judge proportion and light. We do not treat the drawing as a substitute for samples.' WHERE faq_id = 15;

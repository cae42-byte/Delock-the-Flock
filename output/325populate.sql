/* CS 325 - Fall 2026
   Carla Esparza, Kathleen Quinn, Brynna Robbins
   325populate.sql: example rows for the Delock the Flock database
   last modified: 2026-12-11 */

/* & shows up in some text, so turn off SQL*Plus substitution */
set define off

/* delete current rows: child tables first, then the parents they reference */

delete from sighting;
delete from employee;
delete from audit_log;
delete from camera_query;
delete from query_plate;
delete from query;
delete from client_phone;
delete from client_email;
delete from organization_client;
delete from individual_client;
delete from client_flock;
delete from jurisdiction;
delete from subscription;
delete from tier;
delete from plate_scan;
delete from camera;
delete from location;
delete from law_agency_phone;
delete from law_enforcement_agency;

/* insert rows: parent tables first, then the child tables that reference them */

prompt inserting rows into law_enforcement_agency
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0241', 'Costa Mesa Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0247', 'Irvine Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0263', 'Tustin Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0282', 'Indio Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0288', 'Riverside County Sheriff''s Office', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0280', 'Eastvale Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0238', 'Brea Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0259', 'Placentia Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0257', 'Orange County Sheriff''s Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0262', 'Stanton Public Safety Services Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0265', 'Westminster Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0281', 'Hemet Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0278', 'Corona Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0279', 'Desert Hot Springs Police Department', 'CA');
insert into law_enforcement_agency (agency_num, agency_name, agency_state)
values ('A0286', 'Palm Springs Police Department', 'CA');

prompt inserting rows into law_agency_phone
insert into law_agency_phone (agency_num, agency_phone)
values ('A0241', '760-555-0100');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0247', '951-555-0101');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0263', '951-555-0102');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0282', '760-555-0103');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0288', '951-555-0104');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0280', '760-555-0105');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0238', '760-555-0106');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0259', '714-555-0107');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0257', '714-555-0108');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0262', '949-555-0109');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0265', '949-555-0110');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0281', '760-555-0111');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0278', '760-555-0112');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0279', '714-555-0113');
insert into law_agency_phone (agency_num, agency_phone)
values ('A0286', '949-555-0114');

prompt inserting rows into location
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L001', 'Humboldt County', 'Eureka', 'CA', 3568.0);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L002', 'Humboldt County', 'McKinleyville', 'CA', 3568.0);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L003', 'Humboldt County', 'Unincorporated', 'CA', 3568.0);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L004', 'Humboldt County', 'Westhaven-Moonstone', 'CA', 3568.0);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L005', 'Humboldt County', 'Willow Creek', 'CA', 3568.0);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L006', 'Orange County', 'Costa Mesa', 'CA', 792.9);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L007', 'Orange County', 'Garden Grove', 'CA', 792.9);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L008', 'Orange County', 'Irvine', 'CA', 792.9);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L009', 'Orange County', 'Newport Beach', 'CA', 792.9);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L010', 'Orange County', 'Tustin', 'CA', 792.9);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L011', 'Riverside County', 'Moreno Valley', 'CA', 7209.3);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L012', 'Riverside County', 'Palm Desert', 'CA', 7209.3);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L013', 'Riverside County', 'Rancho Mirage', 'CA', 7209.3);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L014', 'Riverside County', 'Riverside', 'CA', 7209.3);
insert into location (loc_id, county_name, city_name, state, land_area)
values ('L015', 'Riverside County', 'Unincorporated', 'CA', 7209.3);

prompt inserting rows into camera
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('14104300426', 40.797967, -124.14495, 'Flock Safety', null, null, null, 'traffic', to_date('2025-05-04', 'YYYY-MM-DD'), 'active', null, 'L001');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('14250413867', 40.956114, -124.111586, 'Flock Safety', null, null, null, 'traffic', to_date('2025-06-13', 'YYYY-MM-DD'), 'active', null, 'L002');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('12894247747', 40.786233, -124.114771, 'Flock Safety', null, null, null, null, to_date('2026-02-19', 'YYYY-MM-DD'), 'active', null, 'L003');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('14106280902', 41.03204, -124.110903, 'Flock Safety', null, '330', null, 'traffic', to_date('2026-09-09', 'YYYY-MM-DD'), 'removed', null, 'L004');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13984753601', 40.938606, -123.628351, 'Flock Safety', null, null, null, 'traffic', to_date('2024-02-06', 'YYYY-MM-DD'), 'active', null, 'L005');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13403243661', 33.631022, -117.925289, 'Flock Safety', 'Costa Mesa Police Department', null, null, 'traffic', to_date('2024-05-29', 'YYYY-MM-DD'), 'active', 'A0241', 'L006');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13451834378', 33.777754, -118.010974, 'Flock Safety', null, null, null, null, to_date('2026-04-30', 'YYYY-MM-DD'), 'active', null, 'L007');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('12611255902', 33.648271, -117.745081, 'Flock Safety', 'Irvine Police Department', null, null, 'traffic', to_date('2026-09-07', 'YYYY-MM-DD'), 'active', 'A0247', 'L008');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('14084919501', 33.615834, -117.900817, 'Flock Safety', null, null, null, 'traffic', to_date('2024-09-14', 'YYYY-MM-DD'), 'active', null, 'L009');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('14021377001', 33.592414, -117.865278, 'Flock Safety', null, null, null, 'traffic', to_date('2024-11-18', 'YYYY-MM-DD'), 'active', null, 'L009');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13040459678', 33.6985, -117.826688, 'Motorola Solutions', null, null, null, 'traffic', to_date('2026-06-17', 'YYYY-MM-DD'), 'active', null, 'L010');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13040459680', 33.696267, -117.828361, 'Motorola Solutions', 'Tustin Police Department', null, null, 'traffic', to_date('2025-03-13', 'YYYY-MM-DD'), 'active', 'A0263', 'L010');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13040459660', 33.700356, -117.831023, 'Motorola Solutions', 'Tustin Police Department', null, null, 'traffic', to_date('2024-10-09', 'YYYY-MM-DD'), 'active', 'A0263', 'L010');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13153923929', 33.909934, -117.209066, 'Flock Safety', null, null, null, null, to_date('2026-05-05', 'YYYY-MM-DD'), 'active', null, 'L011');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13409885564', 33.89122, -117.206055, 'Flock Safety', null, null, null, null, to_date('2024-09-22', 'YYYY-MM-DD'), 'active', null, 'L011');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13148569035', 33.721673, -116.391178, 'Flock Safety', null, null, null, null, to_date('2025-02-27', 'YYYY-MM-DD'), 'removed', null, 'L012');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('14020539801', 33.717933, -116.38311, 'Flock Safety', null, null, null, 'traffic', to_date('2025-10-27', 'YYYY-MM-DD'), 'active', null, 'L012');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('13352149901', 33.774595, -116.449345, 'Flock Safety', null, null, null, 'traffic', to_date('2025-07-22', 'YYYY-MM-DD'), 'active', null, 'L013');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('12464835546', 33.94619, -117.392504, 'Flock Safety', null, null, null, 'traffic', to_date('2024-03-29', 'YYYY-MM-DD'), 'active', null, 'L014');
insert into camera (map_node_num, latitude, longitude, manufacturer, operator, direction, mount, zone, date_mapped, record_status, agency_num, loc_id)
values ('12981355677', 33.53362, -117.055621, 'Flock Safety', null, null, null, null, to_date('2024-01-29', 'YYYY-MM-DD'), 'active', null, 'L015');

prompt inserting rows into plate_scan
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000001', '8JDM498', to_date('2025-07-30 01:54', 'YYYY-MM-DD HH24:MI'), 'Ford', 'black', 'https://example.com/scans/R0000001.jpg', 'verified', 'other', '12894247747', 'A0241');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000002', '6ZGW224', to_date('2024-06-21 21:33', 'YYYY-MM-DD HH24:MI'), 'Nissan', 'white', 'https://example.com/scans/R0000002.jpg', 'pending', 'speeding', '12894247747', 'A0241');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000003', '4VFS512', to_date('2024-06-19 17:56', 'YYYY-MM-DD HH24:MI'), 'Chevrolet', 'black', 'https://example.com/scans/R0000003.jpg', 'pending', 'other', '13148569035', 'A0262');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000004', '5YVW593', to_date('2026-05-15 06:08', 'YYYY-MM-DD HH24:MI'), 'Honda', 'red', 'https://example.com/scans/R0000004.jpg', 'verified', 'theft', '14021377001', 'A0247');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000005', '9ZDE377', to_date('2024-06-07 15:47', 'YYYY-MM-DD HH24:MI'), 'Tesla', 'black', 'https://example.com/scans/R0000005.jpg', 'pending', 'other', '13040459680', 'A0263');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000006', '5VMZ417', to_date('2025-07-02 08:35', 'YYYY-MM-DD HH24:MI'), 'Toyota', 'red', 'https://example.com/scans/R0000006.jpg', 'pending', 'speeding', '13040459660', 'A0263');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000007', '9PTF632', to_date('2025-05-30 03:19', 'YYYY-MM-DD HH24:MI'), 'Tesla', 'gray', 'https://example.com/scans/R0000007.jpg', 'pending', 'immigration', '13409885564', 'A0278');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000008', '8XWZ215', to_date('2024-09-17 02:56', 'YYYY-MM-DD HH24:MI'), 'Toyota', 'black', 'https://example.com/scans/R0000008.jpg', 'disputed', 'other', '14104300426', 'A0257');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000009', '8LSG113', to_date('2025-12-01 04:45', 'YYYY-MM-DD HH24:MI'), 'Ford', 'red', 'https://example.com/scans/R0000009.jpg', 'verified', 'theft', '14021377001', 'A0282');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000010', '1ZXG486', to_date('2026-02-19 08:38', 'YYYY-MM-DD HH24:MI'), 'Ford', 'black', 'https://example.com/scans/R0000010.jpg', 'pending', 'immigration', '12894247747', 'A0262');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000011', '3DWS168', to_date('2026-09-16 06:03', 'YYYY-MM-DD HH24:MI'), 'Subaru', 'blue', 'https://example.com/scans/R0000011.jpg', 'verified', 'speeding', '14084919501', 'A0263');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000012', '2NXZ295', to_date('2024-11-14 07:19', 'YYYY-MM-DD HH24:MI'), 'Nissan', 'white', 'https://example.com/scans/R0000012.jpg', 'verified', 'speeding', '12464835546', 'A0288');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000013', '6AEE497', to_date('2026-07-25 17:58', 'YYYY-MM-DD HH24:MI'), 'Tesla', 'red', 'https://example.com/scans/R0000013.jpg', 'pending', 'speeding', '13040459678', 'A0259');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000014', '4TLH914', to_date('2024-07-23 15:10', 'YYYY-MM-DD HH24:MI'), 'Chevrolet', 'blue', 'https://example.com/scans/R0000014.jpg', 'pending', 'theft', '14250413867', 'A0262');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000015', '6TUH901', to_date('2024-09-29 01:49', 'YYYY-MM-DD HH24:MI'), 'Ford', 'red', 'https://example.com/scans/R0000015.jpg', 'pending', 'immigration', '13040459678', 'A0263');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000016', '1HDA995', to_date('2025-10-22 15:11', 'YYYY-MM-DD HH24:MI'), 'Nissan', 'silver', 'https://example.com/scans/R0000016.jpg', 'verified', 'speeding', '12894247747', 'A0280');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000017', '1LVS870', to_date('2026-06-08 04:45', 'YYYY-MM-DD HH24:MI'), 'Subaru', 'silver', 'https://example.com/scans/R0000017.jpg', 'verified', 'speeding', '13148569035', 'A0247');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000018', '1MAE860', to_date('2026-07-02 09:27', 'YYYY-MM-DD HH24:MI'), 'Honda', 'silver', 'https://example.com/scans/R0000018.jpg', 'verified', 'immigration', '12464835546', 'A0247');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000019', '1PAH938', to_date('2026-02-19 23:26', 'YYYY-MM-DD HH24:MI'), 'Honda', 'gray', 'https://example.com/scans/R0000019.jpg', 'disputed', 'theft', '12981355677', 'A0282');
insert into plate_scan (record_num, license_plate, scan_time, vehicle_make, vehicle_color, image_link, verification_status, record_type, map_node_num, agency_num)
values ('R0000020', '3HCU255', to_date('2024-06-23 21:38', 'YYYY-MM-DD HH24:MI'), 'Ford', 'black', 'https://example.com/scans/R0000020.jpg', 'verified', 'speeding', '13040459660', 'A0263');

/* tier only has 4 rows: its check constraint allows exactly 4 tiers
   (f, 1, 2, 3), so it is a small lookup table */
prompt inserting rows into tier
insert into tier (tier_name, monthly_price, query_scope, max_jurisdiction)
values ('f', 0.0, 'own plate', 1);
insert into tier (tier_name, monthly_price, query_scope, max_jurisdiction)
values ('1', 4.99, 'own plate', 1);
insert into tier (tier_name, monthly_price, query_scope, max_jurisdiction)
values ('2', 14.99, 'flagged', 3);
insert into tier (tier_name, monthly_price, query_scope, max_jurisdiction)
values ('3', 49.99, 'full database', 10);

prompt inserting rows into subscription
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S001', to_date('2024-03-18', 'YYYY-MM-DD'), to_date('2025-03-18', 'YYYY-MM-DD'), null, '1');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S002', to_date('2025-08-30', 'YYYY-MM-DD'), to_date('2026-08-30', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S003', to_date('2025-01-31', 'YYYY-MM-DD'), to_date('2026-01-31', 'YYYY-MM-DD'), null, '1');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S004', to_date('2024-08-11', 'YYYY-MM-DD'), to_date('2025-08-11', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S005', to_date('2024-06-12', 'YYYY-MM-DD'), to_date('2025-06-12', 'YYYY-MM-DD'), to_date('2025-06-12', 'YYYY-MM-DD'), '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S006', to_date('2024-05-13', 'YYYY-MM-DD'), to_date('2025-05-13', 'YYYY-MM-DD'), null, '1');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S007', to_date('2026-06-16', 'YYYY-MM-DD'), to_date('2027-06-16', 'YYYY-MM-DD'), null, '1');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S008', to_date('2024-11-25', 'YYYY-MM-DD'), to_date('2025-11-25', 'YYYY-MM-DD'), null, '1');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S009', to_date('2026-05-23', 'YYYY-MM-DD'), to_date('2027-05-23', 'YYYY-MM-DD'), null, 'f');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S010', to_date('2024-04-06', 'YYYY-MM-DD'), to_date('2025-04-06', 'YYYY-MM-DD'), null, '1');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S011', to_date('2024-03-10', 'YYYY-MM-DD'), to_date('2025-03-10', 'YYYY-MM-DD'), null, 'f');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S012', to_date('2024-12-31', 'YYYY-MM-DD'), to_date('2025-12-31', 'YYYY-MM-DD'), null, 'f');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S013', to_date('2026-08-23', 'YYYY-MM-DD'), to_date('2027-08-23', 'YYYY-MM-DD'), null, 'f');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S014', to_date('2025-04-05', 'YYYY-MM-DD'), to_date('2026-04-05', 'YYYY-MM-DD'), null, 'f');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S015', to_date('2025-12-01', 'YYYY-MM-DD'), to_date('2026-12-01', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S016', to_date('2025-12-19', 'YYYY-MM-DD'), to_date('2026-12-19', 'YYYY-MM-DD'), null, '3');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S017', to_date('2025-09-06', 'YYYY-MM-DD'), to_date('2026-09-06', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S018', to_date('2026-05-17', 'YYYY-MM-DD'), to_date('2027-05-17', 'YYYY-MM-DD'), null, '3');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S019', to_date('2024-11-21', 'YYYY-MM-DD'), to_date('2025-11-21', 'YYYY-MM-DD'), null, '3');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S020', to_date('2024-02-21', 'YYYY-MM-DD'), to_date('2025-02-20', 'YYYY-MM-DD'), null, '3');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S021', to_date('2024-05-29', 'YYYY-MM-DD'), to_date('2025-05-29', 'YYYY-MM-DD'), null, '3');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S022', to_date('2026-08-14', 'YYYY-MM-DD'), to_date('2027-08-14', 'YYYY-MM-DD'), to_date('2027-08-14', 'YYYY-MM-DD'), '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S023', to_date('2024-04-12', 'YYYY-MM-DD'), to_date('2025-04-12', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S024', to_date('2025-12-21', 'YYYY-MM-DD'), to_date('2026-12-21', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S025', to_date('2025-03-25', 'YYYY-MM-DD'), to_date('2026-03-25', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S026', to_date('2026-09-15', 'YYYY-MM-DD'), to_date('2027-09-15', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S027', to_date('2026-08-07', 'YYYY-MM-DD'), to_date('2027-08-07', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S028', to_date('2024-04-28', 'YYYY-MM-DD'), to_date('2025-04-28', 'YYYY-MM-DD'), null, '2');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S029', to_date('2024-01-13', 'YYYY-MM-DD'), to_date('2025-01-12', 'YYYY-MM-DD'), null, '3');
insert into subscription (sub_num, start_date, renewal_date, end_date, tier_name)
values ('S030', to_date('2025-01-10', 'YYYY-MM-DD'), to_date('2026-01-10', 'YYYY-MM-DD'), null, '3');

prompt inserting rows into jurisdiction
insert into jurisdiction (sub_num, jurisdiction)
values ('S001', 'Orange County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S002', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S002', 'Fresno County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S002', 'Glenn County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S003', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S004', 'Orange County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S005', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S005', 'Sonoma County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S005', 'Merced County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S006', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S007', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S008', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S009', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S010', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S011', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S012', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S013', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S014', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S015', 'Orange County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S015', 'Madera County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S015', 'Alameda County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S016', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S016', 'Lake County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S016', 'Tuolumne County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S016', 'Imperial County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S017', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S017', 'Del Norte County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S018', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S018', 'Alameda County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S018', 'Tulare County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S018', 'Butte County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S019', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S019', 'Mono County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S019', 'Solano County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S019', 'San Mateo County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S020', 'Orange County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S021', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S021', 'Alameda County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S021', 'Lake County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S022', 'Humboldt County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S022', 'Colusa County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S022', 'Tuolumne County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S023', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S023', 'Los Angeles County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S024', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S024', 'Kings County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S025', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S025', 'San Francisco County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S025', 'Sonoma County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S026', 'Orange County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S026', 'Mendocino County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S026', 'San Bernardino County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S027', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S027', 'Mariposa County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S027', 'Kings County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S028', 'Riverside County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S029', 'Orange County');
insert into jurisdiction (sub_num, jurisdiction)
values ('S030', 'Orange County');

prompt inserting rows into client_flock
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C001', to_date('2024-03-18', 'YYYY-MM-DD'), 'individual', 'anag47', 'O5204508', 'Y', 'S001');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C002', to_date('2025-08-30', 'YYYY-MM-DD'), 'individual', 'marcusb54', 'S8876443', 'N', 'S002');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C003', to_date('2025-01-31', 'YYYY-MM-DD'), 'individual', 'jennat25', 'G7369401', 'Y', 'S003');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C004', to_date('2024-08-11', 'YYYY-MM-DD'), 'individual', 'diegof76', 'Q2887511', 'N', 'S004');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C005', to_date('2024-06-12', 'YYYY-MM-DD'), 'individual', 'kaylam57', 'C7480675', 'N', 'S005');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C006', to_date('2024-05-13', 'YYYY-MM-DD'), 'individual', 'omarh37', 'P5524763', 'Y', 'S006');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C007', to_date('2026-06-16', 'YYYY-MM-DD'), 'individual', 'lilyc20', 'L4495236', 'Y', 'S007');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C008', to_date('2024-11-25', 'YYYY-MM-DD'), 'individual', 'ethanp50', 'D4409189', 'Y', 'S008');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C009', to_date('2026-05-23', 'YYYY-MM-DD'), 'individual', 'valeriac90', 'G9234554', 'Y', 'S009');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C010', to_date('2024-04-06', 'YYYY-MM-DD'), 'individual', 'noahr34', 'B9849404', 'Y', 'S010');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C011', to_date('2024-03-10', 'YYYY-MM-DD'), 'individual', 'chloey37', 'J3713023', 'Y', 'S011');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C012', to_date('2024-12-31', 'YYYY-MM-DD'), 'individual', 'isaacs49', 'K5162620', 'Y', 'S012');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C013', to_date('2026-08-23', 'YYYY-MM-DD'), 'individual', 'miat76', 'M7275066', 'Y', 'S013');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C014', to_date('2025-04-05', 'YYYY-MM-DD'), 'individual', 'rafaeln55', 'B8725787', 'Y', 'S014');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C015', to_date('2025-12-01', 'YYYY-MM-DD'), 'individual', 'tessah64', 'S2933331', 'Y', 'S015');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C016', to_date('2025-12-19', 'YYYY-MM-DD'), 'organization', 'eff_org', 'I8625312', 'N', 'S016');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C017', to_date('2025-09-06', 'YYYY-MM-DD'), 'organization', 'aonc_org', 'H3958700', 'Y', 'S017');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C018', to_date('2026-05-17', 'YYYY-MM-DD'), 'organization', 'aosc_org', 'X4404893', 'N', 'S018');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C019', to_date('2024-11-21', 'YYYY-MM-DD'), 'organization', 'c_org', 'P7258527', 'N', 'S019');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C020', to_date('2024-02-21', 'YYYY-MM-DD'), 'organization', 'voo_org', 'R5990268', 'Y', 'S020');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C021', to_date('2024-05-29', 'YYYY-MM-DD'), 'organization', 'lco_org', 'N6761937', 'N', 'S021');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C022', to_date('2026-08-14', 'YYYY-MM-DD'), 'organization', 'tds_org', 'F8813171', 'N', 'S022');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C023', to_date('2024-04-12', 'YYYY-MM-DD'), 'organization', 'tp_org', 'D8766148', 'N', 'S023');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C024', to_date('2025-12-21', 'YYYY-MM-DD'), 'organization', 'lat_org', 'E5762269', 'N', 'S024');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C025', to_date('2025-03-25', 'YYYY-MM-DD'), 'organization', 'tm_org', 'I5397251', 'N', 'S025');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C026', to_date('2026-09-15', 'YYYY-MM-DD'), 'organization', '4m_org', 'E4333824', 'N', 'S026');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C027', to_date('2026-08-07', 'YYYY-MM-DD'), 'organization', 'stop_org', 'M8080721', 'Y', 'S027');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C028', to_date('2024-04-28', 'YYYY-MM-DD'), 'organization', 'bcfj_org', 'Z8411251', 'Y', 'S028');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C029', to_date('2024-01-13', 'YYYY-MM-DD'), 'organization', 'ocpd_org', 'T9295479', 'N', 'S029');
insert into client_flock (client_id, date_joined, client_type, username, drivers_license, free_trial_used, sub_num)
values ('C030', to_date('2025-01-10', 'YYYY-MM-DD'), 'organization', 'rcpd_org', 'I9613031', 'N', 'S030');

prompt inserting rows into individual_client
insert into individual_client (client_id, first_name, last_name)
values ('C001', 'Ana', 'Gomez');
insert into individual_client (client_id, first_name, last_name)
values ('C002', 'Marcus', 'Bennett');
insert into individual_client (client_id, first_name, last_name)
values ('C003', 'Jenna', 'Tran');
insert into individual_client (client_id, first_name, last_name)
values ('C004', 'Diego', 'Flores');
insert into individual_client (client_id, first_name, last_name)
values ('C005', 'Kayla', 'Morgan');
insert into individual_client (client_id, first_name, last_name)
values ('C006', 'Omar', 'Haddad');
insert into individual_client (client_id, first_name, last_name)
values ('C007', 'Lily', 'Chen');
insert into individual_client (client_id, first_name, last_name)
values ('C008', 'Ethan', 'Price');
insert into individual_client (client_id, first_name, last_name)
values ('C009', 'Valeria', 'Castillo');
insert into individual_client (client_id, first_name, last_name)
values ('C010', 'Noah', 'Rivera');
insert into individual_client (client_id, first_name, last_name)
values ('C011', 'Chloe', 'Young');
insert into individual_client (client_id, first_name, last_name)
values ('C012', 'Isaac', 'Silva');
insert into individual_client (client_id, first_name, last_name)
values ('C013', 'Mia', 'Torres');
insert into individual_client (client_id, first_name, last_name)
values ('C014', 'Rafael', 'Navarro');
insert into individual_client (client_id, first_name, last_name)
values ('C015', 'Tessa', 'Hughes');

/* organization names are real groups used for realism only;
   all subscription and client details are fictional */
prompt inserting rows into organization_client
insert into organization_client (client_id, org_name)
values ('C016', 'Electronic Frontier Foundation');
insert into organization_client (client_id, org_name)
values ('C017', 'ACLU of Northern California');
insert into organization_client (client_id, org_name)
values ('C018', 'ACLU of Southern California');
insert into organization_client (client_id, org_name)
values ('C019', 'CalMatters');
insert into organization_client (client_id, org_name)
values ('C020', 'Voice of OC');
insert into organization_client (client_id, org_name)
values ('C021', 'Lost Coast Outpost');
insert into organization_client (client_id, org_name)
values ('C022', 'The Desert Sun');
insert into organization_client (client_id, org_name)
values ('C023', 'The Press-Enterprise');
insert into organization_client (client_id, org_name)
values ('C024', 'Los Angeles Times');
insert into organization_client (client_id, org_name)
values ('C025', 'The Markup');
insert into organization_client (client_id, org_name)
values ('C026', '404 Media');
insert into organization_client (client_id, org_name)
values ('C027', 'Surveillance Technology Oversight Project');
insert into organization_client (client_id, org_name)
values ('C028', 'Brennan Center for Justice');
insert into organization_client (client_id, org_name)
values ('C029', 'Orange County Public Defender');
insert into organization_client (client_id, org_name)
values ('C030', 'Riverside County Public Defender');

prompt inserting rows into client_email
insert into client_email (client_id, client_email)
values ('C001', 'ana.gomez@example.com');
insert into client_email (client_id, client_email)
values ('C001', 'anag47@example.net');
insert into client_email (client_id, client_email)
values ('C002', 'marcus.bennett@example.com');
insert into client_email (client_id, client_email)
values ('C002', 'marcusb54@example.net');
insert into client_email (client_id, client_email)
values ('C003', 'jenna.tran@example.com');
insert into client_email (client_id, client_email)
values ('C003', 'jennat25@example.net');
insert into client_email (client_id, client_email)
values ('C004', 'diego.flores@example.com');
insert into client_email (client_id, client_email)
values ('C004', 'diegof76@example.net');
insert into client_email (client_id, client_email)
values ('C005', 'kayla.morgan@example.com');
insert into client_email (client_id, client_email)
values ('C005', 'kaylam57@example.net');
insert into client_email (client_id, client_email)
values ('C006', 'omar.haddad@example.com');
insert into client_email (client_id, client_email)
values ('C007', 'lily.chen@example.com');
insert into client_email (client_id, client_email)
values ('C008', 'ethan.price@example.com');
insert into client_email (client_id, client_email)
values ('C009', 'valeria.castillo@example.com');
insert into client_email (client_id, client_email)
values ('C010', 'noah.rivera@example.com');
insert into client_email (client_id, client_email)
values ('C011', 'chloe.young@example.com');
insert into client_email (client_id, client_email)
values ('C012', 'isaac.silva@example.com');
insert into client_email (client_id, client_email)
values ('C013', 'mia.torres@example.com');
insert into client_email (client_id, client_email)
values ('C014', 'rafael.navarro@example.com');
insert into client_email (client_id, client_email)
values ('C015', 'tessa.hughes@example.com');
insert into client_email (client_id, client_email)
values ('C016', 'eff_org@example.org');
insert into client_email (client_id, client_email)
values ('C017', 'aonc_org@example.org');
insert into client_email (client_id, client_email)
values ('C018', 'aosc_org@example.org');
insert into client_email (client_id, client_email)
values ('C019', 'c_org@example.org');
insert into client_email (client_id, client_email)
values ('C020', 'voo_org@example.org');
insert into client_email (client_id, client_email)
values ('C021', 'lco_org@example.org');
insert into client_email (client_id, client_email)
values ('C022', 'tds_org@example.org');
insert into client_email (client_id, client_email)
values ('C023', 'tp_org@example.org');
insert into client_email (client_id, client_email)
values ('C024', 'lat_org@example.org');
insert into client_email (client_id, client_email)
values ('C025', 'tm_org@example.org');
insert into client_email (client_id, client_email)
values ('C026', '4m_org@example.org');
insert into client_email (client_id, client_email)
values ('C027', 'stop_org@example.org');
insert into client_email (client_id, client_email)
values ('C028', 'bcfj_org@example.org');
insert into client_email (client_id, client_email)
values ('C029', 'ocpd_org@example.org');
insert into client_email (client_id, client_email)
values ('C030', 'rcpd_org@example.org');

prompt inserting rows into client_phone
insert into client_phone (client_id, client_phone)
values ('C001', '949-555-0115');
insert into client_phone (client_id, client_phone)
values ('C002', '760-555-0116');
insert into client_phone (client_id, client_phone)
values ('C003', '760-555-0117');
insert into client_phone (client_id, client_phone)
values ('C004', '714-555-0118');
insert into client_phone (client_id, client_phone)
values ('C005', '707-555-0119');
insert into client_phone (client_id, client_phone)
values ('C006', '951-555-0120');
insert into client_phone (client_id, client_phone)
values ('C007', '951-555-0121');
insert into client_phone (client_id, client_phone)
values ('C008', '951-555-0122');
insert into client_phone (client_id, client_phone)
values ('C009', '951-555-0123');
insert into client_phone (client_id, client_phone)
values ('C010', '951-555-0124');
insert into client_phone (client_id, client_phone)
values ('C011', '760-555-0125');
insert into client_phone (client_id, client_phone)
values ('C012', '760-555-0126');
insert into client_phone (client_id, client_phone)
values ('C013', '760-555-0127');
insert into client_phone (client_id, client_phone)
values ('C014', '760-555-0128');
insert into client_phone (client_id, client_phone)
values ('C015', '951-555-0129');
insert into client_phone (client_id, client_phone)
values ('C016', '760-555-0130');
insert into client_phone (client_id, client_phone)
values ('C017', '707-555-0131');
insert into client_phone (client_id, client_phone)
values ('C018', '707-555-0132');
insert into client_phone (client_id, client_phone)
values ('C019', '951-555-0133');
insert into client_phone (client_id, client_phone)
values ('C020', '949-555-0134');
insert into client_phone (client_id, client_phone)
values ('C021', '951-555-0135');
insert into client_phone (client_id, client_phone)
values ('C022', '949-555-0136');
insert into client_phone (client_id, client_phone)
values ('C023', '760-555-0137');
insert into client_phone (client_id, client_phone)
values ('C024', '707-555-0138');
insert into client_phone (client_id, client_phone)
values ('C025', '951-555-0139');
insert into client_phone (client_id, client_phone)
values ('C026', '707-555-0140');
insert into client_phone (client_id, client_phone)
values ('C027', '707-555-0141');
insert into client_phone (client_id, client_phone)
values ('C028', '760-555-0142');
insert into client_phone (client_id, client_phone)
values ('C029', '714-555-0143');
insert into client_phone (client_id, client_phone)
values ('C030', '760-555-0144');

/* stated_reason, query_time and case_number come from real Flock
   audit logs; officer and personal names were removed */
prompt inserting rows into query
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000001', to_date('2024-07-18 06:49', 'YYYY-MM-DD HH24:MI'), 'alert check', 'pc 187 dhs pd', null, 'statewide', 'verified', 'C024');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000002', to_date('2025-03-08 02:18', 'YYYY-MM-DD HH24:MI'), 'plate lookup', 'Child predator', null, 'national', 'pending', 'C026');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000003', to_date('2025-03-30 23:01', 'YYYY-MM-DD HH24:MI'), 'alert check', 'Stonegarden', null, 'national', 'verified', 'C002');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000004', to_date('2025-09-18 05:38', 'YYYY-MM-DD HH24:MI'), 'plate lookup', 'Dhs attempt murder', null, 'national', 'disputed', 'C024');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000005', to_date('2025-05-13 18:11', 'YYYY-MM-DD HH24:MI'), 'plate lookup', 'Home Deport ORC', 'Colma PD C25-0509-02', 'national', 'verified', 'C004');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000006', to_date('2025-05-14 01:44', 'YYYY-MM-DD HH24:MI'), 'plate lookup', 'stonegarden', null, 'national', 'verified', 'C011');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000007', to_date('2024-06-04 22:38', 'YYYY-MM-DD HH24:MI'), 'bulk export', 'STONEGARDEN', null, 'national', 'verified', 'C003');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000008', to_date('2024-07-13 05:28', 'YYYY-MM-DD HH24:MI'), 'alert check', 'DHS 187 - No File', null, 'national', 'pending', 'C005');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000009', to_date('2025-04-23 19:00', 'YYYY-MM-DD HH24:MI'), 'plate lookup', 'stonegarden interdiction log 192', null, 'national', 'verified', 'C015');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000010', to_date('2022-05-05 18:45', 'YYYY-MM-DD HH24:MI'), 'alert check', 'FBI Guardian 822876_LA', null, 'local', 'pending', 'C014');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000011', to_date('2025-03-20 18:57', 'YYYY-MM-DD HH24:MI'), 'alert check', 'inv', 'dhs 487 gun sus veh', 'national', 'verified', 'C011');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000012', to_date('2024-07-13 05:03', 'YYYY-MM-DD HH24:MI'), 'plate lookup', 'DHS Homicide', null, 'national', 'verified', 'C014');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000013', to_date('2025-04-18 08:01', 'YYYY-MM-DD HH24:MI'), 'plate lookup', 'amber alert veh AOD to DHS', '#o25108002', 'national', 'pending', 'C013');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000014', to_date('2025-04-23 03:47', 'YYYY-MM-DD HH24:MI'), 'bulk export', 'ICE case', null, 'national', 'pending', 'C018');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000015', to_date('2025-06-03 18:08', 'YYYY-MM-DD HH24:MI'), 'alert check', 'guardian invest', 'rfi 919', 'national', 'verified', 'C019');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000016', to_date('2025-02-03 00:51', 'YYYY-MM-DD HH24:MI'), 'alert check', 'Immigration Protest', null, 'local', 'verified', 'C012');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000017', to_date('2025-04-29 17:40', 'YYYY-MM-DD HH24:MI'), 'plate lookup', 'Guardian Invest.', 'rfi 788', 'national', 'verified', 'C023');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000018', to_date('2025-04-29 19:57', 'YYYY-MM-DD HH24:MI'), 'bulk export', '207 DHS', null, 'national', 'verified', 'C020');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000019', to_date('2025-04-18 06:51', 'YYYY-MM-DD HH24:MI'), 'plate lookup', 'DHS amber alert', null, 'national', 'verified', 'C015');
insert into query (query_num, query_time, query_type, stated_reason, case_number, search_scope, record_status, client_id)
values ('Q0000020', to_date('2025-03-30 21:55', 'YYYY-MM-DD HH24:MI'), 'alert check', 'Cbp', null, 'national', 'pending', 'C004');

prompt inserting rows into query_plate
insert into query_plate (record_num, query_num)
values ('R0000002', 'Q0000004');
insert into query_plate (record_num, query_num)
values ('R0000004', 'Q0000004');
insert into query_plate (record_num, query_num)
values ('R0000004', 'Q0000018');
insert into query_plate (record_num, query_num)
values ('R0000005', 'Q0000006');
insert into query_plate (record_num, query_num)
values ('R0000006', 'Q0000010');
insert into query_plate (record_num, query_num)
values ('R0000007', 'Q0000018');
insert into query_plate (record_num, query_num)
values ('R0000008', 'Q0000009');
insert into query_plate (record_num, query_num)
values ('R0000010', 'Q0000003');
insert into query_plate (record_num, query_num)
values ('R0000010', 'Q0000005');
insert into query_plate (record_num, query_num)
values ('R0000010', 'Q0000011');
insert into query_plate (record_num, query_num)
values ('R0000012', 'Q0000004');
insert into query_plate (record_num, query_num)
values ('R0000012', 'Q0000007');
insert into query_plate (record_num, query_num)
values ('R0000013', 'Q0000006');
insert into query_plate (record_num, query_num)
values ('R0000014', 'Q0000003');
insert into query_plate (record_num, query_num)
values ('R0000015', 'Q0000006');
insert into query_plate (record_num, query_num)
values ('R0000015', 'Q0000019');
insert into query_plate (record_num, query_num)
values ('R0000016', 'Q0000001');
insert into query_plate (record_num, query_num)
values ('R0000017', 'Q0000010');
insert into query_plate (record_num, query_num)
values ('R0000020', 'Q0000014');
insert into query_plate (record_num, query_num)
values ('R0000020', 'Q0000019');

prompt inserting rows into camera_query
insert into camera_query (map_node_num, query_num)
values ('12464835546', 'Q0000002');
insert into camera_query (map_node_num, query_num)
values ('12464835546', 'Q0000006');
insert into camera_query (map_node_num, query_num)
values ('12464835546', 'Q0000017');
insert into camera_query (map_node_num, query_num)
values ('12894247747', 'Q0000020');
insert into camera_query (map_node_num, query_num)
values ('13040459660', 'Q0000013');
insert into camera_query (map_node_num, query_num)
values ('13040459678', 'Q0000010');
insert into camera_query (map_node_num, query_num)
values ('13148569035', 'Q0000001');
insert into camera_query (map_node_num, query_num)
values ('13148569035', 'Q0000019');
insert into camera_query (map_node_num, query_num)
values ('13153923929', 'Q0000009');
insert into camera_query (map_node_num, query_num)
values ('13352149901', 'Q0000003');
insert into camera_query (map_node_num, query_num)
values ('13352149901', 'Q0000011');
insert into camera_query (map_node_num, query_num)
values ('13352149901', 'Q0000018');
insert into camera_query (map_node_num, query_num)
values ('13451834378', 'Q0000005');
insert into camera_query (map_node_num, query_num)
values ('13451834378', 'Q0000017');
insert into camera_query (map_node_num, query_num)
values ('14020539801', 'Q0000006');
insert into camera_query (map_node_num, query_num)
values ('14020539801', 'Q0000018');
insert into camera_query (map_node_num, query_num)
values ('14020539801', 'Q0000019');
insert into camera_query (map_node_num, query_num)
values ('14021377001', 'Q0000017');
insert into camera_query (map_node_num, query_num)
values ('14106280902', 'Q0000002');
insert into camera_query (map_node_num, query_num)
values ('14250413867', 'Q0000017');

prompt inserting rows into audit_log
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000001', 'search', to_date('2022-05-05 18:45', 'YYYY-MM-DD HH24:MI'), 'alert check by C014', 'Q0000010');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000002', 'export', to_date('2022-05-05 18:48', 'YYYY-MM-DD HH24:MI'), 'results exported by C014', 'Q0000010');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000003', 'search', to_date('2024-06-04 22:38', 'YYYY-MM-DD HH24:MI'), 'bulk export by C003', 'Q0000007');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000004', 'search', to_date('2024-07-13 05:03', 'YYYY-MM-DD HH24:MI'), 'plate lookup by C014', 'Q0000012');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000005', 'search', to_date('2024-07-13 05:28', 'YYYY-MM-DD HH24:MI'), 'alert check by C005', 'Q0000008');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000006', 'search', to_date('2024-07-18 06:49', 'YYYY-MM-DD HH24:MI'), 'alert check by C024', 'Q0000001');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000007', 'export', to_date('2024-07-18 06:52', 'YYYY-MM-DD HH24:MI'), 'results exported by C024', 'Q0000001');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000008', 'search', to_date('2025-02-03 00:51', 'YYYY-MM-DD HH24:MI'), 'alert check by C012', 'Q0000016');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000009', 'search', to_date('2025-03-08 02:18', 'YYYY-MM-DD HH24:MI'), 'plate lookup by C026', 'Q0000002');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000010', 'search', to_date('2025-03-20 18:57', 'YYYY-MM-DD HH24:MI'), 'alert check by C011', 'Q0000011');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000011', 'search', to_date('2025-03-30 21:55', 'YYYY-MM-DD HH24:MI'), 'alert check by C004', 'Q0000020');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000012', 'search', to_date('2025-03-30 23:01', 'YYYY-MM-DD HH24:MI'), 'alert check by C002', 'Q0000003');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000013', 'search', to_date('2025-04-18 06:51', 'YYYY-MM-DD HH24:MI'), 'plate lookup by C015', 'Q0000019');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000014', 'export', to_date('2025-04-18 06:54', 'YYYY-MM-DD HH24:MI'), 'results exported by C015', 'Q0000019');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000015', 'search', to_date('2025-04-18 08:01', 'YYYY-MM-DD HH24:MI'), 'plate lookup by C013', 'Q0000013');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000016', 'export', to_date('2025-04-18 08:04', 'YYYY-MM-DD HH24:MI'), 'results exported by C013', 'Q0000013');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000017', 'search', to_date('2025-04-23 03:47', 'YYYY-MM-DD HH24:MI'), 'bulk export by C018', 'Q0000014');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000018', 'search', to_date('2025-04-23 19:00', 'YYYY-MM-DD HH24:MI'), 'plate lookup by C015', 'Q0000009');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000019', 'search', to_date('2025-04-29 17:40', 'YYYY-MM-DD HH24:MI'), 'plate lookup by C023', 'Q0000017');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000020', 'search', to_date('2025-04-29 19:57', 'YYYY-MM-DD HH24:MI'), 'bulk export by C020', 'Q0000018');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000021', 'search', to_date('2025-05-13 18:11', 'YYYY-MM-DD HH24:MI'), 'plate lookup by C004', 'Q0000005');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000022', 'export', to_date('2025-05-13 18:14', 'YYYY-MM-DD HH24:MI'), 'results exported by C004', 'Q0000005');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000023', 'search', to_date('2025-05-14 01:44', 'YYYY-MM-DD HH24:MI'), 'plate lookup by C011', 'Q0000006');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000024', 'search', to_date('2025-06-03 18:08', 'YYYY-MM-DD HH24:MI'), 'alert check by C019', 'Q0000015');
insert into audit_log (log_entry_num, log_type, log_time, details, query_num)
values ('A000000025', 'search', to_date('2025-09-18 05:38', 'YYYY-MM-DD HH24:MI'), 'plate lookup by C024', 'Q0000004');

prompt inserting rows into employee
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E001', 'Carla', 'Esparza', to_date('2025-02-23', 'YYYY-MM-DD'), 'admin');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E002', 'Katie', 'Quinn', to_date('2022-07-04', 'YYYY-MM-DD'), 'admin');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E003', 'Brynna', 'Robbins', to_date('2025-01-20', 'YYYY-MM-DD'), 'admin');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E004', 'Zen', 'Godinez', to_date('2022-06-16', 'YYYY-MM-DD'), 'analyst');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E005', 'Yeti', 'Esparza', to_date('2023-10-18', 'YYYY-MM-DD'), 'analyst');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E006', 'JC', 'Reyes', to_date('2025-02-17', 'YYYY-MM-DD'), 'analyst');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E007', 'Jason', 'Duvall', to_date('2023-03-01', 'YYYY-MM-DD'), 'analyst');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E008', 'Lucia', 'Caminos', to_date('2023-04-24', 'YYYY-MM-DD'), 'reviewer');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E009', 'Trevor', 'Phillips', to_date('2023-01-25', 'YYYY-MM-DD'), 'reviewer');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E010', 'Franklin', 'Clinton', to_date('2024-10-04', 'YYYY-MM-DD'), 'reviewer');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E011', 'Nico', 'Bellic', to_date('2022-12-23', 'YYYY-MM-DD'), 'reviewer');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E012', 'Franklin', 'Saint', to_date('2025-10-18', 'YYYY-MM-DD'), 'reviewer');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E013', 'Aiden', 'Lynch', to_date('2023-09-16', 'YYYY-MM-DD'), 'reviewer');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E014', 'Shelly', 'Duvall', to_date('2023-11-01', 'YYYY-MM-DD'), 'reviewer');
insert into employee (employee_num, first_name, last_name, hiredate, empl_role)
values ('E015', 'Lara', 'Croft', to_date('2023-12-08', 'YYYY-MM-DD'), 'reviewer');

prompt inserting rows into sighting
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000001', to_date('2025-07-09 03:01', 'YYYY-MM-DD HH24:MI'), 33.53382, -117.055731, 'new camera on light pole', 'verified', to_date('2025-07-13', 'YYYY-MM-DD'), '12981355677', 'E013', 'C020');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000002', to_date('2026-06-29 20:24', 'YYYY-MM-DD HH24:MI'), 33.630589, -117.925291, 'camera facing the intersection', 'verified', to_date('2026-07-02', 'YYYY-MM-DD'), '13403243661', 'E008', 'C028');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000003', to_date('2025-08-26 03:51', 'YYYY-MM-DD HH24:MI'), 40.786539, -124.114985, 'second camera added', 'verified', to_date('2025-08-29', 'YYYY-MM-DD'), '12894247747', 'E011', 'C021');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000004', to_date('2025-03-07 14:31', 'YYYY-MM-DD HH24:MI'), 40.956297, -124.11148, 'camera near store parking lot', 'verified', to_date('2025-03-16', 'YYYY-MM-DD'), '14250413867', 'E009', 'C023');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000005', to_date('2026-07-02 13:59', 'YYYY-MM-DD HH24:MI'), 40.93825, -123.628248, 'camera looks removed', 'verified', to_date('2026-07-04', 'YYYY-MM-DD'), '13984753601', 'E012', 'C003');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000006', to_date('2025-12-08 16:40', 'YYYY-MM-DD HH24:MI'), 33.891185, -117.206315, 'solar panel camera on trailer', 'verified', to_date('2025-12-09', 'YYYY-MM-DD'), '13409885564', 'E014', 'C009');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000007', to_date('2025-03-11 09:30', 'YYYY-MM-DD HH24:MI'), 41.031589, -124.11078, 'camera at freeway on-ramp', 'verified', to_date('2025-03-17', 'YYYY-MM-DD'), '14106280902', 'E014', 'C012');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000008', to_date('2025-02-19 11:39', 'YYYY-MM-DD HH24:MI'), 33.718235, -116.383253, 'camera by school zone', 'disputed', to_date('2025-02-22', 'YYYY-MM-DD'), '14020539801', 'E014', 'C020');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000009', to_date('2025-02-21 16:45', 'YYYY-MM-DD HH24:MI'), 33.774814, -116.44911, 'camera pointed at exit lane', 'disputed', to_date('2025-02-22', 'YYYY-MM-DD'), '13352149901', 'E010', 'C027');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000010', to_date('2026-07-01 10:16', 'YYYY-MM-DD HH24:MI'), 33.592719, -117.865488, 'two cameras on one pole', 'disputed', to_date('2026-07-06', 'YYYY-MM-DD'), '14021377001', 'E013', 'C011');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000011', to_date('2025-12-03 21:37', 'YYYY-MM-DD HH24:MI'), 33.910194, -117.208767, 'camera near shopping center', 'pending', null, '13153923929', null, 'C015');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000012', to_date('2026-02-13 02:08', 'YYYY-MM-DD HH24:MI'), 33.615601, -117.900902, 'camera on traffic signal', 'pending', null, '14084919501', null, 'C023');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000013', to_date('2026-08-02 00:51', 'YYYY-MM-DD HH24:MI'), 40.798257, -124.144897, 'camera not on the map yet', 'pending', null, '14104300426', null, 'C006');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000014', to_date('2025-08-29 18:22', 'YYYY-MM-DD HH24:MI'), 33.721422, -116.391005, 'camera moved down the block', 'pending', null, '13148569035', null, 'C012');
insert into sighting (sighting_num, submitted_time, latitude, longitude, description, verification_status, date_viewed, map_node_num, employee_num, client_id)
values ('G0000015', to_date('2026-06-29 08:28', 'YYYY-MM-DD HH24:MI'), 33.945828, -117.392486, 'camera at gas station entrance', 'pending', null, '12464835546', null, 'C006');

commit;

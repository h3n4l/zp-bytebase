-- Release 2026.12: store network rollout and catalog fixes
SET lock_timeout = '5s';
CREATE TABLE public.stores (id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY, store_code text NOT NULL UNIQUE, city text NOT NULL, region char(2) NOT NULL, opened_on date NOT NULL);
CREATE INDEX idx_stores_region ON public.stores (region);
COMMENT ON TABLE public.stores IS 'Physical stores';
-- Batch 1: stores in Monterrey
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0001-1', 'Monterrey', 'NL', '2026-12-01'), ('MX-0001-2', 'Monterrey', 'NL', '2026-12-08');
UPDATE public.products SET price = 320.49 WHERE id = 1998;
UPDATE public.products SET active = false WHERE id = 3995;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 104730;
UPDATE public.customers SET phone = '+52-81-555-7908' WHERE id = 99710;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_1', false, '0');
-- Batch 2: stores in Guadalajara
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0002-1', 'Guadalajara', 'JA', '2026-12-01'), ('MX-0002-2', 'Guadalajara', 'JA', '2026-12-08');
UPDATE public.products SET price = 239.49 WHERE id = 3995;
UPDATE public.products SET active = false WHERE id = 992;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 209459;
UPDATE public.customers SET phone = '+52-81-555-5816' WHERE id = 199419;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_2', false, '0');
-- Batch 3: stores in Puebla
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0003-1', 'Puebla', 'PU', '2026-12-01'), ('MX-0003-2', 'Puebla', 'PU', '2026-12-08');
UPDATE public.products SET price = 158.49 WHERE id = 992;
UPDATE public.products SET active = false WHERE id = 2989;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 314188;
UPDATE public.customers SET phone = '+52-81-555-3724' WHERE id = 99128;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_3', false, '0');
-- Batch 4: stores in Querétaro
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0004-1', 'Querétaro', 'QT', '2026-12-01'), ('MX-0004-2', 'Querétaro', 'QT', '2026-12-08');
UPDATE public.products SET price = 77.49 WHERE id = 2989;
UPDATE public.products SET active = false WHERE id = 4986;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 418917;
UPDATE public.customers SET phone = '+52-81-555-1632' WHERE id = 198837;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_4', false, '0');
-- Batch 5: stores in Tijuana
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0005-1', 'Tijuana', 'BC', '2026-12-01'), ('MX-0005-2', 'Tijuana', 'BC', '2026-12-08');
UPDATE public.products SET price = 396.49 WHERE id = 4986;
UPDATE public.products SET active = false WHERE id = 1983;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 523646;
UPDATE public.customers SET phone = '+52-81-555-9539' WHERE id = 98546;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_5', false, '0');
-- Batch 6: stores in Mérida
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0006-1', 'Mérida', 'YU', '2026-12-01'), ('MX-0006-2', 'Mérida', 'YU', '2026-12-08');
UPDATE public.products SET price = 315.49 WHERE id = 1983;
UPDATE public.products SET active = false WHERE id = 3980;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 628375;
UPDATE public.customers SET phone = '+52-81-555-7447' WHERE id = 198255;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_6', false, '0');
-- Batch 7: stores in León
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0007-1', 'León', 'GT', '2026-12-01'), ('MX-0007-2', 'León', 'GT', '2026-12-08');
UPDATE public.products SET price = 234.49 WHERE id = 3980;
UPDATE public.products SET active = false WHERE id = 977;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 733104;
UPDATE public.customers SET phone = '+52-81-555-5355' WHERE id = 97964;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_7', false, '0');
-- Batch 8: stores in Saltillo
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0008-1', 'Saltillo', 'CO', '2026-12-01'), ('MX-0008-2', 'Saltillo', 'CO', '2026-12-08');
UPDATE public.products SET price = 153.49 WHERE id = 977;
UPDATE public.products SET active = false WHERE id = 2974;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 837833;
UPDATE public.customers SET phone = '+52-81-555-3263' WHERE id = 197673;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_8', false, '0');
-- Batch 9: stores in Toluca
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0009-1', 'Toluca', 'EM', '2026-12-01'), ('MX-0009-2', 'Toluca', 'EM', '2026-12-08');
UPDATE public.products SET price = 72.49 WHERE id = 2974;
UPDATE public.products SET active = false WHERE id = 4971;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 942562;
UPDATE public.customers SET phone = '+52-81-555-1171' WHERE id = 97382;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_9', false, '0');
-- Batch 10: stores in Hermosillo
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0010-1', 'Hermosillo', 'SO', '2026-12-01'), ('MX-0010-2', 'Hermosillo', 'SO', '2026-12-08');
UPDATE public.products SET price = 391.49 WHERE id = 4971;
UPDATE public.products SET active = false WHERE id = 1968;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1047291;
UPDATE public.customers SET phone = '+52-81-555-9078' WHERE id = 197091;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_10', false, '0');
-- Batch 11: stores in Monterrey
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0011-1', 'Monterrey', 'NL', '2026-12-01'), ('MX-0011-2', 'Monterrey', 'NL', '2026-12-08');
UPDATE public.products SET price = 310.49 WHERE id = 1968;
UPDATE public.products SET active = false WHERE id = 3965;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1152020;
UPDATE public.customers SET phone = '+52-81-555-6986' WHERE id = 96800;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_11', false, '0');
-- Batch 12: stores in Guadalajara
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0012-1', 'Guadalajara', 'JA', '2026-12-01'), ('MX-0012-2', 'Guadalajara', 'JA', '2026-12-08');
UPDATE public.products SET price = 229.49 WHERE id = 3965;
UPDATE public.products SET active = false WHERE id = 962;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1256749;
UPDATE public.customers SET phone = '+52-81-555-4894' WHERE id = 196509;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_12', false, '0');
-- Batch 13: stores in Puebla
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0013-1', 'Puebla', 'PU', '2026-12-01'), ('MX-0013-2', 'Puebla', 'PU', '2026-12-08');
UPDATE public.products SET price = 148.49 WHERE id = 962;
UPDATE public.products SET active = false WHERE id = 2959;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1361478;
UPDATE public.customers SET phone = '+52-81-555-2802' WHERE id = 96218;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_13', false, '0');
-- Batch 14: stores in Querétaro
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0014-1', 'Querétaro', 'QT', '2026-12-01'), ('MX-0014-2', 'Querétaro', 'QT', '2026-12-08');
UPDATE public.products SET price = 67.49 WHERE id = 2959;
UPDATE public.products SET active = false WHERE id = 4956;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1466207;
UPDATE public.customers SET phone = '+52-81-555-0710' WHERE id = 195927;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_14', false, '0');
-- Batch 15: stores in Tijuana
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0015-1', 'Tijuana', 'BC', '2026-12-01'), ('MX-0015-2', 'Tijuana', 'BC', '2026-12-08');
UPDATE public.products SET price = 386.49 WHERE id = 4956;
UPDATE public.products SET active = false WHERE id = 1953;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1570936;
UPDATE public.customers SET phone = '+52-81-555-8617' WHERE id = 95636;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_15', false, '0');
-- Batch 16: stores in Mérida
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0016-1', 'Mérida', 'YU', '2026-12-01'), ('MX-0016-2', 'Mérida', 'YU', '2026-12-08');
UPDATE public.products SET price = 305.49 WHERE id = 1953;
UPDATE public.products SET active = false WHERE id = 3950;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1675665;
UPDATE public.customers SET phone = '+52-81-555-6525' WHERE id = 195345;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_16', false, '0');
-- Batch 17: stores in León
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0017-1', 'León', 'GT', '2026-12-01'), ('MX-0017-2', 'León', 'GT', '2026-12-08');
UPDATE public.products SET price = 224.49 WHERE id = 3950;
UPDATE public.products SET active = false WHERE id = 947;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1780394;
UPDATE public.customers SET phone = '+52-81-555-4433' WHERE id = 95054;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_17', false, '0');
-- Batch 18: stores in Saltillo
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0018-1', 'Saltillo', 'CO', '2026-12-01'), ('MX-0018-2', 'Saltillo', 'CO', '2026-12-08');
UPDATE public.products SET price = 143.49 WHERE id = 947;
UPDATE public.products SET active = false WHERE id = 2944;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1885123;
UPDATE public.customers SET phone = '+52-81-555-2341' WHERE id = 194763;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_18', false, '0');
-- Batch 19: stores in Toluca
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0019-1', 'Toluca', 'EM', '2026-12-01'), ('MX-0019-2', 'Toluca', 'EM', '2026-12-08');
UPDATE public.products SET price = 62.49 WHERE id = 2944;
UPDATE public.products SET active = false WHERE id = 4941;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1989852;
UPDATE public.customers SET phone = '+52-81-555-0249' WHERE id = 94472;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_19', false, '0');
-- Batch 20: stores in Hermosillo
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0020-1', 'Hermosillo', 'SO', '2026-12-01'), ('MX-0020-2', 'Hermosillo', 'SO', '2026-12-08');
UPDATE public.products SET price = 381.49 WHERE id = 4941;
UPDATE public.products SET active = false WHERE id = 1938;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 94581;
UPDATE public.customers SET phone = '+52-81-555-8156' WHERE id = 194181;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_20', false, '0');
-- Batch 21: stores in Monterrey
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0021-1', 'Monterrey', 'NL', '2026-12-01'), ('MX-0021-2', 'Monterrey', 'NL', '2026-12-08');
UPDATE public.products SET price = 300.49 WHERE id = 1938;
UPDATE public.products SET active = false WHERE id = 3935;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 199310;
UPDATE public.customers SET phone = '+52-81-555-6064' WHERE id = 93890;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_21', false, '0');
-- Batch 22: stores in Guadalajara
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0022-1', 'Guadalajara', 'JA', '2026-12-01'), ('MX-0022-2', 'Guadalajara', 'JA', '2026-12-08');
UPDATE public.products SET price = 219.49 WHERE id = 3935;
UPDATE public.products SET active = false WHERE id = 932;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 304039;
UPDATE public.customers SET phone = '+52-81-555-3972' WHERE id = 193599;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_22', false, '0');
-- Batch 23: stores in Puebla
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0023-1', 'Puebla', 'PU', '2026-12-01'), ('MX-0023-2', 'Puebla', 'PU', '2026-12-08');
UPDATE public.products SET price = 138.49 WHERE id = 932;
UPDATE public.products SET active = false WHERE id = 2929;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 408768;
UPDATE public.customers SET phone = '+52-81-555-1880' WHERE id = 93308;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_23', false, '0');
-- Batch 24: stores in Querétaro
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0024-1', 'Querétaro', 'QT', '2026-12-01'), ('MX-0024-2', 'Querétaro', 'QT', '2026-12-08');
UPDATE public.products SET price = 57.49 WHERE id = 2929;
UPDATE public.products SET active = false WHERE id = 4926;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 513497;
UPDATE public.customers SET phone = '+52-81-555-9787' WHERE id = 193017;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_24', false, '0');
-- Batch 25: stores in Tijuana
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0025-1', 'Tijuana', 'BC', '2026-12-01'), ('MX-0025-2', 'Tijuana', 'BC', '2026-12-08');
UPDATE public.products SET price = 376.49 WHERE id = 4926;
UPDATE public.products SET active = false WHERE id = 1923;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 618226;
UPDATE public.customers SET phone = '+52-81-555-7695' WHERE id = 92726;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_25', false, '0');
-- Batch 26: stores in Mérida
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0026-1', 'Mérida', 'YU', '2026-12-01'), ('MX-0026-2', 'Mérida', 'YU', '2026-12-08');
UPDATE public.products SET price = 295.49 WHERE id = 1923;
UPDATE public.products SET active = false WHERE id = 3920;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 722955;
UPDATE public.customers SET phone = '+52-81-555-5603' WHERE id = 192435;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_26', false, '0');
-- Batch 27: stores in León
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0027-1', 'León', 'GT', '2026-12-01'), ('MX-0027-2', 'León', 'GT', '2026-12-08');
UPDATE public.products SET price = 214.49 WHERE id = 3920;
UPDATE public.products SET active = false WHERE id = 917;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 827684;
UPDATE public.customers SET phone = '+52-81-555-3511' WHERE id = 92144;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_27', false, '0');
-- Batch 28: stores in Saltillo
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0028-1', 'Saltillo', 'CO', '2026-12-01'), ('MX-0028-2', 'Saltillo', 'CO', '2026-12-08');
UPDATE public.products SET price = 133.49 WHERE id = 917;
UPDATE public.products SET active = false WHERE id = 2914;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 932413;
UPDATE public.customers SET phone = '+52-81-555-1419' WHERE id = 191853;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_28', false, '0');
-- Batch 29: stores in Toluca
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0029-1', 'Toluca', 'EM', '2026-12-01'), ('MX-0029-2', 'Toluca', 'EM', '2026-12-08');
UPDATE public.products SET price = 52.49 WHERE id = 2914;
UPDATE public.products SET active = false WHERE id = 4911;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1037142;
UPDATE public.customers SET phone = '+52-81-555-9326' WHERE id = 91562;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_29', false, '0');
-- Batch 30: stores in Hermosillo
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0030-1', 'Hermosillo', 'SO', '2026-12-01'), ('MX-0030-2', 'Hermosillo', 'SO', '2026-12-08');
UPDATE public.products SET price = 371.49 WHERE id = 4911;
UPDATE public.products SET active = false WHERE id = 1908;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1141871;
UPDATE public.customers SET phone = '+52-81-555-7234' WHERE id = 191271;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_30', false, '0');
-- Batch 31: stores in Monterrey
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0031-1', 'Monterrey', 'NL', '2026-12-01'), ('MX-0031-2', 'Monterrey', 'NL', '2026-12-08');
UPDATE public.products SET price = 290.49 WHERE id = 1908;
UPDATE public.products SET active = false WHERE id = 3905;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1246600;
UPDATE public.customers SET phone = '+52-81-555-5142' WHERE id = 90980;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_31', false, '0');
-- Batch 32: stores in Guadalajara
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0032-1', 'Guadalajara', 'JA', '2026-12-01'), ('MX-0032-2', 'Guadalajara', 'JA', '2026-12-08');
UPDATE public.products SET price = 209.49 WHERE id = 3905;
UPDATE public.products SET active = false WHERE id = 902;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1351329;
UPDATE public.customers SET phone = '+52-81-555-3050' WHERE id = 190689;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_32', false, '0');
-- Batch 33: stores in Puebla
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0033-1', 'Puebla', 'PU', '2026-12-01'), ('MX-0033-2', 'Puebla', 'PU', '2026-12-08');
UPDATE public.products SET price = 128.49 WHERE id = 902;
UPDATE public.products SET active = false WHERE id = 2899;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1456058;
UPDATE public.customers SET phone = '+52-81-555-0958' WHERE id = 90398;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_33', false, '0');
-- Batch 34: stores in Querétaro
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0034-1', 'Querétaro', 'QT', '2026-12-01'), ('MX-0034-2', 'Querétaro', 'QT', '2026-12-08');
UPDATE public.products SET price = 47.49 WHERE id = 2899;
UPDATE public.products SET active = false WHERE id = 4896;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1560787;
UPDATE public.customers SET phone = '+52-81-555-8865' WHERE id = 190107;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_34', false, '0');
-- Batch 35: stores in Tijuana
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0035-1', 'Tijuana', 'BC', '2026-12-01'), ('MX-0035-2', 'Tijuana', 'BC', '2026-12-08');
UPDATE public.products SET price = 366.49 WHERE id = 4896;
UPDATE public.products SET active = false WHERE id = 1893;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1665516;
UPDATE public.customers SET phone = '+52-81-555-6773' WHERE id = 89816;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_35', false, '0');
-- Batch 36: stores in Mérida
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0036-1', 'Mérida', 'YU', '2026-12-01'), ('MX-0036-2', 'Mérida', 'YU', '2026-12-08');
UPDATE public.products SET price = 285.49 WHERE id = 1893;
UPDATE public.products SET active = false WHERE id = 3890;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1770245;
UPDATE public.customers SET phone = '+52-81-555-4681' WHERE id = 189525;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_36', false, '0');
-- Batch 37: stores in León
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0037-1', 'León', 'GT', '2026-12-01'), ('MX-0037-2', 'León', 'GT', '2026-12-08');
UPDATE public.products SET price = 204.49 WHERE id = 3890;
UPDATE public.products SET active = false WHERE id = 887;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1874974;
UPDATE public.customers SET phone = '+52-81-555-2589' WHERE id = 89234;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_37', false, '0');
-- Batch 38: stores in Saltillo
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0038-1', 'Saltillo', 'CO', '2026-12-01'), ('MX-0038-2', 'Saltillo', 'CO', '2026-12-08');
UPDATE public.products SET price = 123.49 WHERE id = 887;
UPDATE public.products SET active = false WHERE id = 2884;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1979703;
UPDATE public.customers SET phone = '+52-81-555-0497' WHERE id = 188943;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_38', false, '0');
-- Batch 39: stores in Toluca
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0039-1', 'Toluca', 'EM', '2026-12-01'), ('MX-0039-2', 'Toluca', 'EM', '2026-12-08');
UPDATE public.products SET price = 42.49 WHERE id = 2884;
UPDATE public.products SET active = false WHERE id = 4881;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 84432;
UPDATE public.customers SET phone = '+52-81-555-8404' WHERE id = 88652;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_39', false, '0');
-- Batch 40: stores in Hermosillo
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0040-1', 'Hermosillo', 'SO', '2026-12-01'), ('MX-0040-2', 'Hermosillo', 'SO', '2026-12-08');
UPDATE public.products SET price = 361.49 WHERE id = 4881;
UPDATE public.products SET active = false WHERE id = 1878;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 189161;
UPDATE public.customers SET phone = '+52-81-555-6312' WHERE id = 188361;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_40', false, '0');
-- Batch 41: stores in Monterrey
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0041-1', 'Monterrey', 'NL', '2026-12-01'), ('MX-0041-2', 'Monterrey', 'NL', '2026-12-08');
UPDATE public.products SET price = 280.49 WHERE id = 1878;
UPDATE public.products SET active = false WHERE id = 3875;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 293890;
UPDATE public.customers SET phone = '+52-81-555-4220' WHERE id = 88070;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_41', false, '0');
-- Batch 42: stores in Guadalajara
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0042-1', 'Guadalajara', 'JA', '2026-12-01'), ('MX-0042-2', 'Guadalajara', 'JA', '2026-12-08');
UPDATE public.products SET price = 199.49 WHERE id = 3875;
UPDATE public.products SET active = false WHERE id = 872;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 398619;
UPDATE public.customers SET phone = '+52-81-555-2128' WHERE id = 187779;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_42', false, '0');
-- Batch 43: stores in Puebla
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0043-1', 'Puebla', 'PU', '2026-12-01'), ('MX-0043-2', 'Puebla', 'PU', '2026-12-08');
UPDATE public.products SET price = 118.49 WHERE id = 872;
UPDATE public.products SET active = false WHERE id = 2869;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 503348;
UPDATE public.customers SET phone = '+52-81-555-0036' WHERE id = 87488;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_43', false, '0');
-- Batch 44: stores in Querétaro
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0044-1', 'Querétaro', 'QT', '2026-12-01'), ('MX-0044-2', 'Querétaro', 'QT', '2026-12-08');
UPDATE public.products SET price = 37.49 WHERE id = 2869;
UPDATE public.products SET active = false WHERE id = 4866;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 608077;
UPDATE public.customers SET phone = '+52-81-555-7943' WHERE id = 187197;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_44', false, '0');
-- Batch 45: stores in Tijuana
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0045-1', 'Tijuana', 'BC', '2026-12-01'), ('MX-0045-2', 'Tijuana', 'BC', '2026-12-08');
UPDATE public.products SET price = 356.49 WHERE id = 4866;
UPDATE public.products SET active = false WHERE id = 1863;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 712806;
UPDATE public.customers SET phone = '+52-81-555-5851' WHERE id = 86906;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_45', false, '0');
-- Batch 46: stores in Mérida
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0046-1', 'Mérida', 'YU', '2026-12-01'), ('MX-0046-2', 'Mérida', 'YU', '2026-12-08');
UPDATE public.products SET price = 275.49 WHERE id = 1863;
UPDATE public.products SET active = false WHERE id = 3860;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 817535;
UPDATE public.customers SET phone = '+52-81-555-3759' WHERE id = 186615;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_46', false, '0');
-- Batch 47: stores in León
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0047-1', 'León', 'GT', '2026-12-01'), ('MX-0047-2', 'León', 'GT', '2026-12-08');
UPDATE public.products SET price = 194.49 WHERE id = 3860;
UPDATE public.products SET active = false WHERE id = 857;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 922264;
UPDATE public.customers SET phone = '+52-81-555-1667' WHERE id = 86324;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_47', false, '0');
-- Batch 48: stores in Saltillo
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0048-1', 'Saltillo', 'CO', '2026-12-01'), ('MX-0048-2', 'Saltillo', 'CO', '2026-12-08');
UPDATE public.products SET price = 113.49 WHERE id = 857;
UPDATE public.products SET active = false WHERE id = 2854;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1026993;
UPDATE public.customers SET phone = '+52-81-555-9574' WHERE id = 186033;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_48', false, '0');
-- Batch 49: stores in Toluca
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0049-1', 'Toluca', 'EM', '2026-12-01'), ('MX-0049-2', 'Toluca', 'EM', '2026-12-08');
UPDATE public.products SET price = 32.49 WHERE id = 2854;
UPDATE public.products SET active = false WHERE id = 4851;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1131722;
UPDATE public.customers SET phone = '+52-81-555-7482' WHERE id = 85742;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_49', false, '0');
-- Batch 50: stores in Hermosillo
ALTER TABLE public.customers DROP COLUMN tax_id;
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0050-1', 'Hermosillo', 'SO', '2026-12-01'), ('MX-0050-2', 'Hermosillo', 'SO', '2026-12-08');
UPDATE public.products SET price = 351.49 WHERE id = 4851;
UPDATE public.products SET active = false WHERE id = 1848;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1236451;
UPDATE public.customers SET phone = '+52-81-555-5390' WHERE id = 185451;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_50', false, '0');
-- Batch 51: stores in Monterrey
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0051-1', 'Monterrey', 'NL', '2026-12-01'), ('MX-0051-2', 'Monterrey', 'NL', '2026-12-08');
UPDATE public.products SET price = 270.49 WHERE id = 1848;
UPDATE public.products SET active = false WHERE id = 3845;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1341180;
UPDATE public.customers SET phone = '+52-81-555-3298' WHERE id = 85160;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_51', false, '0');
-- Batch 52: stores in Guadalajara
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0052-1', 'Guadalajara', 'JA', '2026-12-01'), ('MX-0052-2', 'Guadalajara', 'JA', '2026-12-08');
UPDATE public.products SET price = 189.49 WHERE id = 3845;
UPDATE public.products SET active = false WHERE id = 842;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1445909;
UPDATE public.customers SET phone = '+52-81-555-1206' WHERE id = 184869;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_52', false, '0');
-- Batch 53: stores in Puebla
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0053-1', 'Puebla', 'PU', '2026-12-01'), ('MX-0053-2', 'Puebla', 'PU', '2026-12-08');
UPDATE public.products SET price = 108.49 WHERE id = 842;
UPDATE public.products SET active = false WHERE id = 2839;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1550638;
UPDATE public.customers SET phone = '+52-81-555-9113' WHERE id = 84578;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_53', false, '0');
-- Batch 54: stores in Querétaro
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0054-1', 'Querétaro', 'QT', '2026-12-01'), ('MX-0054-2', 'Querétaro', 'QT', '2026-12-08');
UPDATE public.products SET price = 27.49 WHERE id = 2839;
UPDATE public.products SET active = false WHERE id = 4836;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1655367;
UPDATE public.customers SET phone = '+52-81-555-7021' WHERE id = 184287;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_54', false, '0');
-- Batch 55: stores in Tijuana
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0055-1', 'Tijuana', 'BC', '2026-12-01'), ('MX-0055-2', 'Tijuana', 'BC', '2026-12-08');
UPDATE public.products SET price = 346.49 WHERE id = 4836;
UPDATE public.products SET active = false WHERE id = 1833;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1760096;
UPDATE public.customers SET phone = '+52-81-555-4929' WHERE id = 83996;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_55', false, '0');
-- Batch 56: stores in Mérida
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0056-1', 'Mérida', 'YU', '2026-12-01'), ('MX-0056-2', 'Mérida', 'YU', '2026-12-08');
UPDATE public.products SET price = 265.49 WHERE id = 1833;
UPDATE public.products SET active = false WHERE id = 3830;
UPDATE public.orders SET note = 'Delivery address corrected' WHERE id = 1864825;
UPDATE public.customers SET phone = '+52-81-555-2837' WHERE id = 183705;
INSERT INTO public.feature_flags (key, enabled, rollout_stage) VALUES ('stores_batch_56', false, '0');
-- Batch 57: stores in León
INSERT INTO public.stores (store_code, city, region, opened_on) VALUES ('MX-0057-1', 'León', 'GT', '2026-12-01'), ('MX-0057-2', 'León', 'GT', '2026-12-08');

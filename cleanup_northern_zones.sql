-- ============================================
-- Cleanup Script: Remove Southern Zones
-- Keep only: North Central, North East, North West
-- ============================================

USE project_tracker;

-- Start transaction
START TRANSACTION;

-- Display current state before cleanup
SELECT '=== BEFORE CLEANUP ===' as info;
SELECT CONCAT('Zones: ', COUNT(*)) as count FROM geopolitical_zones;
SELECT CONCAT('States: ', COUNT(*)) as count FROM states;
SELECT CONCAT('LGAs: ', COUNT(*)) as count FROM local_governments;
SELECT CONCAT('Wards: ', COUNT(*)) as count FROM wards;

-- ============================================
-- Step 1: Delete wards for southern states
-- ============================================
DELETE w FROM wards w
JOIN local_governments lg ON w.lga_id = lg.id
JOIN states s ON lg.state_id = s.id
WHERE s.zone_id IN (4, 5, 6);

SELECT CONCAT('Deleted wards from southern zones: ', ROW_COUNT()) as result;

-- ============================================
-- Step 2: Delete LGAs for southern states
-- ============================================
DELETE lg FROM local_governments lg
JOIN states s ON lg.state_id = s.id
WHERE s.zone_id IN (4, 5, 6);

SELECT CONCAT('Deleted LGAs from southern zones: ', ROW_COUNT()) as result;

-- ============================================
-- Step 3: Delete states for southern zones
-- ============================================
DELETE FROM states WHERE zone_id IN (4, 5, 6);

SELECT CONCAT('Deleted states from southern zones: ', ROW_COUNT()) as result;

-- ============================================
-- Step 4: Delete southern zones
-- ============================================
DELETE FROM geopolitical_zones WHERE id IN (4, 5, 6);

SELECT CONCAT('Deleted southern zones: ', ROW_COUNT()) as result;

-- ============================================
-- Step 5: Update zone IDs to be sequential (optional)
-- Note: This step is skipped to maintain data integrity
-- with existing projects that may reference zone IDs
-- ============================================

-- Display final state after cleanup
SELECT '=== AFTER CLEANUP ===' as info;
SELECT 'Remaining Zones:' as info;
SELECT * FROM geopolitical_zones;
SELECT CONCAT('Total States: ', COUNT(*)) as count FROM states;
SELECT CONCAT('Total LGAs: ', COUNT(*)) as count FROM local_governments;
SELECT CONCAT('Total Wards: ', COUNT(*)) as count FROM wards;

-- Commit transaction
COMMIT;

SELECT '=== CLEANUP COMPLETE ===' as info;
SELECT 'Only Northern zones remain: North Central, North East, North West' as note;

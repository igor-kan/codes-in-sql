CREATE TABLE d72_device_telemetry (device TEXT NOT NULL, minute INTEGER NOT NULL, status TEXT NOT NULL CHECK(status IN ('up', 'down')), PRIMARY KEY(device, minute));
CREATE TABLE IF NOT EXISTS device_uptime_availability_d72_meta (
    meta_key TEXT PRIMARY KEY,
    meta_val TEXT NOT NULL
);

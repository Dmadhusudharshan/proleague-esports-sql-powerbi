-- ====================================
-- ProLeague Esports — Staging Tables
-- ====================================

USE proleague_esports;
 
 
-- ----------------------
-- 1. STG_USER_MANAGEMENT
-- ----------------------

CREATE TABLE stg_user_management (
    stg_id                      INT AUTO_INCREMENT PRIMARY KEY,
    user_id                     VARCHAR(10),
    first_name                  VARCHAR(100),
    last_name                   VARCHAR(100),
    user_registration_email     VARCHAR(150),
    phone                       VARCHAR(20),
    date_of_birth               VARCHAR(30),
    registration_date           VARCHAR(30),
    last_login_ts               VARCHAR(30),
    login_logout_status         VARCHAR(30),
    profile_management_status   VARCHAR(30),
    age_verification            VARCHAR(10),
    account_security_method     VARCHAR(30),
    two_factor_authentication   VARCHAR(10),
    account_status              VARCHAR(30),
    user_role                   VARCHAR(30),
    city                        VARCHAR(100),
    state                       VARCHAR(100),
    country                     VARCHAR(100),
    loaded_at                   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);




-- -----------------------
-- 2. STG_player profiles
-- -----------------------

CREATE TABLE stg_player_profiles (
    stg_id                          INT AUTO_INCREMENT PRIMARY KEY,
    player_id                       VARCHAR(10),
    user_id                         VARCHAR(10),
    gaming_id                       VARCHAR(50),
    primary_game                    VARCHAR(100),
    skill_rating                    VARCHAR(20),
    ranking_tier                    VARCHAR(30),
    achievements                    VARCHAR(10),
    match_history_total_matches     VARCHAR(10),
    match_history_total_wins        VARCHAR(10),
    match_history_total_losses      VARCHAR(10),
    statistics_kd_ratio             VARCHAR(20),
    statistics_avg_score            VARCHAR(20),
    statistics_mvp_count            VARCHAR(10),
    play_style                      VARCHAR(30),
    loaded_at                       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);




-- -----------------------
-- 3. STG_TEAM_MANAGEMENT
-- -----------------------

CREATE TABLE stg_team_management (
    stg_id                      INT AUTO_INCREMENT PRIMARY KEY,
    team_id                     VARCHAR(10),
    team_name                   VARCHAR(150),
    city                        VARCHAR(100),
    state                       VARCHAR(100),
    team_tier                   VARCHAR(30),
    current_game                VARCHAR(100),
    captain_player_id           VARCHAR(10),
    team_statistics_wins        VARCHAR(10),
    team_statistics_losses      VARCHAR(10),
    status                      VARCHAR(30),
    created_date                VARCHAR(30),
    loaded_at                   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);




-- -----------------------
-- 4. STG_TEAM_PLAYER_MAP
-- -----------------------

CREATE TABLE stg_team_player_map (
    stg_id                      INT AUTO_INCREMENT PRIMARY KEY,
    team_player_map_id          VARCHAR(10),
    team_id                     VARCHAR(10),
    player_id                   VARCHAR(10),
    player_team_role            VARCHAR(30),
    is_active                   VARCHAR(10),
    lineup_order                VARCHAR(10),
    joined_date                 VARCHAR(30),
    loaded_at                   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
); 
 
 
 

-- ---------------------------
-- 5. STG_TEAM_PLAYER_SUMMARY
-- ---------------------------

CREATE TABLE stg_team_player_summary (
    stg_id                      INT AUTO_INCREMENT PRIMARY KEY,
    team_id                     VARCHAR(10),
    team_name                   VARCHAR(150),
    players_count               VARCHAR(10),
    captain_player_id           VARCHAR(10),
    player_1_id                 VARCHAR(10),
    player_2_id                 VARCHAR(10),
    player_3_id                 VARCHAR(10),
    player_4_id                 VARCHAR(10),
    player_5_id                 VARCHAR(10),
    current_game                VARCHAR(100),
    state                       VARCHAR(100),
    loaded_at                   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- -----------------------
-- 6. STG_GAME_MODE_RULES
-- -----------------------

CREATE TABLE stg_game_mode_rules (
    stg_id                      INT AUTO_INCREMENT PRIMARY KEY,
    game_mode                   VARCHAR(20),
    min_players_per_team        VARCHAR(10),
    max_players_per_team        VARCHAR(10),
    payment_level               VARCHAR(30),
    description                 VARCHAR(200),
    loaded_at                   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- -----------------------------
-- 7. STG_TOURNAMENT_MANAGEMENT
-- -----------------------------

CREATE TABLE stg_tournament_management (
    stg_id                                  INT AUTO_INCREMENT PRIMARY KEY,
    tournament_id                           VARCHAR(10),
    create_tournament_name                  VARCHAR(150),
    create_tournament_organizer_user_id     VARCHAR(10),
    game_title                              VARCHAR(100),
    region                                  VARCHAR(50),
    set_rules_format                        VARCHAR(50),
    schedule_matches_start_ts               VARCHAR(30),
    schedule_matches_end_ts                 VARCHAR(30),
    bracket_generation_type                 VARCHAR(30),
    entry_fee_per_player_inr                VARCHAR(20),
    prize_pool_setup_inr                    VARCHAR(20),
    registration_management_status          VARCHAR(30),
    participant_type                        VARCHAR(20),
    event_mode                              VARCHAR(20),
    max_participants                        VARCHAR(10),
    loaded_at                               DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- --------------------------
-- 8. STG_MATCHMAKING_SYSTEM
-- --------------------------

CREATE TABLE stg_matchmaking_system (
    stg_id                          INT AUTO_INCREMENT PRIMARY KEY,
    match_id                        VARCHAR(10),
    tournament_id                   VARCHAR(10),
    game_mode                       VARCHAR(20),
    match_status                    VARCHAR(30),
    scheduled_ts                    VARCHAR(30),
    team_a_id                       VARCHAR(10),
    team_b_id                       VARCHAR(10),
    winning_team_id                 VARCHAR(10),
    latency_optimization_ms         VARCHAR(10),
    queue_management_status         VARCHAR(30),
    queue_management_wait_seconds   VARCHAR(10),
    network_provider                VARCHAR(30),
    server_region                   VARCHAR(30),
    match_type                      VARCHAR(30),
    loaded_at                       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- --------------------------
-- 9. STG_MATCH_TEAM_LINEUP
-- --------------------------

CREATE TABLE stg_match_team_lineup (
    stg_id                      INT AUTO_INCREMENT PRIMARY KEY,
    lineup_id                   VARCHAR(10),
    match_id                    VARCHAR(10),
    team_id                     VARCHAR(10),
    player_id                   VARCHAR(10),
    player_slot_no              VARCHAR(10),
    lineup_role                 VARCHAR(30),
    is_starting_player          VARCHAR(10),
    game_mode                   VARCHAR(20),
    lineup_side                 VARCHAR(20),
    loaded_at                   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- ---------------------------
-- 10. STG_LEADERBOARD_SYSTEM
-- ---------------------------

CREATE TABLE stg_leaderboard_system (
    stg_id                          INT AUTO_INCREMENT PRIMARY KEY,
    leaderboard_id                  VARCHAR(10),
    player_id                       VARCHAR(10),
    team_id                         VARCHAR(10),
    season_name                     VARCHAR(30),
    game_title                      VARCHAR(100),
    global_rankings                 VARCHAR(10),
    regional_rankings               VARCHAR(10),
    season_rankings                 VARCHAR(10),
    player_statistics_kd_ratio      VARCHAR(20),
    player_statistics_total_points  VARCHAR(10),
    team_rankings                   VARCHAR(10),
    region                          VARCHAR(50),
    loaded_at                       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- -------------------
-- 11. STG_LIVESTREAM
-- -------------------

CREATE TABLE stg_livestream (
    stg_id                          INT AUTO_INCREMENT PRIMARY KEY,
    stream_id                       VARCHAR(10),
    match_id                        VARCHAR(10),
    tournament_id                   VARCHAR(10),
    stream_platform                 VARCHAR(30),
    stream_status                   VARCHAR(30),
    stream_start_ts                 VARCHAR(30),
    video_streaming_peak_viewers    VARCHAR(10),
    spectator_chat_messages         VARCHAR(10),
    match_recording_available       VARCHAR(10),
    watch_minutes                   VARCHAR(10),
    stream_session_id               VARCHAR(30),
    loaded_at                       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- ------------------------------
-- 12. STG_PRIZE_PAYMENTS_SYSTEM
-- ------------------------------

CREATE TABLE stg_prize_payments_system (
    stg_id                                  INT AUTO_INCREMENT PRIMARY KEY,
    payment_id                              VARCHAR(10),
    user_id                                 VARCHAR(10),
    tournament_id                           VARCHAR(10),
    team_id                                 VARCHAR(10),
    payment_type                            VARCHAR(30),
    game_mode                               VARCHAR(20),
    players_count_applied                   VARCHAR(10),
    entry_fee_per_player_inr                VARCHAR(20),
    base_amount_calculated_inr              VARCHAR(20),
    tax_calculation_gst_inr                 VARCHAR(20),
    payment_processing_total_amount_inr     VARCHAR(20),
    wallet_management_method                VARCHAR(30),
    wallet_management_txn_type              VARCHAR(30),
    transaction_history_status              VARCHAR(30),
    transaction_history_ts                  VARCHAR(30),
    payment_gateway                         VARCHAR(30),
    revenue_category                        VARCHAR(30),
    loaded_at                               DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- ---------------------------
-- 13. STG_ANTICHEAT_SYSTEM
-- ---------------------------

CREATE TABLE stg_anticheat_system (
    stg_id                              INT AUTO_INCREMENT PRIMARY KEY,
    case_id                             VARCHAR(10),
    player_id                           VARCHAR(10),
    match_id                            VARCHAR(10),
    real_time_cheat_detection_type      VARCHAR(50),
    behavior_monitoring_risk_score      VARCHAR(20),
    device_verification                 VARCHAR(10),
    ban_management_action               VARCHAR(30),
    fair_play_system_flag               VARCHAR(10),
    case_status                         VARCHAR(30),
    detected_ts                         VARCHAR(30),
    device_type                         VARCHAR(30),
    loaded_at                           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- -----------------------------
-- 14. STG_NOTIFICATION_SYSTEM
-- -----------------------------

CREATE TABLE stg_notification_system (
    stg_id                      INT AUTO_INCREMENT PRIMARY KEY,
    notification_id             VARCHAR(10),
    user_id                     VARCHAR(10),
    notification_type           VARCHAR(30),
    related_tournament_id       VARCHAR(10),
    related_match_id            VARCHAR(10),
    match_reminders             VARCHAR(100),
    tournament_updates          VARCHAR(100),
    results_notification        VARCHAR(100),
    system_alerts               VARCHAR(100),
    channel                     VARCHAR(20),
    sent_ts                     VARCHAR(30),
    delivery_status             VARCHAR(30),
    priority                    VARCHAR(20),
    loaded_at                   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- -------------------------
-- 15. STG_ADMIN_DASHBOARD
-- -------------------------

CREATE TABLE stg_admin_dashboard (
    stg_id                                  INT AUTO_INCREMENT PRIMARY KEY,
    admin_dashboard_id                      VARCHAR(10),
    report_date                             VARCHAR(30),
    user_management_total_users             VARCHAR(10),
    tournament_control_total_tournaments    VARCHAR(10),
    payment_entry_fee_revenue_inr           VARCHAR(20),
    platform_commission_inr                 VARCHAR(20),
    sponsorship_revenue_inr                 VARCHAR(20),
    ad_revenue_inr                          VARCHAR(20),
    revenue_tracking_total_inr              VARCHAR(20),
    fraud_detection_cases                   VARCHAR(10),
    platform_analytics_daily_active_users   VARCHAR(10),
    platform_analytics_live_viewers         VARCHAR(10),
    fraud_detection_risk_level              VARCHAR(30),
    page_views                              VARCHAR(10),
    disputes_count                          VARCHAR(10),
    loaded_at                               DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);



 
-- ---------------------------------
-- 16. STG_SPONSORSHIP_ADVERTISING
-- ---------------------------------

CREATE TABLE stg_sponsorship_advertising (
    stg_id                              INT AUTO_INCREMENT PRIMARY KEY,
    campaign_id                         VARCHAR(10),
    tournament_id                       VARCHAR(10),
    brand_partnerships_sponsor_name     VARCHAR(150),
    ad_campaigns_type                   VARCHAR(50),
    sponsor_banners_placement           VARCHAR(50),
    brand_partnerships_tier             VARCHAR(30),
    promotion_management_offer_type     VARCHAR(50),
    impressions                         VARCHAR(15),
    clicks                              VARCHAR(15),
    conversions                         VARCHAR(15),
    campaign_cost_inr                   VARCHAR(20),
    campaign_status                     VARCHAR(30),
    ctr_percent                         VARCHAR(20),
    ad_revenue_inr                      VARCHAR(20),
    sponsorship_revenue_inr             VARCHAR(20),
    loaded_at                           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);








-- ====================================
-- ProLeague Esports — ETL Script
-- ====================================

-- ---------------------
-- 1. user_management
-- ---------------------

-- pre validation checks 

-- NULL check on NOT NULL columns
SELECT 'user_management NULL check' AS validation,
    SUM(CASE WHEN user_id IS NULL OR user_id = '' THEN 1 ELSE 0 END) AS null_user_id,
    SUM(CASE WHEN first_name IS NULL OR first_name = '' THEN 1 ELSE 0 END) AS null_first_name,
    SUM(CASE WHEN last_name IS NULL OR last_name = '' THEN 1 ELSE 0 END) AS null_last_name,
    SUM(CASE WHEN user_registration_email IS NULL OR user_registration_email = '' THEN 1 ELSE 0 END) AS null_email,
    SUM(CASE WHEN user_role IS NULL OR user_role = '' THEN 1 ELSE 0 END) AS null_user_role,
    SUM(CASE WHEN account_status IS NULL OR account_status = '' THEN 1 ELSE 0 END) AS null_account_status
FROM stg_user_management;
 
-- Duplicate PK check
SELECT 'user_management duplicate PK' AS validation, user_id, COUNT(*) AS cnt
FROM stg_user_management
GROUP BY user_id HAVING COUNT(*) > 1;
 
-- Domain check
SELECT 'user_management domain check' AS validation,
    SUM(CASE WHEN login_logout_status NOT IN ('Success', 'Failed', 'Logged Out') THEN 1 ELSE 0 END) AS bad_login_status,
    SUM(CASE WHEN profile_management_status NOT IN ('Complete', 'Partial', 'Updated') THEN 1 ELSE 0 END) AS bad_profile_status,
    SUM(CASE WHEN account_security_method NOT IN ('OTP', 'Authenticator', 'Google', 'Discord', 'Password') THEN 1 ELSE 0 END) AS bad_security,
    SUM(CASE WHEN account_status NOT IN ('Active', 'Inactive', 'Suspended') THEN 1 ELSE 0 END) AS bad_acct_status,
    SUM(CASE WHEN user_role NOT IN ('Player', 'Admin', 'Organizer', 'Sponsor', 'Spectator') THEN 1 ELSE 0 END) AS bad_role
FROM stg_user_management;

-- INSERT into final table
INSERT INTO user_management (
    user_id, first_name, last_name, user_registration_email, phone,
    date_of_birth, registration_date, last_login_ts,
    login_logout_status, profile_management_status,
    age_verification, account_security_method, two_factor_authentication,
    account_status, user_role, city, state, country
)
SELECT
    CAST(NULLIF(TRIM(user_id), '') AS UNSIGNED),
    NULLIF(TRIM(first_name), ''),
    NULLIF(TRIM(last_name), ''),
    LOWER(NULLIF(TRIM(user_registration_email), '')),
    NULLIF(TRIM(phone), ''),
    STR_TO_DATE(NULLIF(TRIM(date_of_birth), ''), '%Y-%m-%d'),
    STR_TO_DATE(NULLIF(TRIM(registration_date), ''), '%Y-%m-%d'),
    STR_TO_DATE(NULLIF(TRIM(last_login_ts), ''), '%Y-%m-%d %H:%i:%s'),
    NULLIF(TRIM(login_logout_status), ''),
    NULLIF(TRIM(profile_management_status), ''),
    CAST(NULLIF(TRIM(age_verification), '') AS UNSIGNED),
    NULLIF(TRIM(account_security_method), ''),
    CAST(NULLIF(TRIM(two_factor_authentication), '') AS UNSIGNED),
    NULLIF(TRIM(account_status), ''),
    NULLIF(TRIM(user_role), ''),
    NULLIF(TRIM(city), ''),
    NULLIF(TRIM(stg.state), ''),
    NULLIF(TRIM(stg.country), '')
FROM stg_user_management
ORDER BY CAST(NULLIF(TRIM(user_id), '') AS UNSIGNED);

-- Row count verification
SELECT 'user_management row count' AS validation,
    (SELECT COUNT(*) FROM stg_user_management) AS staging_count,
    (SELECT COUNT(*) FROM user_management) AS final_count,
    CASE 
        WHEN (SELECT COUNT(*) FROM stg_user_management) = (SELECT COUNT(*) FROM user_management)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;
    
    
    

-- ----------------------
-- 2. GAME_MODE_RULES 
-- ----------------------

-- pre validation checks

-- NULL check
SELECT 'game_mode_rules NULL check' AS validation,
    SUM(CASE WHEN game_mode IS NULL OR game_mode = '' THEN 1 ELSE 0 END) AS null_game_mode,
    SUM(CASE WHEN min_players_per_team IS NULL THEN 1 ELSE 0 END) AS null_min_players,
    SUM(CASE WHEN max_players_per_team IS NULL THEN 1 ELSE 0 END) AS null_max_players,
    SUM(CASE WHEN payment_level IS NULL OR payment_level = '' THEN 1 ELSE 0 END) AS null_payment_level
FROM stg_game_mode_rules;
 
-- Duplicate PK check
SELECT 'game_mode_rules duplicate PK' AS validation, game_mode, COUNT(*) AS cnt
FROM stg_game_mode_rules
GROUP BY game_mode HAVING COUNT(*) > 1;
 
-- Domain check
SELECT 'game_mode_rules domain check' AS validation,
    SUM(CASE WHEN game_mode NOT IN ('Solo', 'Duo', 'Squad', '5v5') THEN 1 ELSE 0 END) AS bad_game_mode,
    SUM(CASE WHEN payment_level NOT IN ('Individual', 'Team', 'Team or Individual') THEN 1 ELSE 0 END) AS bad_payment_level
FROM stg_game_mode_rules;

-- INSERT into final table
INSERT INTO game_mode_rules (
    game_mode, min_players_per_team, max_players_per_team,
    payment_level, description
)
SELECT
    NULLIF(TRIM(game_mode), ''),
    CAST(NULLIF(TRIM(min_players_per_team), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(max_players_per_team), '') AS UNSIGNED),
    NULLIF(TRIM(payment_level), ''),
    NULLIF(TRIM(description), '')
FROM stg_game_mode_rules
ORDER BY CAST(NULLIF(TRIM(min_players_per_team), '') AS UNSIGNED);

-- Row count verification
SELECT 'game_mode_rules row count' AS validation,
    (SELECT COUNT(*) FROM stg_game_mode_rules) AS staging_count,
    (SELECT COUNT(*) FROM game_mode_rules) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_game_mode_rules) = (SELECT COUNT(*) FROM game_mode_rules)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;
    
    
    
    
-- -----------------------
-- 3. PLAYER_PROFILES
-- -----------------------

-- pre validation checks

-- NULL check
SELECT 'player_profiles NULL check' AS validation,
    SUM(CASE WHEN player_id IS NULL THEN 1 ELSE 0 END) AS null_player_id,
    SUM(CASE WHEN user_id IS NULL THEN 1 ELSE 0 END) AS null_user_id,
    SUM(CASE WHEN gaming_id IS NULL or gaming_id = ' ' THEN 1 ELSE 0 END) AS null_gaming_id,
    SUM(CASE WHEN primary_game IS NULL or primary_game = ' ' THEN 1 ELSE 0 END) AS null_primary_game
FROM stg_player_profiles;
 
-- Duplicate PK check
SELECT 'player_profiles duplicate PK' AS validation, player_id, COUNT(*) AS cnt
FROM stg_player_profiles
GROUP BY player_id HAVING COUNT(*) > 1;
 
-- FK reference check
SELECT 'player_profiles FK orphan check' AS validation, COUNT(*) AS orphan_count
FROM stg_player_profiles s
LEFT JOIN user_management u ON CAST(s.user_id AS UNSIGNED) = u.user_id
WHERE u.user_id IS NULL;
 
-- Domain check
SELECT 'player_profiles domain check' AS validation,
    SUM(CASE WHEN primary_game NOT IN ('BGMI', 'Valorant', 'Free Fire MAX', 'Call of Duty Mobile', 'CS2', 'EA FC 26') THEN 1 ELSE 0 END) AS bad_game,
    SUM(CASE WHEN ranking_tier NOT IN ('Bronze', 'Silver', 'Gold', 'Platinum', 'Diamond', 'Immortal', 'Conqueror') THEN 1 ELSE 0 END) AS bad_tier,
    SUM(CASE WHEN play_style NOT IN ('Aggressive', 'Support', 'IGL', 'Sniper', 'Entry Fragger') THEN 1 ELSE 0 END) AS bad_style
FROM stg_player_profiles;

-- INSERT into final table
INSERT INTO player_profiles (
    player_id, user_id, gaming_id, primary_game, skill_rating,
    ranking_tier, achievements, match_history_total_matches,
    match_history_total_wins, match_history_total_losses,
    statistics_kd_ratio, statistics_avg_score, statistics_mvp_count, play_style
)
SELECT
    CAST(NULLIF(TRIM(player_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(user_id), '') AS UNSIGNED),
    NULLIF(TRIM(gaming_id), ''),
    NULLIF(TRIM(primary_game), ''),
    CAST(NULLIF(TRIM(skill_rating), '') AS DECIMAL(6,2)),
    NULLIF(TRIM(ranking_tier), ''),
    CAST(NULLIF(TRIM(achievements), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(match_history_total_matches), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(match_history_total_wins), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(match_history_total_losses), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(statistics_kd_ratio), '') AS DECIMAL(4,2)),
    CAST(NULLIF(TRIM(statistics_avg_score), '') AS DECIMAL(8,2)),
    CAST(NULLIF(TRIM(statistics_mvp_count), '') AS UNSIGNED),
    NULLIF(TRIM(play_style), '')
FROM stg_player_profiles
ORDER BY CAST(NULLIF(TRIM(player_id), '') AS UNSIGNED);

-- Row count verification
SELECT 'player_profiles row count' AS validation,
    (SELECT COUNT(*) FROM stg_player_profiles) AS staging_count,
    (SELECT COUNT(*) FROM player_profiles) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_player_profiles) = (SELECT COUNT(*) FROM player_profiles)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- -----------------------
-- 4. TEAM_MANAGEMENT
-- -----------------------

-- pre validation checks

-- NULL check
SELECT 'team_management NULL check' AS validation,
    SUM(CASE WHEN team_id IS NULL THEN 1 ELSE 0 END) AS null_team_id,
    SUM(CASE WHEN team_name IS NULL THEN 1 ELSE 0 END) AS null_team_name,
    SUM(CASE WHEN captain_player_id IS NULL THEN 1 ELSE 0 END) AS null_captain,
    SUM(CASE WHEN city IS NULL or city = ' ' THEN 1 ELSE 0 END) AS null_city,
    SUM(CASE WHEN state IS NULL or state = ' ' THEN 1 ELSE 0 END) AS null_state
FROM stg_team_management;
 
-- Duplicate PK check
SELECT 'team_management duplicate PK' AS validation, team_id, COUNT(*) AS cnt
FROM stg_team_management
GROUP BY team_id HAVING COUNT(*) > 1;
 
-- FK reference check
SELECT 'team_management FK orphan check' AS validation, COUNT(*) AS orphan_count
FROM stg_team_management s
LEFT JOIN player_profiles p ON CAST(s.captain_player_id AS UNSIGNED) = p.player_id
WHERE p.player_id IS NULL;
 
-- Domain check
SELECT 'team_management domain check' AS validation,
    SUM(CASE WHEN team_tier NOT IN ('Tier 1', 'Tier 2', 'Tier 3') THEN 1 ELSE 0 END) AS bad_tier,
    SUM(CASE WHEN current_game NOT IN ('BGMI', 'Valorant', 'Free Fire MAX', 'Call of Duty Mobile', 'CS2', 'EA FC 26') THEN 1 ELSE 0 END) AS bad_game,
    SUM(CASE WHEN status NOT IN ('Active', 'Inactive') THEN 1 ELSE 0 END) AS bad_status
FROM stg_team_management;

-- INSERT into final table
INSERT INTO team_management (
    team_id, team_name, city, state, team_tier, current_game,
    captain_player_id, team_statistics_wins, team_statistics_losses,
    status, created_date
)
SELECT
    CAST(NULLIF(TRIM(team_id), '') AS UNSIGNED),
    NULLIF(TRIM(team_name), ''),
    NULLIF(TRIM(city), ''),
    NULLIF(TRIM(state), ''),
    NULLIF(TRIM(team_tier), ''),
    NULLIF(TRIM(current_game), ''),
    CAST(NULLIF(TRIM(captain_player_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(team_statistics_wins), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(team_statistics_losses), '') AS UNSIGNED),
    NULLIF(TRIM(status), ''),
    STR_TO_DATE(NULLIF(TRIM(created_date), ''), '%Y-%m-%d')
FROM stg_team_management
ORDER BY CAST(NULLIF(TRIM(team_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'team_management row count' AS validation,
    (SELECT COUNT(*) FROM stg_team_management) AS staging_count,
    (SELECT COUNT(*) FROM team_management) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_team_management) = (SELECT COUNT(*) FROM team_management)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- -------------------------
-- 5. TEAM_PLAYER_MAP
-- -------------------------

-- pre validation checks

-- NULL check
SELECT 'team_player_map NULL check' AS validation,
    SUM(CASE WHEN team_player_map_id IS NULL THEN 1 ELSE 0 END) AS null_map_id,
    SUM(CASE WHEN team_id IS NULL THEN 1 ELSE 0 END) AS null_team_id,
    SUM(CASE WHEN player_id IS NULL THEN 1 ELSE 0 END) AS null_player_id,
    SUM(CASE WHEN player_team_role IS NULL or player_team_role = ' ' THEN 1 ELSE 0 END) AS null_player_team_role,
    SUM(CASE WHEN joined_date IS NULL or joined_date = ' ' THEN 1 ELSE 0 END) AS null_joined_date
FROM stg_team_player_map;
 
-- Duplicate PK check
SELECT 'team_player_map duplicate PK' AS validation, team_player_map_id, COUNT(*) AS cnt
FROM stg_team_player_map
GROUP BY team_player_map_id HAVING COUNT(*) > 1;
 
-- FK reference checks
SELECT 'team_player_map FK orphan (team)' AS validation, COUNT(*) AS orphan_count
FROM stg_team_player_map s
LEFT JOIN team_management t ON CAST(s.team_id AS UNSIGNED) = t.team_id
WHERE t.team_id IS NULL;
 
SELECT 'team_player_map FK orphan (player)' AS validation, COUNT(*) AS orphan_count
FROM stg_team_player_map s
LEFT JOIN player_profiles p ON CAST(s.player_id AS UNSIGNED) = p.player_id
WHERE p.player_id IS NULL;
 
-- Composite unique check — (team_id, player_id) must be unique
SELECT 'team_player_map composite unique check' AS validation, team_id, player_id, COUNT(*) AS cnt
FROM stg_team_player_map
GROUP BY team_id, player_id HAVING COUNT(*) > 1;
 
-- Domain check
SELECT 'team_player_map domain check' AS validation,
    SUM(CASE WHEN player_team_role NOT IN ('Captain', 'Support', 'IGL', 'Sniper', 'Entry') THEN 1 ELSE 0 END) AS bad_role,
    SUM(CASE WHEN is_active NOT IN ('0', '1') THEN 1 ELSE 0 END) AS bad_is_active,
    SUM(CASE WHEN CAST(lineup_order AS UNSIGNED) NOT BETWEEN 1 AND 5 THEN 1 ELSE 0 END) AS bad_lineup_order
FROM stg_team_player_map;
 
-- INSERT into final table
INSERT INTO team_player_map (
    team_player_map_id, team_id, player_id, player_team_role,
    is_active, lineup_order, joined_date
)
SELECT
    CAST(NULLIF(TRIM(team_player_map_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(team_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_id), '') AS UNSIGNED),
    NULLIF(TRIM(player_team_role), ''),
    CAST(NULLIF(TRIM(is_active), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(lineup_order), '') AS UNSIGNED),
    STR_TO_DATE(NULLIF(TRIM(joined_date), ''), '%Y-%m-%d')
FROM stg_team_player_map
ORDER BY CAST(NULLIF(TRIM(team_player_map_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'team_player_map row count' AS validation,
    (SELECT COUNT(*) FROM stg_team_player_map) AS staging_count,
    (SELECT COUNT(*) FROM team_player_map) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_team_player_map) = (SELECT COUNT(*) FROM team_player_map)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- -------------------------
-- 6. TEAM_PLAYER_SUMMARY
-- -------------------------

-- pre validation checks

-- NULL check
SELECT 'team_player_summary NULL check' AS validation,
    SUM(CASE WHEN team_id IS NULL OR TRIM(team_id) = '' THEN 1 ELSE 0 END) AS null_team_id,
    SUM(CASE WHEN team_name IS NULL OR TRIM(team_name) = '' THEN 1 ELSE 0 END) AS null_team_name,
    SUM(CASE WHEN captain_player_id IS NULL OR TRIM(captain_player_id) = '' THEN 1 ELSE 0 END) AS null_captain,
    SUM(CASE WHEN state IS NULL OR TRIM(state) = '' THEN 1 ELSE 0 END) AS null_state,
    SUM(CASE WHEN player_1_id IS NULL OR TRIM(player_1_id) = '' THEN 1 ELSE 0 END) AS null_player_1_id,
    SUM(CASE WHEN player_2_id IS NULL OR TRIM(player_2_id) = '' THEN 1 ELSE 0 END) AS null_player_2_id,
    SUM(CASE WHEN player_3_id IS NULL OR TRIM(player_3_id) = '' THEN 1 ELSE 0 END) AS null_player_3_id,
    SUM(CASE WHEN player_4_id IS NULL OR TRIM(player_4_id) = '' THEN 1 ELSE 0 END) AS null_player_4_id,
    SUM(CASE WHEN player_5_id IS NULL OR TRIM(player_5_id) = '' THEN 1 ELSE 0 END) AS null_player_5_id
FROM stg_team_player_summary;
 
-- Duplicate check
SELECT 'team_player_summary duplicate' AS validation, team_id, COUNT(*) AS cnt
FROM stg_team_player_summary
GROUP BY team_id HAVING COUNT(*) > 1;

-- FK reference checks
SELECT 'team_player_summary FK orphan (team)' AS validation, COUNT(*) AS orphan_count
FROM stg_team_player_summary s
LEFT JOIN team_management t ON CAST(NULLIF(TRIM(s.team_id), '') AS UNSIGNED) = t.team_id
WHERE t.team_id IS NULL;
 
SELECT 'team_player_summary FK orphan (captain)' AS validation, COUNT(*) AS orphan_count
FROM stg_team_player_summary s
LEFT JOIN player_profiles p ON CAST(NULLIF(TRIM(s.captain_player_id), '') AS UNSIGNED) = p.player_id
WHERE p.player_id IS NULL;
 
-- INSERT into final table
INSERT INTO team_player_summary (
    team_id, team_name, players_count, captain_player_id,
    player_1_id, player_2_id, player_3_id, player_4_id, player_5_id,
    current_game, state
)
SELECT
    CAST(NULLIF(TRIM(team_id), '') AS UNSIGNED),
    NULLIF(TRIM(team_name), ''),
    CAST(NULLIF(TRIM(players_count), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(captain_player_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_1_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_2_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_3_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_4_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_5_id), '') AS UNSIGNED),
    NULLIF(TRIM(current_game), ''),
    NULLIF(TRIM(state), '')
FROM stg_team_player_summary
ORDER BY CAST(NULLIF(TRIM(team_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'team_player_summary row count' AS validation,
    (SELECT COUNT(*) FROM stg_team_player_summary) AS staging_count,
    (SELECT COUNT(*) FROM team_player_summary) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_team_player_summary) = (SELECT COUNT(*) FROM team_player_summary)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- -------------------------
-- 7. TOURNAMENT_MANAGEMENT
-- -------------------------

-- pre validation checks

-- NULL check
SELECT 'tournament NULL check' AS validation,
    SUM(CASE WHEN tournament_id IS NULL OR TRIM(tournament_id) = '' THEN 1 ELSE 0 END) AS null_tourn_id,
    SUM(CASE WHEN create_tournament_name IS NULL OR TRIM(create_tournament_name) = '' THEN 1 ELSE 0 END) AS null_name,
    SUM(CASE WHEN create_tournament_organizer_user_id IS NULL OR TRIM(create_tournament_organizer_user_id) = '' THEN 1 ELSE 0 END) AS null_organizer,
    SUM(CASE WHEN region IS NULL OR TRIM(region) = '' THEN 1 ELSE 0 END) AS null_region,
    SUM(CASE WHEN max_participants IS NULL OR TRIM(max_participants) = '' THEN 1 ELSE 0 END) AS null_max_participants
FROM stg_tournament_management;
 
-- Duplicate PK check
SELECT 'tournament duplicate PK' AS validation, tournament_id, COUNT(*) AS cnt
FROM stg_tournament_management
GROUP BY tournament_id HAVING COUNT(*) > 1;
 
-- FK orphan check
SELECT 'tournament FK orphan check' AS validation, COUNT(*) AS orphan_count
FROM stg_tournament_management s
LEFT JOIN user_management u ON CAST(NULLIF(TRIM(s.create_tournament_organizer_user_id), '') AS UNSIGNED) = u.user_id
WHERE u.user_id IS NULL;

-- Domain check
SELECT 'tournament domain check' AS validation,
    SUM(CASE WHEN TRIM(game_title) NOT IN ('BGMI', 'Valorant', 'Free Fire MAX', 'Call of Duty Mobile', 'CS2', 'EA FC 26') THEN 1 ELSE 0 END) AS bad_game,
    SUM(CASE WHEN TRIM(set_rules_format) NOT IN ('Single Elimination', 'Double Elimination', 'Round Robin', 'Swiss') THEN 1 ELSE 0 END) AS bad_format,
    SUM(CASE WHEN TRIM(bracket_generation_type) NOT IN ('Auto Bracket', 'Manual Bracket') THEN 1 ELSE 0 END) AS bad_bracket,
    SUM(CASE WHEN TRIM(registration_management_status) NOT IN ('Open', 'Closed', 'Full', 'Live', 'Completed') THEN 1 ELSE 0 END) AS bad_reg_status,
    SUM(CASE WHEN TRIM(participant_type) NOT IN ('Solo', 'Team') THEN 1 ELSE 0 END) AS bad_participant,
    SUM(CASE WHEN TRIM(event_mode) NOT IN ('Online', 'LAN') THEN 1 ELSE 0 END) AS bad_event_mode
FROM stg_tournament_management;
 
-- Date logic check — end must be after start
SELECT 'tournament date logic' AS validation, COUNT(*) AS bad_dates
FROM stg_tournament_management
WHERE STR_TO_DATE(NULLIF(TRIM(schedule_matches_end_ts), ''), '%Y-%m-%d %H:%i:%s')
   <= STR_TO_DATE(NULLIF(TRIM(schedule_matches_start_ts), ''), '%Y-%m-%d %H:%i:%s');
 
-- INSERT into final table
INSERT INTO tournament_management (
    tournament_id, create_tournament_name, create_tournament_organizer_user_id,
    game_title, region, set_rules_format,
    schedule_matches_start_ts, schedule_matches_end_ts,
    bracket_generation_type, entry_fee_per_player_inr, prize_pool_setup_inr,
    registration_management_status, participant_type, event_mode, max_participants
)
SELECT
    CAST(NULLIF(TRIM(tournament_id), '') AS UNSIGNED),
    NULLIF(TRIM(create_tournament_name), ''),
    CAST(NULLIF(TRIM(create_tournament_organizer_user_id), '') AS UNSIGNED),
    NULLIF(TRIM(game_title), ''),
    NULLIF(TRIM(region), ''),
    NULLIF(TRIM(set_rules_format), ''),
    STR_TO_DATE(NULLIF(TRIM(schedule_matches_start_ts), ''), '%Y-%m-%d %H:%i:%s'),
    STR_TO_DATE(NULLIF(TRIM(schedule_matches_end_ts), ''), '%Y-%m-%d %H:%i:%s'),
    NULLIF(TRIM(bracket_generation_type), ''),
    CAST(NULLIF(TRIM(entry_fee_per_player_inr), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(prize_pool_setup_inr), '') AS DECIMAL(12,2)),
    NULLIF(TRIM(registration_management_status), ''),
    NULLIF(TRIM(participant_type), ''),
    NULLIF(TRIM(event_mode), ''),
    CAST(NULLIF(TRIM(max_participants), '') AS UNSIGNED)
FROM stg_tournament_management
ORDER BY CAST(NULLIF(TRIM(tournament_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'tournament row count' AS validation,
    (SELECT COUNT(*) FROM stg_tournament_management) AS staging_count,
    (SELECT COUNT(*) FROM tournament_management) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_tournament_management) = (SELECT COUNT(*) FROM tournament_management)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- -------------------------
-- 8. MATCHMAKING_SYSTEM
-- -------------------------

-- pre validation checks

-- NULL check
SELECT 'matchmaking NULL check' AS validation,
    SUM(CASE WHEN match_id IS NULL OR TRIM(match_id) = '' THEN 1 ELSE 0 END) AS null_match_id,
    SUM(CASE WHEN tournament_id IS NULL OR TRIM(tournament_id) = '' THEN 1 ELSE 0 END) AS null_tournament_id,
    SUM(CASE WHEN team_a_id IS NULL OR TRIM(team_a_id) = '' THEN 1 ELSE 0 END) AS null_team_a,
    SUM(CASE WHEN team_b_id IS NULL OR TRIM(team_b_id) = '' THEN 1 ELSE 0 END) AS null_team_b,
    SUM(CASE WHEN winning_team_id IS NULL OR TRIM(winning_team_id) = '' THEN 1 ELSE 0 END) AS null_winner
FROM stg_matchmaking_system;
 
-- Duplicate PK check
SELECT 'matchmaking duplicate PK' AS validation, match_id, COUNT(*) AS cnt
FROM stg_matchmaking_system
GROUP BY match_id HAVING COUNT(*) > 1;
 
-- FK orphan checks
SELECT 'matchmaking FK orphan (tournament)' AS validation, COUNT(*) AS orphan_count
FROM stg_matchmaking_system s
LEFT JOIN tournament_management t ON CAST(NULLIF(TRIM(s.tournament_id), '') AS UNSIGNED) = t.tournament_id
WHERE t.tournament_id IS NULL;
 
SELECT 'matchmaking FK orphan (game_mode)' AS validation, COUNT(*) AS orphan_count
FROM stg_matchmaking_system s
LEFT JOIN game_mode_rules g ON NULLIF(TRIM(s.game_mode), '') = g.game_mode
WHERE g.game_mode IS NULL;
 
SELECT 'matchmaking FK orphan (team_a)' AS validation, COUNT(*) AS orphan_count
FROM stg_matchmaking_system s
LEFT JOIN team_management t ON CAST(NULLIF(TRIM(s.team_a_id), '') AS UNSIGNED) = t.team_id
WHERE t.team_id IS NULL;
 
SELECT 'matchmaking FK orphan (team_b)' AS validation, COUNT(*) AS orphan_count
FROM stg_matchmaking_system s
LEFT JOIN team_management t ON CAST(NULLIF(TRIM(s.team_b_id), '') AS UNSIGNED) = t.team_id
WHERE t.team_id IS NULL;
 
SELECT 'matchmaking FK orphan (winner)' AS validation, COUNT(*) AS orphan_count
FROM stg_matchmaking_system s
LEFT JOIN team_management t ON CAST(NULLIF(TRIM(s.winning_team_id), '') AS UNSIGNED) = t.team_id
WHERE t.team_id IS NULL;
 
-- Business rule — team_a =! team_b
SELECT 'matchmaking self-play check' AS validation, COUNT(*) AS self_play_count
FROM stg_matchmaking_system
WHERE TRIM(team_a_id) = TRIM(team_b_id);
 
-- Domain check
SELECT 'matchmaking domain check' AS validation,
    SUM(CASE WHEN TRIM(match_status) NOT IN ('Scheduled', 'Live', 'Completed') THEN 1 ELSE 0 END) AS bad_status,
    SUM(CASE WHEN TRIM(queue_management_status) NOT IN ('Queued', 'Matched', 'Timeout', 'Cancelled') THEN 1 ELSE 0 END) AS bad_queue,
    SUM(CASE WHEN TRIM(network_provider) NOT IN ('Jio', 'Airtel', 'BSNL', 'ACT') THEN 1 ELSE 0 END) AS bad_network,
    SUM(CASE WHEN TRIM(server_region) NOT IN ('Asia', 'India South', 'India West') THEN 1 ELSE 0 END) AS bad_region,
    SUM(CASE WHEN TRIM(match_type) NOT IN ('Ranked', 'Tournament') THEN 1 ELSE 0 END) AS bad_type
FROM stg_matchmaking_system;
 
-- INSERT into final table
INSERT INTO matchmaking_system (
    match_id, tournament_id, game_mode, match_status, scheduled_ts,
    team_a_id, team_b_id, winning_team_id,
    latency_optimization_ms, queue_management_status, queue_management_wait_seconds,
    network_provider, server_region, match_type
)
SELECT
    CAST(NULLIF(TRIM(match_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(tournament_id), '') AS UNSIGNED),
    NULLIF(TRIM(game_mode), ''),
    NULLIF(TRIM(match_status), ''),
    STR_TO_DATE(NULLIF(TRIM(scheduled_ts), ''), '%Y-%m-%d %H:%i:%s'),
    CAST(NULLIF(TRIM(team_a_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(team_b_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(winning_team_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(latency_optimization_ms), '') AS UNSIGNED),
    NULLIF(TRIM(queue_management_status), ''),
    CAST(NULLIF(TRIM(queue_management_wait_seconds), '') AS UNSIGNED),
    NULLIF(TRIM(network_provider), ''),
    NULLIF(TRIM(server_region), ''),
    NULLIF(TRIM(match_type), '')
FROM stg_matchmaking_system
ORDER BY CAST(NULLIF(TRIM(match_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'matchmaking row count' AS validation,
    (SELECT COUNT(*) FROM stg_matchmaking_system) AS staging_count,
    (SELECT COUNT(*) FROM matchmaking_system) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_matchmaking_system) = (SELECT COUNT(*) FROM matchmaking_system)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- -------------------------
-- 9. MATCH_TEAM_LINEUP
-- -------------------------

-- pre validation checks

-- NULL check
SELECT 'lineup NULL check' AS validation,
    SUM(CASE WHEN lineup_id IS NULL OR TRIM(lineup_id) = '' THEN 1 ELSE 0 END) AS null_lineup_id,
    SUM(CASE WHEN match_id IS NULL OR TRIM(match_id) = '' THEN 1 ELSE 0 END) AS null_match_id,
    SUM(CASE WHEN team_id IS NULL OR TRIM(team_id) = '' THEN 1 ELSE 0 END)         AS null_team_id,
    SUM(CASE WHEN player_id IS NULL OR TRIM(player_id) = '' THEN 1 ELSE 0 END)     AS null_player_id,
    SUM(CASE WHEN game_mode IS NULL OR TRIM(game_mode) = '' THEN 1 ELSE 0 END)     AS null_game_mode
FROM stg_match_team_lineup;
 
-- Duplicate PK check
SELECT 'lineup duplicate PK' AS validation, lineup_id, COUNT(*) AS cnt
FROM stg_match_team_lineup
GROUP BY lineup_id HAVING COUNT(*) > 1;
 
-- FK orphan checks
SELECT 'lineup FK orphan (match)' AS validation, COUNT(*) AS orphan_count
FROM stg_match_team_lineup s
LEFT JOIN matchmaking_system m ON CAST(NULLIF(TRIM(s.match_id), '') AS UNSIGNED) = m.match_id
WHERE m.match_id IS NULL;
 
SELECT 'lineup FK orphan (team)' AS validation, COUNT(*) AS orphan_count
FROM stg_match_team_lineup s
LEFT JOIN team_management t ON CAST(NULLIF(TRIM(s.team_id), '') AS UNSIGNED) = t.team_id
WHERE t.team_id IS NULL;
 
SELECT 'lineup FK orphan (player)' AS validation, COUNT(*) AS orphan_count
FROM stg_match_team_lineup s
LEFT JOIN player_profiles p ON CAST(NULLIF(TRIM(s.player_id), '') AS UNSIGNED) = p.player_id
WHERE p.player_id IS NULL;
 
SELECT 'lineup FK orphan (game_mode)' AS validation, COUNT(*) AS orphan_count
FROM stg_match_team_lineup s
LEFT JOIN game_mode_rules g ON NULLIF(TRIM(s.game_mode), '') = g.game_mode
WHERE g.game_mode IS NULL;
 
-- Composite unique check
SELECT 'lineup composite unique' AS validation, match_id, team_id, player_slot_no, COUNT(*) AS cnt
FROM stg_match_team_lineup
GROUP BY match_id, team_id, player_slot_no HAVING COUNT(*) > 1;
 
-- Domain check
SELECT 'lineup domain check' AS validation,
    SUM(CASE WHEN TRIM(lineup_role) NOT IN ('Captain', 'Entry', 'IGL', 'Player', 'Sniper', 'Solo', 'Support') THEN 1 ELSE 0 END) AS bad_role,
    SUM(CASE WHEN TRIM(is_starting_player) NOT IN ('0', '1') THEN 1 ELSE 0 END) AS bad_starting,
    SUM(CASE WHEN TRIM(lineup_side) NOT IN ('Team A', 'Team B') THEN 1 ELSE 0 END) AS bad_side
FROM stg_match_team_lineup;
 
-- INSERT into final table
INSERT INTO match_team_lineup (
    lineup_id, match_id, team_id, player_id, player_slot_no,
    lineup_role, is_starting_player, game_mode, lineup_side
)
SELECT
    CAST(NULLIF(TRIM(lineup_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(match_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(team_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_slot_no), '') AS UNSIGNED),
    NULLIF(TRIM(lineup_role), ''),
    CAST(NULLIF(TRIM(is_starting_player), '') AS UNSIGNED),
    NULLIF(TRIM(game_mode), ''),
    NULLIF(TRIM(lineup_side), '')
FROM stg_match_team_lineup
ORDER BY CAST(NULLIF(TRIM(lineup_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'match_team_lineup row count' AS validation,
    (SELECT COUNT(*) FROM stg_match_team_lineup) AS staging_count,
    (SELECT COUNT(*) FROM match_team_lineup) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_match_team_lineup) = (SELECT COUNT(*) FROM match_team_lineup)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- -------------------------
-- 10. LEADERBOARD_SYSTEM
-- -------------------------

-- pre validation checks

-- NULL check
SELECT 'leaderboard NULL check' AS validation,
    SUM(CASE WHEN leaderboard_id IS NULL OR TRIM(leaderboard_id) = '' THEN 1 ELSE 0 END) AS null_lb_id,
    SUM(CASE WHEN player_id IS NULL OR TRIM(player_id) = '' THEN 1 ELSE 0 END) AS null_player_id,
    SUM(CASE WHEN team_id IS NULL OR TRIM(team_id) = '' THEN 1 ELSE 0 END) AS null_team_id,
    SUM(CASE WHEN season_name IS NULL OR TRIM(season_name) = '' THEN 1 ELSE 0 END) AS null_season_name,
    SUM(CASE WHEN region IS NULL OR TRIM(region) = '' THEN 1 ELSE 0 END) AS null_region
FROM stg_leaderboard_system;
 
-- Duplicate PK check
SELECT 'leaderboard duplicate PK' AS validation, leaderboard_id, COUNT(*) AS cnt
FROM stg_leaderboard_system
GROUP BY leaderboard_id HAVING COUNT(*) > 1;
 
-- FK orphan checks
SELECT 'leaderboard FK orphan (player)' AS validation, COUNT(*) AS orphan_count
FROM stg_leaderboard_system s
LEFT JOIN player_profiles p ON CAST(NULLIF(TRIM(s.player_id), '') AS UNSIGNED) = p.player_id
WHERE p.player_id IS NULL;
 
SELECT 'leaderboard FK orphan (team)' AS validation, COUNT(*) AS orphan_count
FROM stg_leaderboard_system s
LEFT JOIN team_management t ON CAST(NULLIF(TRIM(s.team_id), '') AS UNSIGNED) = t.team_id
WHERE t.team_id IS NULL;
 
-- Domain check
SELECT 'leaderboard domain check' AS validation,
    SUM(CASE WHEN TRIM(game_title) NOT IN ('BGMI', 'Valorant', 'Free Fire MAX', 'Call of Duty Mobile', 'CS2', 'EA FC 26') THEN 1 ELSE 0 END) AS bad_game
FROM stg_leaderboard_system;
 
-- INSERT into final table
INSERT INTO leaderboard_system (
    leaderboard_id, player_id, team_id, season_name, game_title,
    global_rankings, regional_rankings, season_rankings,
    player_statistics_kd_ratio, player_statistics_total_points,
    team_rankings, region
)
SELECT
    CAST(NULLIF(TRIM(leaderboard_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(team_id), '') AS UNSIGNED),
    NULLIF(TRIM(season_name), ''),
    NULLIF(TRIM(game_title), ''),
    CAST(NULLIF(TRIM(global_rankings), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(regional_rankings), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(season_rankings), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_statistics_kd_ratio), '') AS DECIMAL(4,2)),
    CAST(NULLIF(TRIM(player_statistics_total_points), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(team_rankings), '') AS UNSIGNED),
    NULLIF(TRIM(region), '')
FROM stg_leaderboard_system
ORDER BY CAST(NULLIF(TRIM(leaderboard_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'leaderboard row count' AS validation,
    (SELECT COUNT(*) FROM stg_leaderboard_system) AS staging_count,
    (SELECT COUNT(*) FROM leaderboard_system) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_leaderboard_system) = (SELECT COUNT(*) FROM leaderboard_system)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- -------------------------
-- 11. LIVESTREAM
-- -------------------------

-- pre validation checks

-- NULL check
SELECT 'livestream NULL check' AS validation,
    SUM(CASE WHEN stream_id IS NULL OR TRIM(stream_id) = '' THEN 1 ELSE 0 END) AS null_stream_id,
    SUM(CASE WHEN match_id IS NULL OR TRIM(match_id) = '' THEN 1 ELSE 0 END) AS null_match_id,
    SUM(CASE WHEN tournament_id IS NULL OR TRIM(tournament_id) = '' THEN 1 ELSE 0 END) AS null_tourn_id,
    SUM(CASE WHEN stream_start_ts IS NULL OR TRIM(stream_start_ts) = '' THEN 1 ELSE 0 END) AS null_stream_start_ts
FROM stg_livestream;
 
-- Duplicate PK check
SELECT 'livestream duplicate PK' AS validation, stream_id, COUNT(*) AS cnt
FROM stg_livestream
GROUP BY stream_id HAVING COUNT(*) > 1;

SELECT 'livestream session duplicate' AS validation, stream_session_id, COUNT(*) AS cnt
FROM stg_livestream
GROUP BY stream_session_id HAVING COUNT(*) > 1;

-- FK orphan checks
SELECT 'livestream FK orphan (match)' AS validation, COUNT(*) AS orphan_count
FROM stg_livestream s
LEFT JOIN matchmaking_system m ON CAST(NULLIF(TRIM(s.match_id), '') AS UNSIGNED) = m.match_id
WHERE m.match_id IS NULL;
 
SELECT 'livestream FK orphan (tournament)' AS validation, COUNT(*) AS orphan_count
FROM stg_livestream s
LEFT JOIN tournament_management t ON CAST(NULLIF(TRIM(s.tournament_id), '') AS UNSIGNED) = t.tournament_id
WHERE t.tournament_id IS NULL;
 
-- Domain check
SELECT 'livestream domain check' AS validation,
    SUM(CASE WHEN TRIM(stream_platform) NOT IN ('YouTube', 'Twitch', 'Loco', 'Rooter') THEN 1 ELSE 0 END) AS bad_platform,
    SUM(CASE WHEN TRIM(stream_status) NOT IN ('Live', 'Ended', 'Scheduled') THEN 1 ELSE 0 END) AS bad_status
FROM stg_livestream;
 
-- INSERT into final table
INSERT INTO livestream (
    stream_id, match_id, tournament_id, stream_platform, stream_status,
    stream_start_ts, video_streaming_peak_viewers, spectator_chat_messages,
    match_recording_available, watch_minutes, stream_session_id
)
SELECT
    CAST(NULLIF(TRIM(stream_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(match_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(tournament_id), '') AS UNSIGNED),
    NULLIF(TRIM(stream_platform), ''),
    NULLIF(TRIM(stream_status), ''),
    STR_TO_DATE(NULLIF(TRIM(stream_start_ts), ''), '%Y-%m-%d %H:%i:%s'),
    CAST(NULLIF(TRIM(video_streaming_peak_viewers), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(spectator_chat_messages), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(match_recording_available), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(watch_minutes), '') AS UNSIGNED),
    NULLIF(TRIM(stream_session_id), '')
FROM stg_livestream
ORDER BY CAST(NULLIF(TRIM(stream_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'livestream row count' AS validation,
    (SELECT COUNT(*) FROM stg_livestream) AS staging_count,
    (SELECT COUNT(*) FROM livestream) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_livestream) = (SELECT COUNT(*) FROM livestream)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- --------------------------
-- 12. PRIZE_PAYMENTS_SYSTEM
-- --------------------------

-- pre validation checks

-- NULL check
SELECT 'payments NULL check' AS validation,
    SUM(CASE WHEN payment_id IS NULL OR TRIM(payment_id) = '' THEN 1 ELSE 0 END)       AS null_payment_id,
    SUM(CASE WHEN user_id IS NULL OR TRIM(user_id) = '' THEN 1 ELSE 0 END)             AS null_user_id,
    SUM(CASE WHEN tournament_id IS NULL OR TRIM(tournament_id) = '' THEN 1 ELSE 0 END) AS null_tourn_id,
    SUM(CASE WHEN game_mode IS NULL OR TRIM(game_mode) = '' THEN 1 ELSE 0 END)         AS null_game_mode,
    SUM(CASE WHEN transaction_history_ts IS NULL OR TRIM(transaction_history_ts) = '' THEN 1 ELSE 0 END) AS null_transaction_history_ts
FROM stg_prize_payments_system;
 
-- Duplicate PK check
SELECT 'payments duplicate PK' AS validation, payment_id, COUNT(*) AS cnt
FROM stg_prize_payments_system
GROUP BY payment_id HAVING COUNT(*) > 1;
 
-- FK orphan checks
SELECT 'payments FK orphan (user)' AS validation, COUNT(*) AS orphan_count
FROM stg_prize_payments_system s
LEFT JOIN user_management u ON CAST(NULLIF(TRIM(s.user_id), '') AS UNSIGNED) = u.user_id
WHERE u.user_id IS NULL;
 
SELECT 'payments FK orphan (tournament)' AS validation, COUNT(*) AS orphan_count
FROM stg_prize_payments_system s
LEFT JOIN tournament_management t ON CAST(NULLIF(TRIM(s.tournament_id), '') AS UNSIGNED) = t.tournament_id
WHERE t.tournament_id IS NULL;
 
SELECT 'payments FK orphan (team — non-NULL only)' AS validation, COUNT(*) AS orphan_count
FROM stg_prize_payments_system s
LEFT JOIN team_management t ON CAST(NULLIF(TRIM(s.team_id), '') AS UNSIGNED) = t.team_id
WHERE NULLIF(TRIM(s.team_id), '') IS NOT NULL AND t.team_id IS NULL;
 
SELECT 'payments FK orphan (game_mode)' AS validation, COUNT(*) AS orphan_count
FROM stg_prize_payments_system s
LEFT JOIN game_mode_rules g ON NULLIF(TRIM(s.game_mode), '') = g.game_mode
WHERE g.game_mode IS NULL;
 
-- Domain check
SELECT 'payments domain check' AS validation,
    SUM(CASE WHEN TRIM(payment_type) NOT IN ('Individual', 'Team') THEN 1 ELSE 0 END) AS bad_pay_type,
    SUM(CASE WHEN TRIM(wallet_management_method) NOT IN ('UPI', 'Card', 'Paytm', 'PhonePe', 'Bank Transfer', 'Wallet') THEN 1 ELSE 0 END) AS bad_wallet,
    SUM(CASE WHEN TRIM(wallet_management_txn_type) NOT IN ('Credit', 'Debit') THEN 1 ELSE 0 END) AS bad_txn_type,
    SUM(CASE WHEN TRIM(transaction_history_status) NOT IN ('Success', 'Failed', 'Pending') THEN 1 ELSE 0 END) AS bad_txn_status,
    SUM(CASE WHEN TRIM(payment_gateway) NOT IN ('Razorpay', 'Cashfree', 'Stripe') THEN 1 ELSE 0 END) AS bad_gateway,
    SUM(CASE WHEN TRIM(revenue_category) NOT IN ('Entry Fee', 'Refund', 'Subscription', 'Topup') THEN 1 ELSE 0 END) AS bad_revenue_cat
FROM stg_prize_payments_system;
 
-- Business rule — Individual = NULL team, Team = valid team
SELECT 'payments business rule' AS validation,
    SUM(CASE WHEN TRIM(payment_type) = 'Individual' AND NULLIF(TRIM(team_id), '') IS NOT NULL THEN 1 ELSE 0 END) AS individual_with_team,
    SUM(CASE WHEN TRIM(payment_type) = 'Team' AND NULLIF(TRIM(team_id), '') IS NULL THEN 1 ELSE 0 END) AS team_without_team
FROM stg_prize_payments_system;
 
-- INSERT into final table
INSERT INTO prize_payments_system (
    payment_id, user_id, tournament_id, team_id, payment_type,
    game_mode, players_count_applied, entry_fee_per_player_inr,
    base_amount_calculated_inr, tax_calculation_gst_inr,
    payment_processing_total_amount_inr, wallet_management_method,
    wallet_management_txn_type, transaction_history_status,
    transaction_history_ts, payment_gateway, revenue_category
)
SELECT
    CAST(NULLIF(TRIM(payment_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(user_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(tournament_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(team_id), '') AS UNSIGNED),
    NULLIF(TRIM(payment_type), ''),
    NULLIF(TRIM(game_mode), ''),
    CAST(NULLIF(TRIM(players_count_applied), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(entry_fee_per_player_inr), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(base_amount_calculated_inr), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(tax_calculation_gst_inr), '') AS DECIMAL(10,2)),
    CAST(NULLIF(TRIM(payment_processing_total_amount_inr), '') AS DECIMAL(10,2)),
    NULLIF(TRIM(wallet_management_method), ''),
    NULLIF(TRIM(wallet_management_txn_type), ''),
    NULLIF(TRIM(transaction_history_status), ''),
    STR_TO_DATE(NULLIF(TRIM(transaction_history_ts), ''), '%Y-%m-%d %H:%i:%s'),
    NULLIF(TRIM(payment_gateway), ''),
    NULLIF(TRIM(revenue_category), '')
FROM stg_prize_payments_system
ORDER BY CAST(NULLIF(TRIM(payment_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'prize_payments row count' AS validation,
    (SELECT COUNT(*) FROM stg_prize_payments_system) AS staging_count,
    (SELECT COUNT(*) FROM prize_payments_system) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_prize_payments_system) = (SELECT COUNT(*) FROM prize_payments_system)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- --------------------------
-- 13. ANTICHEAT_SYSTEM
-- --------------------------

-- pre validation checks

-- NULL check
SELECT 'anticheat NULL check' AS validation,
    SUM(CASE WHEN case_id IS NULL OR TRIM(case_id) = '' THEN 1 ELSE 0 END) AS null_case_id,
    SUM(CASE WHEN player_id IS NULL OR TRIM(player_id) = '' THEN 1 ELSE 0 END) AS null_player_id,
    SUM(CASE WHEN match_id IS NULL OR TRIM(match_id) = '' THEN 1 ELSE 0 END) AS null_match_id,
    SUM(CASE WHEN device_type IS NULL OR TRIM(device_type) = '' THEN 1 ELSE 0 END) AS null_device_type
FROM stg_anticheat_system;
 
-- Duplicate PK check
SELECT 'anticheat duplicate PK' AS validation, case_id, COUNT(*) AS cnt
FROM stg_anticheat_system
GROUP BY case_id HAVING COUNT(*) > 1;
 
-- FK orphan checks
SELECT 'anticheat FK orphan (player)' AS validation, COUNT(*) AS orphan_count
FROM stg_anticheat_system s
LEFT JOIN player_profiles p ON CAST(NULLIF(TRIM(s.player_id), '') AS UNSIGNED) = p.player_id
WHERE p.player_id IS NULL;
 
SELECT 'anticheat FK orphan (match)' AS validation, COUNT(*) AS orphan_count
FROM stg_anticheat_system s
LEFT JOIN matchmaking_system m ON CAST(NULLIF(TRIM(s.match_id), '') AS UNSIGNED) = m.match_id
WHERE m.match_id IS NULL;
 
-- Domain check
SELECT 'anticheat domain check' AS validation,
    SUM(CASE WHEN TRIM(real_time_cheat_detection_type) NOT IN ('Aimbot', 'Wallhack', 'Speedhack', 'Account Sharing', 'Smurfing', 'Third-party Tool') THEN 1 ELSE 0 END) AS bad_cheat,
    SUM(CASE WHEN TRIM(ban_management_action) NOT IN ('Warning', 'Temporary', 'Permanent', 'Review') THEN 1 ELSE 0 END) AS bad_ban,
    SUM(CASE WHEN TRIM(case_status) NOT IN ('Open', 'Resolved', 'Reviewed', 'False Positive') THEN 1 ELSE 0 END) AS bad_status,
    SUM(CASE WHEN TRIM(device_type) NOT IN ('Mobile', 'PC', 'Emulator') THEN 1 ELSE 0 END) AS bad_device
FROM stg_anticheat_system;
 
-- Range check — risk score 0-100
SELECT 'anticheat risk range' AS validation, COUNT(*) AS out_of_range
FROM stg_anticheat_system
WHERE CAST(NULLIF(TRIM(behavior_monitoring_risk_score), '') AS DECIMAL(5,2)) NOT BETWEEN 0 AND 100;
 
-- INSERT into final table
INSERT INTO anticheat_system (
    case_id, player_id, match_id, real_time_cheat_detection_type,
    behavior_monitoring_risk_score, device_verification, ban_management_action,
    fair_play_system_flag, case_status, detected_ts, device_type
)
SELECT
    CAST(NULLIF(TRIM(case_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(player_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(match_id), '') AS UNSIGNED),
    NULLIF(TRIM(real_time_cheat_detection_type), ''),
    CAST(NULLIF(TRIM(behavior_monitoring_risk_score), '') AS DECIMAL(5,2)),
    CAST(NULLIF(TRIM(device_verification), '') AS UNSIGNED),
    NULLIF(TRIM(ban_management_action), ''),
    CAST(NULLIF(TRIM(fair_play_system_flag), '') AS UNSIGNED),
    NULLIF(TRIM(case_status), ''),
    STR_TO_DATE(NULLIF(TRIM(detected_ts), ''), '%Y-%m-%d %H:%i:%s'),
    NULLIF(TRIM(device_type), '')
FROM stg_anticheat_system
ORDER BY CAST(NULLIF(TRIM(case_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'anticheat row count' AS validation,
    (SELECT COUNT(*) FROM stg_anticheat_system) AS staging_count,
    (SELECT COUNT(*) FROM anticheat_system) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_anticheat_system) = (SELECT COUNT(*) FROM anticheat_system)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- --------------------------
-- 14. NOTIFICATION_SYSTEM
-- --------------------------

-- pre validation checks

-- NULL check
SELECT 'notification NULL check' AS validation,
    SUM(CASE WHEN notification_id IS NULL OR TRIM(notification_id) = '' THEN 1 ELSE 0 END) AS null_notif_id,
    SUM(CASE WHEN user_id IS NULL OR TRIM(user_id) = '' THEN 1 ELSE 0 END) AS null_user_id,
    SUM(CASE WHEN related_tournament_id IS NULL OR TRIM(related_tournament_id) = '' THEN 1 ELSE 0 END) AS null_tourn_id,
    SUM(CASE WHEN related_match_id IS NULL OR TRIM(related_match_id) = '' THEN 1 ELSE 0 END) AS null_match_id,
    SUM(CASE WHEN match_reminders IS NULL OR TRIM(match_reminders) = '' THEN 1 ELSE 0 END) AS null_match_reminders,
    SUM(CASE WHEN tournament_updates IS NULL OR TRIM(tournament_updates) = '' THEN 1 ELSE 0 END) AS null_tournament_updates,
    SUM(CASE WHEN results_notification IS NULL OR TRIM(results_notification) = '' THEN 1 ELSE 0 END) AS null_results_notification,
    SUM(CASE WHEN system_alerts IS NULL OR TRIM(system_alerts) = '' THEN 1 ELSE 0 END) AS null_system_alerts
FROM stg_notification_system;
 
-- Duplicate PK check
SELECT 'notification duplicate PK' AS validation, notification_id, COUNT(*) AS cnt
FROM stg_notification_system
GROUP BY notification_id HAVING COUNT(*) > 1;
 
-- FK orphan checks
SELECT 'notification FK orphan (user)' AS validation, COUNT(*) AS orphan_count
FROM stg_notification_system s
LEFT JOIN user_management u ON CAST(NULLIF(TRIM(s.user_id), '') AS UNSIGNED) = u.user_id
WHERE u.user_id IS NULL;
 
SELECT 'notification FK orphan (tournament)' AS validation, COUNT(*) AS orphan_count
FROM stg_notification_system s
LEFT JOIN tournament_management t ON CAST(NULLIF(TRIM(s.related_tournament_id), '') AS UNSIGNED) = t.tournament_id
WHERE t.tournament_id IS NULL;
 
SELECT 'notification FK orphan (match)' AS validation, COUNT(*) AS orphan_count
FROM stg_notification_system s
LEFT JOIN matchmaking_system m ON CAST(NULLIF(TRIM(s.related_match_id), '') AS UNSIGNED) = m.match_id
WHERE m.match_id IS NULL;
 
-- Domain check
SELECT 'notification domain check' AS validation,
    SUM(CASE WHEN TRIM(notification_type) NOT IN ('Match Reminder', 'Tournament Update', 'Result', 'System Alert') THEN 1 ELSE 0 END) AS bad_type,
    SUM(CASE WHEN TRIM(channel) NOT IN ('Push', 'Email', 'SMS', 'In-App') THEN 1 ELSE 0 END) AS bad_channel,
    SUM(CASE WHEN TRIM(delivery_status) NOT IN ('Delivered', 'Failed', 'Opened') THEN 1 ELSE 0 END) AS bad_delivery,
    SUM(CASE WHEN TRIM(priority) NOT IN ('Low', 'Medium', 'High') THEN 1 ELSE 0 END) AS bad_priority
FROM stg_notification_system;
 
-- INSERT into final table
INSERT INTO notification_system (
    notification_id, user_id, notification_type,
    related_tournament_id, related_match_id,
    match_reminders, tournament_updates, results_notification, system_alerts,
    channel, sent_ts, delivery_status, priority
)
SELECT
    CAST(NULLIF(TRIM(notification_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(user_id), '') AS UNSIGNED),
    NULLIF(TRIM(notification_type), ''),
    CAST(NULLIF(TRIM(related_tournament_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(related_match_id), '') AS UNSIGNED),
    NULLIF(TRIM(match_reminders), ''),
    NULLIF(TRIM(tournament_updates), ''),
    NULLIF(TRIM(results_notification), ''),
    NULLIF(TRIM(system_alerts), ''),
    NULLIF(TRIM(channel), ''),
    STR_TO_DATE(NULLIF(TRIM(sent_ts), ''), '%Y-%m-%d %H:%i:%s'),
    NULLIF(TRIM(delivery_status), ''),
    NULLIF(TRIM(priority), '')
FROM stg_notification_system
ORDER BY CAST(NULLIF(TRIM(notification_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'notification row count' AS validation,
    (SELECT COUNT(*) FROM stg_notification_system) AS staging_count,
    (SELECT COUNT(*) FROM notification_system) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_notification_system) = (SELECT COUNT(*) FROM notification_system)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- --------------------------
-- 15. ADMIN_DASHBOARD
-- --------------------------

-- pre validation checks

-- NULL check
SELECT 'admin_dashboard NULL check' AS validation,
    SUM(CASE WHEN admin_dashboard_id IS NULL OR TRIM(admin_dashboard_id) = '' THEN 1 ELSE 0 END) AS null_id,
    SUM(CASE WHEN report_date IS NULL OR TRIM(report_date) = '' THEN 1 ELSE 0 END) AS null_date,
    SUM(CASE WHEN fraud_detection_risk_level IS NULL OR TRIM(fraud_detection_risk_level) = '' THEN 1 ELSE 0 END) AS null_risk,
    SUM(CASE WHEN user_management_total_users IS NULL OR TRIM(user_management_total_users) = '' THEN 1 ELSE 0 END) AS null_user_management_total_users,
    SUM(CASE WHEN tournament_control_total_tournaments IS NULL OR TRIM(tournament_control_total_tournaments) = '' THEN 1 ELSE 0 END) AS null_tournament_control_total_tournaments
FROM stg_admin_dashboard;
 
-- Duplicate PK check
SELECT 'admin_dashboard duplicate PK' AS validation, admin_dashboard_id, COUNT(*) AS cnt
FROM stg_admin_dashboard
GROUP BY admin_dashboard_id HAVING COUNT(*) > 1;
 
-- Duplicate report_date check (UNIQUE)
SELECT 'admin_dashboard duplicate date' AS validation, report_date, COUNT(*) AS cnt
FROM stg_admin_dashboard
GROUP BY report_date HAVING COUNT(*) > 1;
 
-- Domain check
SELECT 'admin_dashboard domain check' AS validation,
    SUM(CASE WHEN TRIM(fraud_detection_risk_level) NOT IN ('Low', 'Medium', 'High') THEN 1 ELSE 0 END) AS bad_risk
FROM stg_admin_dashboard;
 
-- INSERT into final table
INSERT INTO admin_dashboard (
    admin_dashboard_id, report_date,
    user_management_total_users, tournament_control_total_tournaments,
    payment_entry_fee_revenue_inr, platform_commission_inr,
    sponsorship_revenue_inr, ad_revenue_inr, revenue_tracking_total_inr,
    fraud_detection_cases, platform_analytics_daily_active_users,
    platform_analytics_live_viewers, fraud_detection_risk_level,
    page_views, disputes_count
)
SELECT
    CAST(NULLIF(TRIM(admin_dashboard_id), '') AS UNSIGNED),
    STR_TO_DATE(NULLIF(TRIM(report_date), ''), '%Y-%m-%d'),
    CAST(NULLIF(TRIM(user_management_total_users), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(tournament_control_total_tournaments), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(payment_entry_fee_revenue_inr), '') AS DECIMAL(12,2)),
    CAST(NULLIF(TRIM(platform_commission_inr), '') AS DECIMAL(12,2)),
    CAST(NULLIF(TRIM(sponsorship_revenue_inr), '') AS DECIMAL(12,2)),
    CAST(NULLIF(TRIM(ad_revenue_inr), '') AS DECIMAL(12,2)),
    CAST(NULLIF(TRIM(revenue_tracking_total_inr), '') AS DECIMAL(12,2)),
    CAST(NULLIF(TRIM(fraud_detection_cases), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(platform_analytics_daily_active_users), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(platform_analytics_live_viewers), '') AS UNSIGNED),
    NULLIF(TRIM(fraud_detection_risk_level), ''),
    CAST(NULLIF(TRIM(page_views), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(disputes_count), '') AS UNSIGNED)
FROM stg_admin_dashboard
ORDER BY CAST(NULLIF(TRIM(admin_dashboard_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'admin_dashboard row count' AS validation,
    (SELECT COUNT(*) FROM stg_admin_dashboard) AS staging_count,
    (SELECT COUNT(*) FROM admin_dashboard) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_admin_dashboard) = (SELECT COUNT(*) FROM admin_dashboard)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;




-- -----------------------------
-- 16. SPONSORSHIP_ADVERTISING
-- -----------------------------

-- pre validation checks

-- NULL check
SELECT 'sponsorship NULL check' AS validation,
    SUM(CASE WHEN campaign_id IS NULL OR TRIM(campaign_id) = '' THEN 1 ELSE 0 END) AS null_campaign_id,
    SUM(CASE WHEN tournament_id IS NULL OR TRIM(tournament_id) = '' THEN 1 ELSE 0 END) AS null_tourn_id,
    SUM(CASE WHEN brand_partnerships_sponsor_name IS NULL OR TRIM(brand_partnerships_sponsor_name) = '' THEN 1 ELSE 0 END) AS null_brand_partnerships_sponsor_name
FROM stg_sponsorship_advertising;
 
-- Duplicate PK check
SELECT 'sponsorship duplicate PK' AS validation, campaign_id, COUNT(*) AS cnt
FROM stg_sponsorship_advertising
GROUP BY campaign_id HAVING COUNT(*) > 1;
 
-- FK orphan check
SELECT 'sponsorship FK orphan (tournament)' AS validation, COUNT(*) AS orphan_count
FROM stg_sponsorship_advertising s
LEFT JOIN tournament_management t ON CAST(NULLIF(TRIM(s.tournament_id), '') AS UNSIGNED) = t.tournament_id
WHERE t.tournament_id IS NULL;
 
-- Domain check
SELECT 'sponsorship domain check' AS validation,
    SUM(CASE WHEN TRIM(ad_campaigns_type) NOT IN ('Banner', 'Video Ad', 'Social Promo', 'Sponsor Booth', 'Giveaway') THEN 1 ELSE 0 END) AS bad_ad_type,
    SUM(CASE WHEN TRIM(sponsor_banners_placement) NOT IN ('Stream Overlay', 'Homepage Banner', 'App Carousel', 'Tournament Page Banner') THEN 1 ELSE 0 END) AS bad_placement,
    SUM(CASE WHEN TRIM(brand_partnerships_tier) NOT IN ('Platinum', 'Gold', 'Silver') THEN 1 ELSE 0 END) AS bad_tier,
    SUM(CASE WHEN TRIM(promotion_management_offer_type) NOT IN ('Promo Code', 'Giveaway', 'Merch Offer', 'Referral Bonus') THEN 1 ELSE 0 END) AS bad_offer,
    SUM(CASE WHEN TRIM(campaign_status) NOT IN ('Active', 'Paused', 'Completed') THEN 1 ELSE 0 END) AS bad_status
FROM stg_sponsorship_advertising;
 
-- INSERT into final table
INSERT INTO sponsorship_advertising (
    campaign_id, tournament_id, brand_partnerships_sponsor_name,
    ad_campaigns_type, sponsor_banners_placement, brand_partnerships_tier,
    promotion_management_offer_type, impressions, clicks, conversions,
    campaign_cost_inr, campaign_status, ctr_percent,
    ad_revenue_inr, sponsorship_revenue_inr
)
SELECT
    CAST(NULLIF(TRIM(campaign_id), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(tournament_id), '') AS UNSIGNED),
    NULLIF(TRIM(brand_partnerships_sponsor_name), ''),
    NULLIF(TRIM(ad_campaigns_type), ''),
    NULLIF(TRIM(sponsor_banners_placement), ''),
    NULLIF(TRIM(brand_partnerships_tier), ''),
    NULLIF(TRIM(promotion_management_offer_type), ''),
    CAST(NULLIF(TRIM(impressions), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(clicks), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(conversions), '') AS UNSIGNED),
    CAST(NULLIF(TRIM(campaign_cost_inr), '') AS DECIMAL(12,2)),
    NULLIF(TRIM(campaign_status), ''),
    CAST(NULLIF(TRIM(ctr_percent), '') AS DECIMAL(5,2)),
    CAST(NULLIF(TRIM(ad_revenue_inr), '') AS DECIMAL(12,2)),
    CAST(NULLIF(TRIM(sponsorship_revenue_inr), '') AS DECIMAL(12,2))
FROM stg_sponsorship_advertising
ORDER BY CAST(NULLIF(TRIM(campaign_id), '') AS UNSIGNED);
 
-- Row count verification
SELECT 'sponsorship row count' AS validation,
    (SELECT COUNT(*) FROM stg_sponsorship_advertising) AS staging_count,
    (SELECT COUNT(*) FROM sponsorship_advertising) AS final_count,
    CASE
        WHEN (SELECT COUNT(*) FROM stg_sponsorship_advertising) = (SELECT COUNT(*) FROM sponsorship_advertising)
        THEN 'PASS' ELSE 'FAIL'
    END AS status;





-- =============================================
-- FINAL MASTER TABLE ROW COUNT — All 16 Tables
-- =============================================

SELECT 'user_management' AS table_name,
    (SELECT COUNT(*) FROM stg_user_management) AS staging_rows,
    (SELECT COUNT(*) FROM user_management) AS final_rows
UNION ALL SELECT 'game_mode_rules',
    (SELECT COUNT(*) FROM stg_game_mode_rules),
    (SELECT COUNT(*) FROM game_mode_rules)
UNION ALL SELECT 'player_profiles',
    (SELECT COUNT(*) FROM stg_player_profiles),
    (SELECT COUNT(*) FROM player_profiles)
UNION ALL SELECT 'team_management',
    (SELECT COUNT(*) FROM stg_team_management),
    (SELECT COUNT(*) FROM team_management)
UNION ALL SELECT 'team_player_map',
    (SELECT COUNT(*) FROM stg_team_player_map),
    (SELECT COUNT(*) FROM team_player_map)
UNION ALL SELECT 'team_player_summary',
    (SELECT COUNT(*) FROM stg_team_player_summary),
    (SELECT COUNT(*) FROM team_player_summary)
UNION ALL SELECT 'tournament_management',
    (SELECT COUNT(*) FROM stg_tournament_management),
    (SELECT COUNT(*) FROM tournament_management)
UNION ALL SELECT 'matchmaking_system',
    (SELECT COUNT(*) FROM stg_matchmaking_system),
    (SELECT COUNT(*) FROM matchmaking_system)
UNION ALL SELECT 'match_team_lineup',
    (SELECT COUNT(*) FROM stg_match_team_lineup),
    (SELECT COUNT(*) FROM match_team_lineup)
UNION ALL SELECT 'leaderboard_system',
    (SELECT COUNT(*) FROM stg_leaderboard_system),
    (SELECT COUNT(*) FROM leaderboard_system)
UNION ALL SELECT 'livestream',
    (SELECT COUNT(*) FROM stg_livestream),
    (SELECT COUNT(*) FROM livestream)
UNION ALL SELECT 'prize_payments_system',
    (SELECT COUNT(*) FROM stg_prize_payments_system),
    (SELECT COUNT(*) FROM prize_payments_system)
UNION ALL SELECT 'anticheat_system',
    (SELECT COUNT(*) FROM stg_anticheat_system),
    (SELECT COUNT(*) FROM anticheat_system)
UNION ALL SELECT 'notification_system',
    (SELECT COUNT(*) FROM stg_notification_system),
    (SELECT COUNT(*) FROM notification_system)
UNION ALL SELECT 'admin_dashboard',
    (SELECT COUNT(*) FROM stg_admin_dashboard),
    (SELECT COUNT(*) FROM admin_dashboard)
UNION ALL SELECT 'sponsorship_advertising',
    (SELECT COUNT(*) FROM stg_sponsorship_advertising),
    (SELECT COUNT(*) FROM sponsorship_advertising);
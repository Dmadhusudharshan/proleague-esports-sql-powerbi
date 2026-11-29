-- ==============================================
-- ProLeague Esports & Gaming Platform Database
-- SQL DDL Scripts — Database & Table Creation
-- Database : MySQL 8.0+
-- ==============================================


CREATE DATABASE IF NOT EXISTS proLeague_esports;
USE proLeague_esports;



-- ---------------------
-- 1. user management
-- ---------------------

CREATE TABLE IF NOT EXISTS user_management (
    user_id                     INT AUTO_INCREMENT PRIMARY KEY,
    first_name                  VARCHAR(50) NOT NULL,
    last_name                   VARCHAR(50) NOT NULL,
    user_registration_email     VARCHAR(100) NOT NULL UNIQUE,
    phone                       VARCHAR(15) NOT NULL,
    date_of_birth               DATE NOT NULL,
    registration_date           DATE NOT NULL,
    last_login_ts               DATETIME,
    login_logout_status         VARCHAR(20) NOT NULL CHECK (login_logout_status IN ('Success', 'Failed', 'Logged Out')),
    profile_management_status   VARCHAR(20) NOT NULL CHECK (profile_management_status IN ('Complete', 'Partial', 'Updated')),
    age_verification            TINYINT NOT NULL DEFAULT 0 CHECK (age_verification IN (0, 1)),
    account_security_method     VARCHAR(20) NOT NULL CHECK (account_security_method IN ('OTP', 'Authenticator', 'Google', 'Discord', 'Password')),
    two_factor_authentication   TINYINT NOT NULL DEFAULT 0 CHECK (two_factor_authentication IN (0, 1)),
    account_status              VARCHAR(20) NOT NULL DEFAULT 'Active' CHECK (account_status IN ('Active', 'Inactive', 'Suspended')),
    user_role                   VARCHAR(20) NOT NULL CHECK (user_role IN ('Player', 'Admin', 'Organizer', 'Sponsor', 'Spectator')),
    city                        VARCHAR(50) NOT NULL,
    state                       VARCHAR(50) NOT NULL,
    country                     VARCHAR(50) NOT NULL DEFAULT 'India',
    created_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Indexes
    INDEX idx_user_role             (user_role),
    INDEX idx_user_account_status   (account_status),
    INDEX idx_user_state            (state),
    INDEX idx_user_reg_date         (registration_date)
 );
 

 

-- ------------------
-- 2.player profiles
-- ------------------

CREATE TABLE player_profiles (
    player_id                       INT AUTO_INCREMENT PRIMARY KEY,
    user_id                         INT NOT NULL UNIQUE,
    gaming_id                       VARCHAR(30) NOT NULL UNIQUE,
    primary_game                    VARCHAR(50) NOT NULL CHECK (primary_game IN ('BGMI', 'Valorant', 'Free Fire MAX', 'Call of Duty Mobile', 'CS2', 'EA FC 26')),
    skill_rating                    DECIMAL(6,2) NOT NULL CHECK (skill_rating >= 0),
    ranking_tier                    VARCHAR(20) NOT NULL CHECK (ranking_tier IN ('Bronze', 'Silver', 'Gold', 'Platinum', 'Diamond', 'Immortal', 'Conqueror')),
    achievements                    INT NOT NULL DEFAULT 0 CHECK (achievements >= 0),
    match_history_total_matches     INT NOT NULL DEFAULT 0 CHECK (match_history_total_matches >= 0),
    match_history_total_wins        INT NOT NULL DEFAULT 0 CHECK (match_history_total_wins >= 0),
    match_history_total_losses      INT NOT NULL DEFAULT 0 CHECK (match_history_total_losses >= 0),
    statistics_kd_ratio             DECIMAL(4,2) NOT NULL CHECK (statistics_kd_ratio >= 0),
    statistics_avg_score            DECIMAL(8,2) NOT NULL CHECK (statistics_avg_score >= 0),
    statistics_mvp_count            INT NOT NULL DEFAULT 0 CHECK (statistics_mvp_count >= 0),
    play_style                      VARCHAR(20) NOT NULL CHECK (play_style IN ('Aggressive', 'Support', 'IGL', 'Sniper', 'Entry Fragger')),
    created_at                      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Foreign Keys
    FOREIGN KEY (user_id) REFERENCES user_management (user_id) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_player_primary_game   (primary_game),
    INDEX idx_player_ranking_tier   (ranking_tier),
    INDEX idx_player_skill_rating   (skill_rating)
 );
 
 
 
 
-- -----------------
-- 3.team management
-- -----------------

CREATE TABLE IF NOT EXISTS team_management (
    team_id                     INT AUTO_INCREMENT  PRIMARY KEY,
    team_name                   VARCHAR(100) NOT NULL UNIQUE,
    city                        VARCHAR(50) NOT NULL,
    state                       VARCHAR(50) NOT NULL,
    team_tier                   VARCHAR(20) NOT NULL CHECK (team_tier IN ('Tier 1', 'Tier 2', 'Tier 3')),
    current_game                VARCHAR(50) NOT NULL CHECK (current_game IN ('BGMI', 'Valorant', 'Free Fire MAX', 'Call of Duty Mobile', 'CS2', 'EA FC 26')),
    captain_player_id           INT NOT NULL,
    team_statistics_wins        INT NOT NULL DEFAULT 0 CHECK (team_statistics_wins >= 0),
    team_statistics_losses      INT NOT NULL DEFAULT 0 CHECK (team_statistics_losses >= 0),
    status                      VARCHAR(20) NOT NULL DEFAULT 'Active' CHECK (status IN ('Active', 'Inactive')),
    created_date                DATE NOT NULL,
    created_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Foreign Keys 
    FOREIGN KEY (captain_player_id) REFERENCES player_profiles (player_id) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_team_tier             (team_tier),
    INDEX idx_team_status           (status),
    INDEX idx_team_current_game     (current_game),
    INDEX idx_team_state            (state)
 
);




-- -------------------
-- 4. team_player_map 
-- -------------------

CREATE TABLE team_player_map (
    team_player_map_id          INT AUTO_INCREMENT  PRIMARY KEY,
    team_id                     INT NOT NULL,
    player_id                   INT NOT NULL,
    player_team_role            VARCHAR(20) NOT NULL CHECK (player_team_role IN ('Captain', 'Support', 'IGL', 'Sniper', 'Entry')),
    is_active                   TINYINT NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1)),
    lineup_order                INT NOT NULL CHECK (lineup_order BETWEEN 1 AND 5),
    joined_date                 DATE NOT NULL,
    created_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- unique constraint
	UNIQUE KEY uq_team_player (team_id, player_id),
    
    -- Foreign Keys (CASCADE — bridge rows are meaningless without their parent)
    FOREIGN KEY (team_id)   REFERENCES team_management (team_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (player_id) REFERENCES player_profiles (player_id) ON DELETE CASCADE ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_tpm_player_active (player_id, is_active)
 );




-- -----------------------
-- 5. team_player_summary 
-- -----------------------

CREATE TABLE IF NOT EXISTS team_player_summary (
    team_player_summary_id      INT AUTO_INCREMENT PRIMARY KEY,
    team_id                     INT NOT NULL UNIQUE,
    team_name                   VARCHAR(100) NOT NULL,
    players_count               INT NOT NULL DEFAULT 5 CHECK (players_count BETWEEN 1 AND 5),
    captain_player_id           INT NOT NULL,
    player_1_id                 INT NOT NULL,
    player_2_id                 INT NOT NULL,
    player_3_id                 INT NOT NULL,
    player_4_id                 INT NOT NULL,
    player_5_id                 INT NOT NULL,
    current_game                VARCHAR(50) NOT NULL CHECK (current_game IN ('BGMI', 'Valorant', 'Free Fire MAX', 'Call of Duty Mobile', 'CS2', 'EA FC 26')),
    state                       VARCHAR(50) NOT NULL,
    created_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- foreign keys
    FOREIGN KEY (team_id) REFERENCES team_management(team_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (captain_player_id) REFERENCES player_profiles(player_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    
    -- indexes
    INDEX idx_tps_captain  (captain_player_id),
	INDEX idx_tps_player_1 (player_1_id),
	INDEX idx_tps_player_2 (player_2_id),
    INDEX idx_tps_player_3 (player_3_id),
    INDEX idx_tps_player_4 (player_4_id),
    INDEX idx_tps_player_5 (player_5_id)
 );




-- --------------------
-- 6. game_mode_rules
-- --------------------

CREATE TABLE IF NOT EXISTS game_mode_rules (
    game_mode_id                INT AUTO_INCREMENT PRIMARY KEY,
    game_mode                   VARCHAR(10) NOT NULL UNIQUE CHECK (game_mode IN ('Solo', 'Duo', 'Squad', '5v5')),
    min_players_per_team        INT NOT NULL CHECK (min_players_per_team >= 1),
    max_players_per_team        INT NOT NULL CHECK (max_players_per_team >= 1),
    payment_level               VARCHAR(25) NOT NULL CHECK (payment_level IN ('Individual', 'Team', 'Team or Individual')),
    description                 TEXT NULL,
    created_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
 ); 




-- --------------------------
-- 7. tournament_management
-- --------------------------

CREATE TABLE IF NOT EXISTS tournament_management (
    tournament_id                           INT AUTO_INCREMENT  PRIMARY KEY,
    create_tournament_name                  VARCHAR(100) NOT NULL,
    create_tournament_organizer_user_id     INT NOT NULL,
    game_title                              VARCHAR(50) NOT NULL CHECK (game_title IN ('BGMI', 'Valorant', 'Free Fire MAX', 'Call of Duty Mobile', 'CS2', 'EA FC 26')),
    region                                  VARCHAR(30) NOT NULL,
    set_rules_format                        VARCHAR(30) NOT NULL CHECK (set_rules_format IN ('Single Elimination', 'Double Elimination', 'Round Robin', 'Swiss')),
    schedule_matches_start_ts               DATETIME NOT NULL,
    schedule_matches_end_ts                 DATETIME NOT NULL,
    bracket_generation_type                 VARCHAR(30) NOT NULL CHECK (bracket_generation_type IN ('Auto Bracket', 'Manual Bracket')),
    entry_fee_per_player_inr                DECIMAL(10,2) NOT NULL CHECK (entry_fee_per_player_inr >= 0),
    prize_pool_setup_inr                    DECIMAL(12,2) NOT NULL CHECK (prize_pool_setup_inr >= 0),
    registration_management_status          VARCHAR(20) NOT NULL DEFAULT 'Open' CHECK (registration_management_status IN ('Open', 'Closed', 'Full')),
    participant_type                        VARCHAR(20) NOT NULL CHECK (participant_type IN ('Solo', 'Team')),
    event_mode                              VARCHAR(20) NOT NULL CHECK (event_mode IN ('Online', 'LAN')),
    max_participants                        INT NOT NULL CHECK (max_participants > 0),
    created_at                              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    -- Date Logic Check
    CHECK (schedule_matches_end_ts > schedule_matches_start_ts),
 
    -- Foreign Keys
    FOREIGN KEY (create_tournament_organizer_user_id) REFERENCES user_management (user_id) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_tourn_game_title      (game_title),
    INDEX idx_tourn_region          (region),
    INDEX idx_tourn_reg_status      (registration_management_status),
    INDEX idx_tourn_event_mode      (event_mode),
    INDEX idx_tourn_start_ts        (schedule_matches_start_ts)
 );
 
-- altering registraion management status
ALTER TABLE tournament_management 
ADD CONSTRAINT tournament_management_chk_6 
CHECK (registration_management_status IN ('Open', 'Closed', 'Live', 'Completed', 'Full'));




-- -----------------------
-- 8. matchmaking system
-- -----------------------

CREATE TABLE IF NOT EXISTS matchmaking_system (
    match_id                        INT AUTO_INCREMENT PRIMARY KEY,
    tournament_id                   INT NOT NULL,
    game_mode                       VARCHAR(10) NOT NULL,
    match_status                    VARCHAR(20) NOT NULL CHECK (match_status IN ('Scheduled', 'Live', 'Completed')),
    scheduled_ts                    DATETIME NOT NULL,
    team_a_id                       INT NOT NULL,
    team_b_id                       INT NOT NULL,
    winning_team_id                 INT NOT NULL,
    latency_optimization_ms         INT NOT NULL CHECK (latency_optimization_ms >= 0),
    queue_management_status         VARCHAR(20) NOT NULL CHECK (queue_management_status IN ('Queued', 'Matched', 'Timeout', 'Cancelled')),
    queue_management_wait_seconds   INT NOT NULL CHECK (queue_management_wait_seconds >= 0),
    network_provider                VARCHAR(30) NOT NULL CHECK (network_provider IN ('Jio', 'Airtel', 'BSNL', 'ACT')),
    server_region                   VARCHAR(30) NOT NULL CHECK (server_region IN ('Asia', 'India South', 'India West')),
    match_type                      VARCHAR(20) NOT NULL CHECK (match_type IN ('Ranked', 'Tournament')),
    created_at                      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Foreign Keys
    FOREIGN KEY (tournament_id) REFERENCES tournament_management (tournament_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (game_mode) REFERENCES game_mode_rules (game_mode) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (team_a_id) REFERENCES team_management (team_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (team_b_id) REFERENCES team_management (team_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (winning_team_id) REFERENCES team_management (team_id) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_match_tournament      (tournament_id),
    INDEX idx_match_game_mode       (game_mode),
    INDEX idx_match_status          (match_status),
    INDEX idx_match_scheduled_ts    (scheduled_ts),
    INDEX idx_match_type            (match_type),
    INDEX idx_match_team_a          (team_a_id),
    INDEX idx_match_team_b          (team_b_id),
    INDEX idx_match_winner          (winning_team_id)
 );

-- team cannot play against itself
DELIMITER //

CREATE TRIGGER trg_match_team_check_insert
BEFORE INSERT ON matchmaking_system
FOR EACH ROW
BEGIN
    IF NEW.team_a_id = NEW.team_b_id THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'team_a_id and team_b_id cannot be the same team';
    END IF;
END //

CREATE TRIGGER trg_match_team_check_update
BEFORE UPDATE ON matchmaking_system
FOR EACH ROW
BEGIN
    IF NEW.team_a_id = NEW.team_b_id THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'team_a_id and team_b_id cannot be the same team';
    END IF;
END //

DELIMITER ;




-- -----------------------
-- 9. match_team_lineup
-- -----------------------

CREATE TABLE IF NOT EXISTS match_team_lineup (
    lineup_id                   INT AUTO_INCREMENT  PRIMARY KEY,
    match_id                    INT NOT NULL,
    team_id                     INT NOT NULL,
    player_id                   INT NOT NULL,
    player_slot_no              INT NOT NULL CHECK (player_slot_no BETWEEN 1 AND 5),
    lineup_role                 VARCHAR(20) NOT NULL CHECK (lineup_role IN ('Captain', 'Entry', 'IGL', 'Player', 'Sniper', 'Solo', 'Support')),
    is_starting_player          TINYINT NOT NULL DEFAULT 1 CHECK (is_starting_player IN (0, 1)),
    game_mode                   VARCHAR(10) NOT NULL,
    lineup_side                 VARCHAR(10) NOT NULL CHECK (lineup_side IN ('Team A', 'Team B')),
    created_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	
    -- composite unique:
	UNIQUE KEY uq_lineup_match_team_slot (match_id, team_id, player_slot_no),

    -- Foreign Keys (CASCADE for match — lineup is meaningless without the match)
    FOREIGN KEY (match_id)   REFERENCES matchmaking_system (match_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (team_id)    REFERENCES team_management (team_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (player_id)  REFERENCES player_profiles (player_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (game_mode)  REFERENCES game_mode_rules (game_mode) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_lineup_match_team     (match_id, team_id),
    INDEX idx_lineup_player         (player_id),
    INDEX idx_lineup_game_mode      (game_mode)
 );




-- -----------------------
-- 10. leaderboard_system
-- -----------------------

CREATE TABLE IF NOT EXISTS leaderboard_system (
    leaderboard_id                  INT AUTO_INCREMENT  PRIMARY KEY,
    player_id                       INT NOT NULL,
    team_id                         INT NOT NULL,
    season_name                     VARCHAR(30) NOT NULL,
    game_title                      VARCHAR(50) NOT NULL CHECK (game_title IN ('BGMI', 'Valorant', 'Free Fire MAX', 'Call of Duty Mobile', 'CS2', 'EA FC 26')),
    global_rankings                 INT NOT NULL CHECK (global_rankings >= 1),
    regional_rankings               INT NOT NULL CHECK (regional_rankings >= 1),
    season_rankings                 INT NOT NULL CHECK (season_rankings >= 1),
    player_statistics_kd_ratio      DECIMAL(4,2) NOT NULL CHECK (player_statistics_kd_ratio >= 0),
    player_statistics_total_points  INT NOT NULL CHECK (player_statistics_total_points >= 0),
    team_rankings                   INT NOT NULL CHECK (team_rankings >= 1),
    region                          VARCHAR(30) NOT NULL,
    created_at                      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Foreign Keys
    FOREIGN KEY (player_id) REFERENCES player_profiles (player_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (team_id)   REFERENCES team_management (team_id) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_lb_player             (player_id),
    INDEX idx_lb_team               (team_id),
    INDEX idx_lb_season_game        (season_name, game_title),
    INDEX idx_lb_global_rank        (global_rankings),
    INDEX idx_lb_region             (region)
 );




-- ------------------
-- 11. livestream
-- ------------------

CREATE TABLE IF NOT EXISTS livestream (
    stream_id                       INT AUTO_INCREMENT  PRIMARY KEY,
    match_id                        INT NOT NULL,
    tournament_id                   INT NOT NULL,
    stream_platform                 VARCHAR(30) NOT NULL CHECK (stream_platform IN ('YouTube', 'Twitch', 'Loco', 'Rooter')),
    stream_status                   VARCHAR(20) NOT NULL CHECK (stream_status IN ('Live', 'Ended', 'Scheduled')),
    stream_start_ts                 DATETIME NOT NULL,
    video_streaming_peak_viewers    INT NOT NULL DEFAULT 0 CHECK (video_streaming_peak_viewers >= 0),
    spectator_chat_messages         INT NOT NULL DEFAULT 0 CHECK (spectator_chat_messages >= 0),
    match_recording_available       TINYINT NOT NULL DEFAULT 0 CHECK (match_recording_available IN (0, 1)),
    watch_minutes                   INT NOT NULL DEFAULT 0 CHECK (watch_minutes >= 0),
    stream_session_id               VARCHAR(20) NOT NULL UNIQUE,
    created_at                      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Foreign Keys 
    FOREIGN KEY (match_id) REFERENCES matchmaking_system (match_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (tournament_id) REFERENCES tournament_management (tournament_id) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_stream_match          (match_id),
    INDEX idx_stream_tournament     (tournament_id),
    INDEX idx_stream_platform       (stream_platform),
    INDEX idx_stream_status         (stream_status)
 );




-- --------------------------
-- 12. prize_payments_system
-- --------------------------

CREATE TABLE IF NOT EXISTS prize_payments_system (
    payment_id                              INT AUTO_INCREMENT PRIMARY KEY,
    user_id                                 INT NOT NULL,
    tournament_id                           INT NOT NULL,
    team_id                                 INT NULL,
    payment_type                            VARCHAR(20) NOT NULL CHECK (payment_type IN ('Individual', 'Team')),
    game_mode                               VARCHAR(10) NOT NULL,
    players_count_applied                   INT NOT NULL CHECK (players_count_applied IN (1, 2, 4, 5)),
    entry_fee_per_player_inr                DECIMAL(10,2) NOT NULL CHECK (entry_fee_per_player_inr >= 0),
    base_amount_calculated_inr              DECIMAL(10,2) NOT NULL CHECK (base_amount_calculated_inr >= 0),
    tax_calculation_gst_inr                 DECIMAL(10,2) NOT NULL CHECK (tax_calculation_gst_inr >= 0),
    payment_processing_total_amount_inr     DECIMAL(10,2) NOT NULL CHECK (payment_processing_total_amount_inr >= 0),
    wallet_management_method                VARCHAR(30) NOT NULL CHECK (wallet_management_method IN ('UPI', 'Card', 'Paytm', 'PhonePe', 'Bank Transfer', 'Wallet')),
    wallet_management_txn_type              VARCHAR(20) NOT NULL CHECK (wallet_management_txn_type IN ('Credit', 'Debit')),
    transaction_history_status              VARCHAR(20) NOT NULL CHECK (transaction_history_status IN ('Success', 'Failed', 'Pending')),
    transaction_history_ts                  DATETIME NOT NULL,
    payment_gateway                         VARCHAR(30) NOT NULL CHECK (payment_gateway IN ('Razorpay', 'Cashfree', 'Stripe')),
    revenue_category                        VARCHAR(30) NOT NULL CHECK (revenue_category IN ('Entry Fee', 'Refund', 'Subscription', 'Topup')),
    created_at                              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Foreign Keys
    FOREIGN KEY (user_id) REFERENCES user_management (user_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (tournament_id) REFERENCES tournament_management (tournament_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (team_id) REFERENCES team_management (team_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (game_mode) REFERENCES game_mode_rules (game_mode) ON DELETE RESTRICT ON UPDATE CASCADE,

    -- Indexes
    INDEX idx_pay_user              (user_id),
    INDEX idx_pay_tournament        (tournament_id),
    INDEX idx_pay_team              (team_id),
    INDEX idx_pay_game_mode         (game_mode),
    INDEX idx_pay_status            (transaction_history_status),
    INDEX idx_pay_type              (payment_type),
    INDEX idx_pay_txn_ts            (transaction_history_ts),
    INDEX idx_pay_revenue_cat       (revenue_category)
 );
 
 
 
 
-- ------------------------
-- 13. anticheat_system
-- ------------------------

CREATE TABLE IF NOT EXISTS anticheat_system (
    case_id                             INT AUTO_INCREMENT  PRIMARY KEY,
    player_id                           INT NOT NULL,
    match_id                            INT NOT NULL,
    real_time_cheat_detection_type      VARCHAR(30) NOT NULL CHECK (real_time_cheat_detection_type IN ('Aimbot', 'Wallhack', 'Speedhack', 'Account Sharing', 'Smurfing', 'Third-party Tool')),
    behavior_monitoring_risk_score      DECIMAL(5,2) NOT NULL CHECK (behavior_monitoring_risk_score BETWEEN 0 AND 100),
    device_verification                 TINYINT NOT NULL CHECK (device_verification IN (0, 1)),
    ban_management_action               VARCHAR(30) NOT NULL CHECK (ban_management_action IN ('Warning', 'Temporary', 'Permanent', 'Review')),
    fair_play_system_flag               TINYINT NOT NULL CHECK (fair_play_system_flag IN (0, 1)),
    case_status                         VARCHAR(20) NOT NULL CHECK (case_status IN ('Open', 'Resolved', 'Reviewed', 'False Positive')),
    detected_ts                         DATETIME NOT NULL,
    device_type                         VARCHAR(20) NOT NULL CHECK (device_type IN ('Mobile', 'PC', 'Emulator')),
    created_at                          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Foreign Keys
    FOREIGN KEY (player_id) REFERENCES player_profiles (player_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (match_id) REFERENCES matchmaking_system (match_id) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_ac_player             (player_id),
    INDEX idx_ac_match              (match_id),
    INDEX idx_ac_case_status        (case_status),
    INDEX idx_ac_risk_score         (behavior_monitoring_risk_score),
    INDEX idx_ac_ban_action         (ban_management_action),
    INDEX idx_ac_detected_ts        (detected_ts)
 );




-- ------------------------
-- 14. notification_system
-- ------------------------

CREATE TABLE IF NOT EXISTS notification_system (
    notification_id             INT AUTO_INCREMENT  PRIMARY KEY,
    user_id                     INT NOT NULL,
    notification_type           VARCHAR(30) NOT NULL CHECK (notification_type IN ('Match Reminder', 'Tournament Update', 'Result', 'System Alert')),
    related_tournament_id       INT NOT NULL,
    related_match_id            INT NOT NULL,
    match_reminders             VARCHAR(50) NULL,
    tournament_updates          VARCHAR(50) NULL,
    results_notification        VARCHAR(50) NULL,
    system_alerts               VARCHAR(50) NULL,
    channel                     VARCHAR(20) NOT NULL CHECK (channel IN ('Push', 'Email', 'SMS', 'In-App')),
    sent_ts                     DATETIME NOT NULL,
    delivery_status             VARCHAR(20) NOT NULL CHECK (delivery_status IN ('Delivered', 'Failed', 'Opened')),
    priority                    VARCHAR(10) NOT NULL CHECK (priority IN ('Low', 'Medium', 'High')),
    created_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Foreign Keys
    FOREIGN KEY (user_id) REFERENCES user_management (user_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (related_tournament_id) REFERENCES tournament_management (tournament_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (related_match_id) REFERENCES matchmaking_system (match_id) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_notif_user            (user_id),
    INDEX idx_notif_tournament      (related_tournament_id),
    INDEX idx_notif_match           (related_match_id),
    INDEX idx_notif_type            (notification_type),
    INDEX idx_notif_delivery        (delivery_status),
    INDEX idx_notif_sent_ts         (sent_ts),
    INDEX idx_notif_priority        (priority)
 );
 
 
 

-- ---------------------
-- 15. admindashboard
-- ---------------------

CREATE TABLE IF NOT EXISTS admin_dashboard (
    admin_dashboard_id                      INT AUTO_INCREMENT PRIMARY KEY,
    report_date                             DATE NOT NULL UNIQUE,
    user_management_total_users             INT NOT NULL DEFAULT 0 CHECK (user_management_total_users >= 0),
    tournament_control_total_tournaments    INT NOT NULL DEFAULT 0 CHECK (tournament_control_total_tournaments >= 0),
    payment_entry_fee_revenue_inr           DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    platform_commission_inr                 DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    sponsorship_revenue_inr                 DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    ad_revenue_inr                          DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    revenue_tracking_total_inr              DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    fraud_detection_cases                   INT NOT NULL DEFAULT 0 CHECK (fraud_detection_cases >= 0),
    platform_analytics_daily_active_users   INT NOT NULL DEFAULT 0 CHECK (platform_analytics_daily_active_users >= 0),
    platform_analytics_live_viewers         INT NOT NULL DEFAULT 0 CHECK (platform_analytics_live_viewers >= 0),
    fraud_detection_risk_level              VARCHAR(20) NOT NULL CHECK (fraud_detection_risk_level IN ('Low', 'Medium', 'High')),
    page_views                              INT NOT NULL DEFAULT 0 CHECK (page_views >= 0),
    disputes_count                          INT NOT NULL DEFAULT 0 CHECK (disputes_count >= 0),
    created_at                              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                              DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Indexes
    INDEX idx_admin_report_date     (report_date),
    INDEX idx_admin_fraud_risk      (fraud_detection_risk_level)
 );
 
 
 

-- ----------------------------
-- 16. sponsorship_advertising
-- ----------------------------

CREATE TABLE IF NOT EXISTS sponsorship_advertising (
    campaign_id                         INT AUTO_INCREMENT PRIMARY KEY,
    tournament_id                       INT NOT NULL,
    brand_partnerships_sponsor_name     VARCHAR(100) NOT NULL,
    ad_campaigns_type                   VARCHAR(30) NOT NULL CHECK (ad_campaigns_type IN ('Banner', 'Video Ad', 'Social Promo', 'Sponsor Booth', 'Giveaway')),
    sponsor_banners_placement           VARCHAR(30) NOT NULL CHECK (sponsor_banners_placement IN ('Stream Overlay', 'Homepage Banner', 'App Carousel', 'Tournament Page Banner')),
    brand_partnerships_tier             VARCHAR(20) NOT NULL CHECK (brand_partnerships_tier IN ('Platinum', 'Gold', 'Silver')),
    promotion_management_offer_type     VARCHAR(30) NOT NULL CHECK (promotion_management_offer_type IN ('Promo Code', 'Giveaway', 'Merch Offer', 'Referral Bonus')),
    impressions                         INT NOT NULL DEFAULT 0 CHECK (impressions >= 0),
    clicks                              INT NOT NULL DEFAULT 0 CHECK (clicks >= 0),
    conversions                         INT NOT NULL DEFAULT 0 CHECK (conversions >= 0),
    campaign_cost_inr                   DECIMAL(12,2) NOT NULL CHECK (campaign_cost_inr >= 0),
    campaign_status                     VARCHAR(20) NOT NULL CHECK (campaign_status IN ('Active', 'Paused', 'Completed')),
    ctr_percent                         DECIMAL(5,2) NOT NULL CHECK (ctr_percent >= 0),
    ad_revenue_inr                      DECIMAL(12,2) NOT NULL DEFAULT 0.00 CHECK (ad_revenue_inr >= 0),
    sponsorship_revenue_inr             DECIMAL(12,2) NOT NULL DEFAULT 0.00 CHECK (sponsorship_revenue_inr >= 0),
    created_at                          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at                          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 
    -- Foreign Keys
    FOREIGN KEY (tournament_id) REFERENCES tournament_management (tournament_id) ON DELETE RESTRICT ON UPDATE CASCADE,
 
    -- Indexes
    INDEX idx_sponsor_tournament     (tournament_id),
    INDEX idx_sponsor_tier           (brand_partnerships_tier),
    INDEX idx_sponsor_status         (campaign_status),
    INDEX idx_sponsor_ad_type        (ad_campaigns_type)
 );
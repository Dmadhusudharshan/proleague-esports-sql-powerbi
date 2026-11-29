-- ============================================================
-- ProLeague Esports — Audit Table & Triggers
-- ============================================================

 
USE proleague_esports;

 
-- ============================================================
-- AUDIT LOG TABLE
-- ============================================================

DROP TABLE IF EXISTS audit_log;
CREATE TABLE audit_log (
    audit_id            INT AUTO_INCREMENT PRIMARY KEY,
    table_name          VARCHAR(50) NOT NULL,
    record_id           INT NOT NULL,
    action_type         VARCHAR(10) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE')),
    changed_by          VARCHAR(100) NOT NULL,
    old_value           JSON NULL,
    new_value           JSON NULL,
    changed_at          DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 
    INDEX idx_audit_table (table_name),
    INDEX idx_audit_record (record_id),
    INDEX idx_audit_action (action_type),
    INDEX idx_audit_changed_at (changed_at)
 
);
 
 
-- ---------------------------------
-- 1. USER_MANAGEMENT TRIGGERS
-- ---------------------------------
 
DELIMITER //

CREATE TRIGGER trg_user_after_insert
AFTER INSERT ON user_management
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('user_management', NEW.user_id, 'INSERT', CURRENT_USER(), NULL,
            JSON_OBJECT('first_name', NEW.first_name, 'last_name', NEW.last_name, 'email', NEW.user_registration_email,
                        'account_status', NEW.account_status, 'user_role', NEW.user_role, 'city', NEW.city, 'state', NEW.state));
END //
 
CREATE TRIGGER trg_user_after_update
AFTER UPDATE ON user_management
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('user_management', NEW.user_id, 'UPDATE', CURRENT_USER(),
            JSON_OBJECT('first_name', OLD.first_name, 'last_name', OLD.last_name, 'email', OLD.user_registration_email,
                        'login_logout_status', OLD.login_logout_status, 'profile_management_status', OLD.profile_management_status,
                        'age_verification', OLD.age_verification, 'account_security_method', OLD.account_security_method,
                        'two_factor_authentication', OLD.two_factor_authentication, 'account_status', OLD.account_status,
                        'user_role', OLD.user_role, 'city', OLD.city, 'state', OLD.state, 'country', OLD.country),
            JSON_OBJECT('first_name', NEW.first_name, 'last_name', NEW.last_name, 'email', NEW.user_registration_email,
                        'login_logout_status', NEW.login_logout_status, 'profile_management_status', NEW.profile_management_status,
                        'age_verification', NEW.age_verification, 'account_security_method', NEW.account_security_method,
                        'two_factor_authentication', NEW.two_factor_authentication, 'account_status', NEW.account_status,
                        'user_role', NEW.user_role, 'city', NEW.city, 'state', NEW.state, 'country', NEW.country));
END //
 
CREATE TRIGGER trg_user_after_delete
AFTER DELETE ON user_management
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('user_management', OLD.user_id, 'DELETE', CURRENT_USER(),
            JSON_OBJECT('first_name', OLD.first_name, 'last_name', OLD.last_name, 'email', OLD.user_registration_email,
                        'account_status', OLD.account_status, 'user_role', OLD.user_role, 'city', OLD.city, 'state', OLD.state),
            NULL);
END //
 
DELIMITER ;
 
 
-- ---------------------------------
-- 2. PLAYER_PROFILES TRIGGERS
-- ---------------------------------
 
DELIMITER //

CREATE TRIGGER trg_player_after_insert
AFTER INSERT ON player_profiles
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('player_profiles', NEW.player_id, 'INSERT', CURRENT_USER(), NULL,
            JSON_OBJECT('user_id', NEW.user_id, 'gaming_id', NEW.gaming_id, 'primary_game', NEW.primary_game,
                        'skill_rating', NEW.skill_rating, 'ranking_tier', NEW.ranking_tier, 'play_style', NEW.play_style));
END //
 
CREATE TRIGGER trg_player_after_update
AFTER UPDATE ON player_profiles
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('player_profiles', NEW.player_id, 'UPDATE', CURRENT_USER(),
            JSON_OBJECT('gaming_id', OLD.gaming_id, 'primary_game', OLD.primary_game, 'skill_rating', OLD.skill_rating,
                        'ranking_tier', OLD.ranking_tier, 'achievements', OLD.achievements,
                        'match_history_total_matches', OLD.match_history_total_matches, 'match_history_total_wins', OLD.match_history_total_wins,
                        'match_history_total_losses', OLD.match_history_total_losses, 'statistics_kd_ratio', OLD.statistics_kd_ratio,
                        'statistics_avg_score', OLD.statistics_avg_score, 'statistics_mvp_count', OLD.statistics_mvp_count,
                        'play_style', OLD.play_style),
            JSON_OBJECT('gaming_id', NEW.gaming_id, 'primary_game', NEW.primary_game, 'skill_rating', NEW.skill_rating,
                        'ranking_tier', NEW.ranking_tier, 'achievements', NEW.achievements,
                        'match_history_total_matches', NEW.match_history_total_matches, 'match_history_total_wins', NEW.match_history_total_wins,
                        'match_history_total_losses', NEW.match_history_total_losses, 'statistics_kd_ratio', NEW.statistics_kd_ratio,
                        'statistics_avg_score', NEW.statistics_avg_score, 'statistics_mvp_count', NEW.statistics_mvp_count,
                        'play_style', NEW.play_style));
END //

CREATE TRIGGER trg_player_after_delete
AFTER DELETE ON player_profiles
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('player_profiles', OLD.player_id, 'DELETE', CURRENT_USER(),
            JSON_OBJECT('gaming_id', OLD.gaming_id, 'primary_game', OLD.primary_game, 'skill_rating', OLD.skill_rating,
                        'ranking_tier', OLD.ranking_tier, 'play_style', OLD.play_style),
            NULL);
END //

DELIMITER ;

 
-- ---------------------------------
-- 3. TEAM_MANAGEMENT TRIGGERS
-- ---------------------------------
 
DELIMITER //
 
CREATE TRIGGER trg_team_after_insert
AFTER INSERT ON team_management
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('team_management', NEW.team_id, 'INSERT', CURRENT_USER(), NULL,
            JSON_OBJECT('team_name', NEW.team_name, 'city', NEW.city, 'state', NEW.state, 'team_tier', NEW.team_tier,
                        'current_game', NEW.current_game, 'captain_player_id', NEW.captain_player_id, 'status', NEW.status));
END //
 
CREATE TRIGGER trg_team_after_update
AFTER UPDATE ON team_management
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('team_management', NEW.team_id, 'UPDATE', CURRENT_USER(),
            JSON_OBJECT('team_name', OLD.team_name, 'city', OLD.city, 'state', OLD.state, 'team_tier', OLD.team_tier,
                        'current_game', OLD.current_game, 'captain_player_id', OLD.captain_player_id,
                        'team_statistics_wins', OLD.team_statistics_wins, 'team_statistics_losses', OLD.team_statistics_losses,
                        'status', OLD.status),
            JSON_OBJECT('team_name', NEW.team_name, 'city', NEW.city, 'state', NEW.state, 'team_tier', NEW.team_tier,
                        'current_game', NEW.current_game, 'captain_player_id', NEW.captain_player_id,
                        'team_statistics_wins', NEW.team_statistics_wins, 'team_statistics_losses', NEW.team_statistics_losses,
                        'status', NEW.status));
END //
 
CREATE TRIGGER trg_team_after_delete
AFTER DELETE ON team_management
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('team_management', OLD.team_id, 'DELETE', CURRENT_USER(),
            JSON_OBJECT('team_name', OLD.team_name, 'team_tier', OLD.team_tier, 'captain_player_id', OLD.captain_player_id, 'status', OLD.status),
            NULL);
END //
 
DELIMITER ;
 
 
-- -----------------------------------
-- 4. TOURNAMENT_MANAGEMENT TRIGGERS
-- -----------------------------------
 
DELIMITER //
 
CREATE TRIGGER trg_tournament_after_insert
AFTER INSERT ON tournament_management
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('tournament_management', NEW.tournament_id, 'INSERT', CURRENT_USER(), NULL,
            JSON_OBJECT('name', NEW.create_tournament_name, 'organizer', NEW.create_tournament_organizer_user_id,
                        'game', NEW.game_title, 'entry_fee', NEW.entry_fee_per_player_inr,
                        'prize_pool', NEW.prize_pool_setup_inr, 'reg_status', NEW.registration_management_status));
END //

CREATE TRIGGER trg_tournament_after_update
AFTER UPDATE ON tournament_management
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('tournament_management', NEW.tournament_id, 'UPDATE', CURRENT_USER(),
            JSON_OBJECT('name', OLD.create_tournament_name, 'game_title', OLD.game_title, 'region', OLD.region,
                        'set_rules_format', OLD.set_rules_format, 'bracket_generation_type', OLD.bracket_generation_type,
                        'entry_fee', OLD.entry_fee_per_player_inr, 'prize_pool', OLD.prize_pool_setup_inr,
                        'reg_status', OLD.registration_management_status, 'participant_type', OLD.participant_type,
                        'event_mode', OLD.event_mode, 'max_participants', OLD.max_participants),
            JSON_OBJECT('name', NEW.create_tournament_name, 'game_title', NEW.game_title, 'region', NEW.region,
                        'set_rules_format', NEW.set_rules_format, 'bracket_generation_type', NEW.bracket_generation_type,
                        'entry_fee', NEW.entry_fee_per_player_inr, 'prize_pool', NEW.prize_pool_setup_inr,
                        'reg_status', NEW.registration_management_status, 'participant_type', NEW.participant_type,
                        'event_mode', NEW.event_mode, 'max_participants', NEW.max_participants));
END //
 
CREATE TRIGGER trg_tournament_after_delete
AFTER DELETE ON tournament_management
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('tournament_management', OLD.tournament_id, 'DELETE', CURRENT_USER(),
            JSON_OBJECT('name', OLD.create_tournament_name, 'prize_pool', OLD.prize_pool_setup_inr, 'reg_status', OLD.registration_management_status),
            NULL);
END //
 
DELIMITER ;
 
 
-- ---------------------------------
-- 5. MATCHMAKING_SYSTEM TRIGGERS
-- ---------------------------------
 
DELIMITER //
 
CREATE TRIGGER trg_match_after_insert
AFTER INSERT ON matchmaking_system
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('matchmaking_system', NEW.match_id, 'INSERT', CURRENT_USER(), NULL,
            JSON_OBJECT('tournament_id', NEW.tournament_id, 'game_mode', NEW.game_mode, 'match_status', NEW.match_status,
                        'team_a_id', NEW.team_a_id, 'team_b_id', NEW.team_b_id, 'winning_team_id', NEW.winning_team_id));
END //
 
CREATE TRIGGER trg_match_after_update
AFTER UPDATE ON matchmaking_system
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('matchmaking_system', NEW.match_id, 'UPDATE', CURRENT_USER(),
            JSON_OBJECT('tournament_id', OLD.tournament_id, 'game_mode', OLD.game_mode, 'match_status', OLD.match_status,
                        'team_a_id', OLD.team_a_id, 'team_b_id', OLD.team_b_id, 'winning_team_id', OLD.winning_team_id,
                        'latency_ms', OLD.latency_optimization_ms, 'queue_status', OLD.queue_management_status,
                        'network_provider', OLD.network_provider, 'server_region', OLD.server_region, 'match_type', OLD.match_type),
            JSON_OBJECT('tournament_id', NEW.tournament_id, 'game_mode', NEW.game_mode, 'match_status', NEW.match_status,
                        'team_a_id', NEW.team_a_id, 'team_b_id', NEW.team_b_id, 'winning_team_id', NEW.winning_team_id,
                        'latency_ms', NEW.latency_optimization_ms, 'queue_status', NEW.queue_management_status,
                        'network_provider', NEW.network_provider, 'server_region', NEW.server_region, 'match_type', NEW.match_type));
END //
 
CREATE TRIGGER trg_match_after_delete
AFTER DELETE ON matchmaking_system
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('matchmaking_system', OLD.match_id, 'DELETE', CURRENT_USER(),
            JSON_OBJECT('tournament_id', OLD.tournament_id, 'match_status', OLD.match_status,
                        'team_a_id', OLD.team_a_id, 'team_b_id', OLD.team_b_id, 'winning_team_id', OLD.winning_team_id),
            NULL);
END //
 
DELIMITER ;
 
 
-- -----------------------------------
-- 6. PRIZE_PAYMENTS_SYSTEM TRIGGERS
-- -----------------------------------
 
DELIMITER //
 
CREATE TRIGGER trg_payment_after_insert
AFTER INSERT ON prize_payments_system
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('prize_payments_system', NEW.payment_id, 'INSERT', CURRENT_USER(), NULL,
            JSON_OBJECT('user_id', NEW.user_id, 'tournament_id', NEW.tournament_id, 'team_id', NEW.team_id,
                        'payment_type', NEW.payment_type, 'game_mode', NEW.game_mode, 'total_amount', NEW.payment_processing_total_amount_inr,
                        'txn_status', NEW.transaction_history_status, 'gateway', NEW.payment_gateway));
END //
 
CREATE TRIGGER trg_payment_after_update
AFTER UPDATE ON prize_payments_system
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('prize_payments_system', NEW.payment_id, 'UPDATE', CURRENT_USER(),
            JSON_OBJECT('user_id', OLD.user_id, 'tournament_id', OLD.tournament_id, 'team_id', OLD.team_id,
                        'payment_type', OLD.payment_type, 'game_mode', OLD.game_mode,
                        'entry_fee', OLD.entry_fee_per_player_inr, 'base_amount', OLD.base_amount_calculated_inr,
                        'gst', OLD.tax_calculation_gst_inr, 'total_amount', OLD.payment_processing_total_amount_inr,
                        'wallet_method', OLD.wallet_management_method, 'txn_type', OLD.wallet_management_txn_type,
                        'txn_status', OLD.transaction_history_status, 'gateway', OLD.payment_gateway,
                        'revenue_category', OLD.revenue_category),
            JSON_OBJECT('user_id', NEW.user_id, 'tournament_id', NEW.tournament_id, 'team_id', NEW.team_id,
                        'payment_type', NEW.payment_type, 'game_mode', NEW.game_mode,
                        'entry_fee', NEW.entry_fee_per_player_inr, 'base_amount', NEW.base_amount_calculated_inr,
                        'gst', NEW.tax_calculation_gst_inr, 'total_amount', NEW.payment_processing_total_amount_inr,
                        'wallet_method', NEW.wallet_management_method, 'txn_type', NEW.wallet_management_txn_type,
                        'txn_status', NEW.transaction_history_status, 'gateway', NEW.payment_gateway,
                        'revenue_category', NEW.revenue_category));
END //
 
CREATE TRIGGER trg_payment_after_delete
AFTER DELETE ON prize_payments_system
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('prize_payments_system', OLD.payment_id, 'DELETE', CURRENT_USER(),
            JSON_OBJECT('user_id', OLD.user_id, 'total_amount', OLD.payment_processing_total_amount_inr,
                        'txn_status', OLD.transaction_history_status, 'gateway', OLD.payment_gateway),
            NULL);
END //
 
DELIMITER ;
 
 
-- ---------------------------------
-- 7. ANTICHEAT_SYSTEM TRIGGERS
-- ---------------------------------
 
DELIMITER //
 
CREATE TRIGGER trg_anticheat_after_insert
AFTER INSERT ON anticheat_system
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('anticheat_system', NEW.case_id, 'INSERT', CURRENT_USER(), NULL,
            JSON_OBJECT('player_id', NEW.player_id, 'match_id', NEW.match_id, 'cheat_type', NEW.real_time_cheat_detection_type,
                        'risk_score', NEW.behavior_monitoring_risk_score, 'ban_action', NEW.ban_management_action,
                        'case_status', NEW.case_status));
END //
 
CREATE TRIGGER trg_anticheat_after_update
AFTER UPDATE ON anticheat_system
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('anticheat_system', NEW.case_id, 'UPDATE', CURRENT_USER(),
            JSON_OBJECT('player_id', OLD.player_id, 'match_id', OLD.match_id, 'cheat_type', OLD.real_time_cheat_detection_type,
                        'risk_score', OLD.behavior_monitoring_risk_score, 'device_verification', OLD.device_verification,
                        'ban_action', OLD.ban_management_action, 'fair_play_flag', OLD.fair_play_system_flag,
                        'case_status', OLD.case_status, 'device_type', OLD.device_type),
            JSON_OBJECT('player_id', NEW.player_id, 'match_id', NEW.match_id, 'cheat_type', NEW.real_time_cheat_detection_type,
                        'risk_score', NEW.behavior_monitoring_risk_score, 'device_verification', NEW.device_verification,
                        'ban_action', NEW.ban_management_action, 'fair_play_flag', NEW.fair_play_system_flag,
                        'case_status', NEW.case_status, 'device_type', NEW.device_type));
END //
 
CREATE TRIGGER trg_anticheat_after_delete
AFTER DELETE ON anticheat_system
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('anticheat_system', OLD.case_id, 'DELETE', CURRENT_USER(),
            JSON_OBJECT('player_id', OLD.player_id, 'cheat_type', OLD.real_time_cheat_detection_type,
                        'ban_action', OLD.ban_management_action, 'case_status', OLD.case_status),
            NULL);
END //
 
DELIMITER ;
 
 
-- -------------------------------------
-- 8. SPONSORSHIP_ADVERTISING TRIGGERS
-- -------------------------------------
 
DELIMITER //
 
CREATE TRIGGER trg_sponsor_after_insert
AFTER INSERT ON sponsorship_advertising
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('sponsorship_advertising', NEW.campaign_id, 'INSERT', CURRENT_USER(), NULL,
            JSON_OBJECT('tournament_id', NEW.tournament_id, 'sponsor', NEW.brand_partnerships_sponsor_name,
                        'ad_type', NEW.ad_campaigns_type, 'tier', NEW.brand_partnerships_tier,
                        'cost', NEW.campaign_cost_inr, 'status', NEW.campaign_status));
END //
 
CREATE TRIGGER trg_sponsor_after_update
AFTER UPDATE ON sponsorship_advertising
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('sponsorship_advertising', NEW.campaign_id, 'UPDATE', CURRENT_USER(),
            JSON_OBJECT('tournament_id', OLD.tournament_id, 'sponsor', OLD.brand_partnerships_sponsor_name,
                        'ad_type', OLD.ad_campaigns_type, 'placement', OLD.sponsor_banners_placement,
                        'tier', OLD.brand_partnerships_tier, 'offer_type', OLD.promotion_management_offer_type,
                        'impressions', OLD.impressions, 'clicks', OLD.clicks, 'conversions', OLD.conversions,
                        'cost', OLD.campaign_cost_inr, 'status', OLD.campaign_status, 'ctr', OLD.ctr_percent,
                        'ad_revenue', OLD.ad_revenue_inr, 'sponsor_revenue', OLD.sponsorship_revenue_inr),
            JSON_OBJECT('tournament_id', NEW.tournament_id, 'sponsor', NEW.brand_partnerships_sponsor_name,
                        'ad_type', NEW.ad_campaigns_type, 'placement', NEW.sponsor_banners_placement,
                        'tier', NEW.brand_partnerships_tier, 'offer_type', NEW.promotion_management_offer_type,
                        'impressions', NEW.impressions, 'clicks', NEW.clicks, 'conversions', NEW.conversions,
                        'cost', NEW.campaign_cost_inr, 'status', NEW.campaign_status, 'ctr', NEW.ctr_percent,
                        'ad_revenue', NEW.ad_revenue_inr, 'sponsor_revenue', NEW.sponsorship_revenue_inr));
END //
 
CREATE TRIGGER trg_sponsor_after_delete
AFTER DELETE ON sponsorship_advertising
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (table_name, record_id, action_type, changed_by, old_value, new_value)
    VALUES ('sponsorship_advertising', OLD.campaign_id, 'DELETE', CURRENT_USER(),
            JSON_OBJECT('sponsor', OLD.brand_partnerships_sponsor_name, 'cost', OLD.campaign_cost_inr,
                        'status', OLD.campaign_status, 'ad_revenue', OLD.ad_revenue_inr),
            NULL);
END //
 
DELIMITER ;
 
 
-- ----------------------
-- TESTING THE TRIGGERS
-- ----------------------
 
-- Updating a user's status
UPDATE user_management SET account_status = 'Active' WHERE user_id = 1;
UPDATE user_management SET account_status = 'Suspended' WHERE user_id = 1;
 
-- Check audit log
SELECT audit_id, table_name, record_id, action_type, changed_by, changed_at,
       JSON_PRETTY(old_value) AS old_val,
       JSON_PRETTY(new_value) AS new_val
FROM audit_log
ORDER BY audit_id;






-- ==========================================
-- ProLeague Esports — Dashboard Views 
-- ==========================================

USE proleague_esports;
 
 
-- ----------------------------------------
-- VIEW 1: vw_player_performance_overview
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_player_performance_overview AS
SELECT
    p.player_id,
    CONCAT(u.first_name, ' ', u.last_name) AS full_name,
    p.gaming_id,
    p.primary_game,
    p.skill_rating,
    p.ranking_tier,
    p.play_style,
    t.team_name,
    t.team_tier,
    tpm.player_team_role,
    p.match_history_total_matches,
    p.match_history_total_wins,
    p.match_history_total_losses,
    ROUND(p.match_history_total_wins / NULLIF(p.match_history_total_matches, 0) * 100, 2) AS win_rate_pct,
    p.statistics_kd_ratio,
    p.statistics_avg_score,
    p.statistics_mvp_count,
    p.achievements,
    u.city,
    u.state,
    u.account_status
FROM player_profiles p
JOIN user_management u ON p.user_id = u.user_id
LEFT JOIN team_player_map tpm ON p.player_id = tpm.player_id AND tpm.is_active = 1
LEFT JOIN team_management t ON tpm.team_id = t.team_id;
 
 
-- ----------------------------------------
-- VIEW 2: vw_team_performance_dashboard
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_team_performance_dashboard AS
SELECT
    t.team_id,
    t.team_name,
    t.team_tier,
    t.current_game,
    t.city,
    t.state,
    t.status,
    CONCAT(u.first_name, ' ', u.last_name) AS captain_name,
    p.gaming_id AS captain_gaming_id,
    t.team_statistics_wins,
    t.team_statistics_losses,
    (t.team_statistics_wins + t.team_statistics_losses) AS total_matches_played,
    ROUND(t.team_statistics_wins / NULLIF(t.team_statistics_wins + t.team_statistics_losses, 0) * 100, 2) AS win_rate_pct,
    COUNT(DISTINCT tpm.player_id) AS active_roster_size
FROM team_management t
JOIN player_profiles p ON t.captain_player_id = p.player_id
JOIN user_management u ON p.user_id = u.user_id
LEFT JOIN team_player_map tpm ON t.team_id = tpm.team_id AND tpm.is_active = 1
GROUP BY t.team_id, t.team_name, t.team_tier, t.current_game, t.city, t.state,
         t.status, captain_name, captain_gaming_id,
         t.team_statistics_wins, t.team_statistics_losses;
 
 
-- ----------------------------------------
-- VIEW 3: vw_tournament_summary
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_tournament_summary AS
SELECT
    tm.tournament_id,
    tm.create_tournament_name AS tournament_name,
    CONCAT(u.first_name, ' ', u.last_name) AS organizer_name,
    tm.game_title,
    tm.region,
    tm.set_rules_format,
    tm.event_mode,
    tm.participant_type,
    tm.bracket_generation_type,
    tm.entry_fee_per_player_inr,
    tm.prize_pool_setup_inr,
    tm.registration_management_status,
    tm.max_participants,
    tm.schedule_matches_start_ts,
    tm.schedule_matches_end_ts,
    COUNT(DISTINCT ms.match_id) AS total_matches,
    SUM(CASE WHEN ms.match_status = 'Completed' THEN 1 ELSE 0 END) AS completed_matches,
    SUM(CASE WHEN ms.match_status = 'Live' THEN 1 ELSE 0 END)      AS live_matches,
    SUM(CASE WHEN ms.match_status = 'Scheduled' THEN 1 ELSE 0 END) AS scheduled_matches
FROM tournament_management tm
JOIN user_management u ON tm.create_tournament_organizer_user_id = u.user_id
LEFT JOIN matchmaking_system ms ON tm.tournament_id = ms.tournament_id
GROUP BY tm.tournament_id, tm.create_tournament_name, organizer_name,
         tm.game_title, tm.region, tm.set_rules_format, tm.event_mode,
         tm.participant_type, tm.bracket_generation_type, tm.entry_fee_per_player_inr,
         tm.prize_pool_setup_inr, tm.registration_management_status,
         tm.max_participants, tm.schedule_matches_start_ts, tm.schedule_matches_end_ts;
 
 
-- ----------------------------------------
-- VIEW 4: vw_match_results_detail
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_match_results_detail AS
SELECT
    ms.match_id,
    tm.create_tournament_name AS tournament_name,
    ms.game_mode,
    ms.match_status,
    ms.match_type,
    ms.scheduled_ts,
    ta.team_name AS team_a_name,
    ta.team_tier AS team_a_tier,
    tb.team_name AS team_b_name,
    tb.team_tier AS team_b_tier,
    tw.team_name AS winner_name,
    ms.latency_optimization_ms,
    ms.server_region,
    ms.network_provider,
    ms.queue_management_status,
    ms.queue_management_wait_seconds
FROM matchmaking_system ms
JOIN tournament_management tm ON ms.tournament_id = tm.tournament_id
JOIN team_management ta ON ms.team_a_id = ta.team_id
JOIN team_management tb ON ms.team_b_id = tb.team_id
JOIN team_management tw ON ms.winning_team_id = tw.team_id;
 
 
-- ----------------------------------------
-- VIEW 5: vw_revenue_breakdown
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_revenue_breakdown AS
SELECT
    tm.create_tournament_name AS tournament_name,
    tm.game_title,
    pp.game_mode,
    pp.payment_type,
    pp.revenue_category,
    pp.payment_gateway,
    pp.transaction_history_status AS txn_status,
    COUNT(*) AS total_transactions,
    SUM(pp.entry_fee_per_player_inr) AS total_entry_fees_inr,
    SUM(pp.base_amount_calculated_inr) AS total_base_amount_inr,
    SUM(pp.tax_calculation_gst_inr) AS total_gst_inr,
    SUM(pp.payment_processing_total_amount_inr)  AS total_amount_inr,
    ROUND(AVG(pp.payment_processing_total_amount_inr), 2) AS avg_transaction_inr
FROM prize_payments_system pp
JOIN tournament_management tm ON pp.tournament_id = tm.tournament_id
GROUP BY tm.create_tournament_name, tm.game_title, pp.game_mode,
         pp.payment_type, pp.revenue_category, pp.payment_gateway, pp.transaction_history_status;
 
 
-- ----------------------------------------
-- VIEW 6: vw_anticheat_case_overview
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_anticheat_case_overview AS
SELECT
    ac.case_id,
    ac.player_id,
    CONCAT(u.first_name, ' ', u.last_name) AS player_name,
    pp.gaming_id,
    pp.primary_game,
    ac.match_id,
    tm.create_tournament_name AS tournament_name,
    ac.real_time_cheat_detection_type AS cheat_type,
    ac.behavior_monitoring_risk_score AS risk_score,
    ac.device_verification,
    ac.device_type,
    ac.ban_management_action,
    ac.fair_play_system_flag,
    ac.case_status,
    ac.detected_ts
FROM anticheat_system ac
JOIN player_profiles pp ON ac.player_id = pp.player_id
JOIN user_management u ON pp.user_id = u.user_id
JOIN matchmaking_system ms ON ac.match_id = ms.match_id
JOIN tournament_management tm ON ms.tournament_id = tm.tournament_id;
 
 
-- ----------------------------------------
-- VIEW 7: vw_livestream_engagement
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_livestream_engagement AS
SELECT
    ls.stream_id,
    ls.stream_platform,
    ls.stream_status,
    ls.stream_start_ts,
    tm.create_tournament_name AS tournament_name,
    tm.game_title,
    ta.team_name AS team_a_name,
    tb.team_name AS team_b_name,
    tw.team_name AS winner_name,
    ls.video_streaming_peak_viewers,
    ls.spectator_chat_messages,
    ls.watch_minutes,
    ls.match_recording_available,
    ls.stream_session_id,
    ROUND(ls.spectator_chat_messages / NULLIF(ls.watch_minutes, 0), 2) AS chat_per_minute
FROM livestream ls
JOIN matchmaking_system ms ON ls.match_id = ms.match_id
JOIN tournament_management tm ON ls.tournament_id = tm.tournament_id
JOIN team_management ta ON ms.team_a_id = ta.team_id
JOIN team_management tb ON ms.team_b_id = tb.team_id
JOIN team_management tw ON ms.winning_team_id = tw.team_id;
 
 
-- ----------------------------------------
-- VIEW 8: vw_sponsorship_roi_analysis
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_sponsorship_roi_analysis AS
SELECT
    sa.campaign_id,
    tm.create_tournament_name AS tournament_name,
    tm.game_title,
    sa.brand_partnerships_sponsor_name AS sponsor_name,
    sa.brand_partnerships_tier AS sponsor_tier,
    sa.ad_campaigns_type,
    sa.sponsor_banners_placement,
    sa.promotion_management_offer_type,
    sa.campaign_status,
    sa.impressions,
    sa.clicks,
    sa.conversions,
    sa.ctr_percent,
    sa.campaign_cost_inr,
    sa.ad_revenue_inr,
    sa.sponsorship_revenue_inr,
    (sa.ad_revenue_inr + sa.sponsorship_revenue_inr)    AS total_revenue_inr,
    ROUND((sa.ad_revenue_inr + sa.sponsorship_revenue_inr) - sa.campaign_cost_inr, 2) AS net_profit_inr,
    ROUND(((sa.ad_revenue_inr + sa.sponsorship_revenue_inr) - sa.campaign_cost_inr) / NULLIF(sa.campaign_cost_inr, 0) * 100, 2) AS roi_pct
FROM sponsorship_advertising sa
JOIN tournament_management tm ON sa.tournament_id = tm.tournament_id;
 
 
-- ----------------------------------------
-- VIEW 9: vw_leaderboard_rankings
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_leaderboard_rankings AS
SELECT
    lb.leaderboard_id,
    lb.season_name,
    lb.game_title,
    lb.region,
    lb.player_id,
    CONCAT(u.first_name, ' ', u.last_name) AS player_name,
    pp.gaming_id,
    pp.ranking_tier,
    t.team_name,
    t.team_tier,
    lb.global_rankings,
    lb.regional_rankings,
    lb.season_rankings,
    lb.player_statistics_kd_ratio,
    lb.player_statistics_total_points,
    lb.team_rankings
FROM leaderboard_system lb
JOIN player_profiles pp ON lb.player_id = pp.player_id
JOIN user_management u ON pp.user_id = u.user_id
JOIN team_management t ON lb.team_id = t.team_id;
 
 
-- ----------------------------------------
-- VIEW 10: vw_platform_daily_metrics
-- ----------------------------------------

CREATE OR REPLACE VIEW vw_platform_daily_metrics AS
SELECT
    ad.admin_dashboard_id,
    ad.report_date,
    ad.user_management_total_users AS total_users,
    ad.tournament_control_total_tournaments AS total_tournaments,
    ad.platform_analytics_daily_active_users AS dau,
    ad.platform_analytics_live_viewers AS live_viewers,
    ad.payment_entry_fee_revenue_inr AS entry_fee_revenue,
    ad.platform_commission_inr AS commission_revenue,
    ad.sponsorship_revenue_inr,
    ad.ad_revenue_inr,
    ad.revenue_tracking_total_inr AS total_revenue,
    ad.fraud_detection_cases,
    ad.fraud_detection_risk_level,
    ad.page_views,
    ad.disputes_count,
    ROUND(ad.platform_analytics_daily_active_users / NULLIF(ad.user_management_total_users, 0) * 100, 2) AS dau_pct,
    ROUND(ad.platform_commission_inr / NULLIF(ad.revenue_tracking_total_inr, 0) * 100, 2) AS commission_share_pct
FROM admin_dashboard ad;







-- ============================================
-- ProLeague Esports — Stored Procedures 
-- ============================================

-- --------------------------------------
-- PROCEDURE 1: sp_get_player_profile
-- --------------------------------------
 
DELIMITER //
 
CREATE PROCEDURE sp_get_player_profile (IN p_gaming_id VARCHAR(30))
BEGIN
    SELECT
        p.player_id,
        CONCAT(u.first_name, ' ', u.last_name) AS full_name,
        u.user_registration_email,
        u.account_status,
        p.gaming_id,
        p.primary_game,
        p.skill_rating,
        p.ranking_tier,
        p.play_style,
        t.team_name,
        t.team_tier,
        tpm.player_team_role,
        p.match_history_total_matches,
        p.match_history_total_wins,
        p.match_history_total_losses,
        ROUND(p.match_history_total_wins / NULLIF(p.match_history_total_matches, 0) * 100, 2) AS win_rate_pct,
        p.statistics_kd_ratio,
        p.statistics_avg_score,
        p.statistics_mvp_count,
        p.achievements
    FROM player_profiles p
    JOIN user_management u ON p.user_id = u.user_id
    LEFT JOIN team_player_map tpm ON p.player_id = tpm.player_id AND tpm.is_active = 1
    LEFT JOIN team_management t ON tpm.team_id = t.team_id
    WHERE p.gaming_id = p_gaming_id;
END //
 
DELIMITER ;
 
 
-- --------------------------------------
-- PROCEDURE 2: sp_get_team_roster
-- --------------------------------------
 
DELIMITER //
 
CREATE PROCEDURE sp_get_team_roster (IN p_team_id INT)
BEGIN
    SELECT
        t.team_name,
        t.team_tier,
        t.current_game,
        t.status AS team_status,
        tpm.lineup_order,
        tpm.player_team_role,
        p.player_id,
        p.gaming_id,
        CONCAT(u.first_name, ' ', u.last_name) AS player_name,
        p.skill_rating,
        p.ranking_tier,
        p.play_style,
        p.statistics_kd_ratio,
        tpm.is_active,
        tpm.joined_date
    FROM team_player_map tpm
    JOIN team_management t ON tpm.team_id = t.team_id
    JOIN player_profiles p ON tpm.player_id = p.player_id
    JOIN user_management u ON p.user_id = u.user_id
    WHERE tpm.team_id = p_team_id
    ORDER BY tpm.lineup_order;
END //
 
DELIMITER ;
 
 
-- --------------------------------------
-- PROCEDURE 3: sp_get_tournament_matches
-- --------------------------------------
 
DELIMITER //
 
CREATE PROCEDURE sp_get_tournament_matches (IN p_tournament_id INT)
BEGIN
    SELECT
        tm.create_tournament_name AS tournament_name,
        tm.game_title,
        tm.prize_pool_setup_inr,
        ms.match_id,
        ms.game_mode,
        ms.match_status,
        ms.match_type,
        ms.scheduled_ts,
        ta.team_name AS team_a,
        tb.team_name AS team_b,
        tw.team_name AS winner,
        ms.server_region,
        ms.latency_optimization_ms AS latency_ms
    FROM matchmaking_system ms
    JOIN tournament_management tm ON ms.tournament_id = tm.tournament_id
    JOIN team_management ta ON ms.team_a_id = ta.team_id
    JOIN team_management tb ON ms.team_b_id = tb.team_id
    JOIN team_management tw ON ms.winning_team_id = tw.team_id
    WHERE ms.tournament_id = p_tournament_id
    ORDER BY ms.scheduled_ts;
END //
 
DELIMITER ;
 
 
-- -----------------------------------------
-- PROCEDURE 4: sp_get_player_match_history
-- -----------------------------------------

DELIMITER //
 
CREATE PROCEDURE sp_get_player_match_history (IN p_player_id INT)
BEGIN
    SELECT
        mtl.match_id,
        tm.create_tournament_name AS tournament,
        ms.game_mode,
        ms.match_status,
        ms.scheduled_ts,
        t.team_name AS played_for,
        mtl.lineup_role,
        mtl.lineup_side,
        mtl.is_starting_player,
        tw.team_name AS match_winner,
        CASE
            WHEN mtl.team_id = ms.winning_team_id THEN 'WON'
            ELSE 'LOST'
        END AS result
    FROM match_team_lineup mtl
    JOIN matchmaking_system ms ON mtl.match_id = ms.match_id
    JOIN tournament_management tm ON ms.tournament_id = tm.tournament_id
    JOIN team_management t ON mtl.team_id = t.team_id
    JOIN team_management tw ON ms.winning_team_id = tw.team_id
    WHERE mtl.player_id = p_player_id
    ORDER BY ms.scheduled_ts DESC;
END //
 
DELIMITER ;
 
 
-- -------------------------------------------
-- PROCEDURE 5: sp_get_revenue_by_tournament
-- -------------------------------------------
 
DELIMITER //
 
CREATE PROCEDURE sp_get_revenue_by_tournament (IN p_tournament_id INT)
BEGIN
    SELECT
        tm.create_tournament_name AS tournament_name,
        tm.game_title,
        tm.entry_fee_per_player_inr AS fee_per_player,
        tm.prize_pool_setup_inr,
        pp.payment_type,
        pp.game_mode,
        pp.transaction_history_status AS txn_status,
        COUNT(*) AS txn_count,
        SUM(pp.entry_fee_per_player_inr) AS total_entry_fees,
        SUM(pp.base_amount_calculated_inr) AS total_base_amount,
        SUM(pp.tax_calculation_gst_inr) AS total_gst,
        SUM(pp.payment_processing_total_amount_inr) AS total_collected
    FROM prize_payments_system pp
    JOIN tournament_management tm ON pp.tournament_id = tm.tournament_id
    WHERE pp.tournament_id = p_tournament_id
    GROUP BY tm.create_tournament_name, tm.game_title, tm.entry_fee_per_player_inr,
             tm.prize_pool_setup_inr, pp.payment_type, pp.game_mode, pp.transaction_history_status
    ORDER BY pp.payment_type, pp.transaction_history_status;
END //
 
DELIMITER ;
 
 
-- -----------------------------------------
-- PROCEDURE 6: sp_get_anticheat_report
-- -----------------------------------------
 
DELIMITER //
 
CREATE PROCEDURE sp_get_anticheat_report (IN p_case_status VARCHAR(20))
BEGIN
    SELECT
        ac.case_id,
        CONCAT(u.first_name, ' ', u.last_name) AS player_name,
        pp.gaming_id,
        pp.primary_game,
        ac.match_id,
        ac.real_time_cheat_detection_type AS cheat_type,
        ac.behavior_monitoring_risk_score AS risk_score,
        ac.device_type,
        ac.device_verification,
        ac.ban_management_action,
        ac.fair_play_system_flag,
        ac.case_status,
        ac.detected_ts,
        ms.game_mode,
        ms.match_status
    FROM anticheat_system ac
    JOIN player_profiles pp ON ac.player_id = pp.player_id
    JOIN user_management u ON pp.user_id = u.user_id
    JOIN matchmaking_system ms ON ac.match_id = ms.match_id
    WHERE ac.case_status = p_case_status
    ORDER BY ac.behavior_monitoring_risk_score DESC;
END //
 
DELIMITER ;



-- testing stored procedures

-- Procedure 1
CALL sp_get_player_profile('naveen1683');
 
-- Procedure 2
CALL sp_get_team_roster(1);
 
-- Procedure 3
CALL sp_get_tournament_matches(5);
 
-- Procedure 4
CALL sp_get_player_match_history(42);
 
-- Procedure 5
CALL sp_get_revenue_by_tournament(10);
 
-- Procedure 6
CALL sp_get_anticheat_report('Open');







-- =================================
-- ProLeague Esports — Test Cases 
-- =================================

USE proleague_esports;
 
 
-- ----------------------------------
-- TC 1: Invalid user_role rejected
-- ----------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;
 
INSERT INTO user_management (first_name, last_name, user_registration_email, phone, date_of_birth, registration_date,
							login_logout_status, profile_management_status, age_verification, account_security_method,
                            two_factor_authentication, account_status, user_role, city, state, country)
VALUES ('Test', 'BadRole', 'testbadrole@test.com', '9999999999', '2000-01-01', CURDATE(), 'Success', 'Complete', 1, 'OTP', 0,
        'Active', 'Hacker', 'Chennai', 'Tamil Nadu', 'India');
 
ROLLBACK TO sp1;
COMMIT;
 


-- ---------------------------------------
-- TC 2: Invalid account_status rejected
-- ---------------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;
 
INSERT INTO user_management (first_name, last_name, user_registration_email, phone, date_of_birth, registration_date, 
                             login_logout_status, profile_management_status, age_verification, account_security_method, 
                             two_factor_authentication, account_status, user_role, city, state, country)
VALUES ('Test', 'BadStatus', 'testbadstatus@test.com', '9999999998', '2000-01-01', CURDATE(), 'Success', 'Complete', 1, 'OTP', 0,
         'Banned', 'Player', 'Mumbai', 'Maharashtra', 'India');
 
ROLLBACK TO sp1;
COMMIT;
 
 
-- ---------------------------------------
-- TC 3: Negative skill_rating rejected
-- ---------------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;
 
INSERT INTO player_profiles (user_id, gaming_id, primary_game, skill_rating, ranking_tier, achievements, match_history_total_matches,
							 match_history_total_wins, match_history_total_losses, statistics_kd_ratio, statistics_avg_score, 
                             statistics_mvp_count, play_style)
VALUES ((SELECT user_id FROM user_management LIMIT 1), 'test_neg_rating', 'BGMI', -50.00, 'Bronze', 0, 0, 0, 0, 0.00, 0.00, 0, 'Aggressive');
 
ROLLBACK TO sp1;
COMMIT;
 
 
-- ---------------------------------------
-- TC 4: Risk score above 100 rejected
-- ---------------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;
 
INSERT INTO anticheat_system (player_id, match_id, real_time_cheat_detection_type, behavior_monitoring_risk_score, device_verification,
							  ban_management_action, fair_play_system_flag, case_status, detected_ts, device_type)
VALUES ((SELECT player_id FROM player_profiles LIMIT 1), (SELECT match_id FROM matchmaking_system LIMIT 1), 'Aimbot', 150.00, 1, 'Warning', 0, 'Open', NOW(), 'Mobile');
 
ROLLBACK TO sp1;
COMMIT;
 
 
-- ---------------------------------------
-- TC 5: Duplicate email rejected
-- ---------------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;

SET @existing_email = (SELECT user_registration_email FROM user_management LIMIT 1);

INSERT INTO user_management (first_name, last_name, user_registration_email, phone, date_of_birth, registration_date, 
						     login_logout_status, profile_management_status, age_verification, account_security_method, 
                             two_factor_authentication, account_status, user_role, city, state, country)
VALUES ('Test', 'DupEmail', @existing_email, '9999999997', '2000-01-01', CURDATE(), 'Success', 'Complete', 1, 'OTP', 0, 'Active', 'Player', 'Delhi', 'Delhi', 'India');
 
ROLLBACK TO sp1;
COMMIT;
 
 
-- ---------------------------------------------
-- TC 6: Team playing against itself rejected
-- ---------------------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;
 
SET @test_team = (SELECT team_id FROM team_management LIMIT 1);
SET @test_tourn = (SELECT tournament_id FROM tournament_management LIMIT 1);
 
INSERT INTO matchmaking_system (tournament_id, game_mode, match_status, scheduled_ts, team_a_id, team_b_id, winning_team_id,
								latency_optimization_ms, queue_management_status, queue_management_wait_seconds, network_provider, 
                                server_region, match_type)
VALUES (@test_tourn, 'Squad', 'Scheduled', NOW(), @test_team, @test_team, @test_team, 30, 'Queued', 10, 'Jio', 'Asia', 'Ranked');
 
ROLLBACK TO sp1;
COMMIT;
 
 
-- -------------------------------------------------
-- TC 7: Payment with non-existent user_id rejected
-- -------------------------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;
 
INSERT INTO prize_payments_system (user_id, tournament_id, team_id, payment_type, game_mode, players_count_applied, entry_fee_per_player_inr,
								   base_amount_calculated_inr, tax_calculation_gst_inr, payment_processing_total_amount_inr, wallet_management_method,
                                   wallet_management_txn_type, transaction_history_status, transaction_history_ts, payment_gateway, revenue_category)
VALUES (999999, (SELECT tournament_id FROM tournament_management LIMIT 1), NULL, 'Individual', 'Solo', 1, 100.00, 100.00, 18.00, 118.00, 'UPI', 'Debit',
                 'Pending', NOW(), 'Razorpay', 'Entry Fee');
 
ROLLBACK TO sp1;
COMMIT;
 
 
-- -------------------------------------------------------
-- TC 8: Match with non-existent tournament_id rejected
-- -------------------------------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;
 
SET @team_a = (SELECT team_id FROM team_management LIMIT 1);
SET @team_b = (SELECT team_id FROM team_management WHERE team_id <> @team_a LIMIT 1);
 
INSERT INTO matchmaking_system (tournament_id, game_mode, match_status, scheduled_ts, team_a_id, team_b_id, winning_team_id, 
								latency_optimization_ms, queue_management_status, queue_management_wait_seconds, network_provider, 
                                server_region, match_type)
VALUES (999999, 'Squad', 'Scheduled', NOW(), @team_a, @team_b, @team_a, 30, 'Queued', 10, 'Jio', 'Asia', 'Ranked');
 
ROLLBACK TO sp1;
COMMIT;
 
 
-- ---------------------------------------------------
-- TC 9: Deleting a user with payments is RESTRICTED
-- ---------------------------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;
 
DELETE FROM user_management
WHERE user_id = (SELECT user_id FROM prize_payments_system LIMIT 1);
 
ROLLBACK TO sp1;
COMMIT;
 
 
-- -------------------------------------------------------
-- TC 10: Deleting a match CASCADES to remove its lineups
-- --------------------------------------------------------
 
START TRANSACTION;
SAVEPOINT sp1;
 
SET @test_match = (SELECT match_id FROM match_team_lineup LIMIT 1);
 
SELECT COUNT(*) AS lineup_rows_before
FROM match_team_lineup WHERE match_id = @test_match;
 
DELETE FROM matchmaking_system WHERE match_id = @test_match;
 
SELECT COUNT(*) AS lineup_rows_after
FROM match_team_lineup WHERE match_id = @test_match;
 
ROLLBACK TO sp1;
COMMIT;

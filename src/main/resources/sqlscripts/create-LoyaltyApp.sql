CREATE DATABASE IF NOT EXISTS LoyaltyApp;

CREATE TABLE LoyaltyApp.loyalty_accounts (
    `loyalty_account_id` INT AUTO_INCREMENT,
    `guest_id` INT,
    `points_balance` INT,
    `tier` VARCHAR(255),
    `enrolled_at` DATETIME,
PRIMARY KEY (loyalty_account_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE LoyaltyApp.loyalty_transactions (
    `loyalty_transaction_id` INT AUTO_INCREMENT,
    `loyalty_account_id` INT,
    `transaction_type` VARCHAR(255),
    `points` INT,
    `occurred_at` DATETIME,
PRIMARY KEY (loyalty_transaction_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE LoyaltyApp.loyalty_rewards (
    `loyalty_reward_id` INT AUTO_INCREMENT,
    `name` VARCHAR(255),
    `description` VARCHAR(255),
    `points_required` INT,
    `active` BOOLEAN,
PRIMARY KEY (loyalty_reward_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE LoyaltyApp.reward_redemptions (
    `reward_redemption_id` INT AUTO_INCREMENT,
    `loyalty_account_id` INT,
    `loyalty_reward_id` INT,
    `redeemed_at` DATETIME,
    `status` VARCHAR(255),
PRIMARY KEY (reward_redemption_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

USE drcvelocity;

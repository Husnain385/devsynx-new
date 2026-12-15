CREATE DATABASE IF NOT EXISTS devsynx_db_main
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE devsynx_db_main;

CREATE TABLE IF NOT EXISTS ds_developers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255),
  role VARCHAR(100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ds_projects (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  start_date DATE,
  expected_delivery_date DATE,
  github_org VARCHAR(255) NULL,
  github_repo VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ds_roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  developer_id INT NOT NULL UNIQUE,
  role_type ENUM('developer', 'team_head', 'manager', 'client') NOT NULL,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (developer_id) REFERENCES ds_developers(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ds_users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  role ENUM('manager', 'developer', 'team_head', 'client') NOT NULL,
  developer_id INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (developer_id) REFERENCES ds_developers(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ds_teams (
  id INT AUTO_INCREMENT PRIMARY KEY,
  team_name VARCHAR(255) NOT NULL,
  project_id INT NOT NULL,
  team_head_id INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (project_id) REFERENCES ds_projects(id) ON DELETE CASCADE,
  FOREIGN KEY (team_head_id) REFERENCES ds_developers(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ds_team_assignments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  team_id INT NOT NULL,
  developer_id INT NOT NULL,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (team_id) REFERENCES ds_teams(id) ON DELETE CASCADE,
  FOREIGN KEY (developer_id) REFERENCES ds_developers(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ds_tasks (
  id INT AUTO_INCREMENT PRIMARY KEY,
  team_id INT NOT NULL,
  developer_id INT NOT NULL,
  task_name VARCHAR(255) NOT NULL,
  description TEXT,
  complexity ENUM('low', 'medium', 'high') NOT NULL,
  status ENUM('pending', 'in_progress', 'completed', 'active', 'done', 'ongoing') DEFAULT 'pending',
  assigned_by INT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  github_file_path VARCHAR(500) NULL,
  github_verified TINYINT(1) NOT NULL DEFAULT 0,
  github_check_summary TEXT NULL,
  github_evidence_url VARCHAR(500) NULL,
  FOREIGN KEY (team_id) REFERENCES ds_teams(id) ON DELETE CASCADE,
  FOREIGN KEY (developer_id) REFERENCES ds_developers(id) ON DELETE CASCADE,
  FOREIGN KEY (assigned_by) REFERENCES ds_developers(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ds_client_projects (
  id INT AUTO_INCREMENT PRIMARY KEY,
  client_email VARCHAR(255) NOT NULL,
  project_id INT NOT NULL,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY unique_client_project (client_email, project_id),
  FOREIGN KEY (project_id) REFERENCES ds_projects(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS ds_github_settings (
  id TINYINT PRIMARY KEY,
  github_org VARCHAR(255) NULL,
  github_repo VARCHAR(255) NULL,
  github_token TEXT NULL,
  updated_by VARCHAR(255) NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

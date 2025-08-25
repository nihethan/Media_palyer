
DROP TABLE IF EXISTS module_table;
DROP TABLE  video_player;

DROP TABLE video_player_tasks;
DROP TABLE video_player_modules;


CREATE TABLE module_table (
   module_id VARCHAR(255) PRIMARY KEY,
   module_name VARCHAR(255) UNIQUE NOT NULL,
   module_description TEXT,
   module_overview TEXT,
   date_created DATE,
   date_modified DATE,
   user_created VARCHAR(100),
   user_modified VARCHAR(100)
);

ALTER TABLE module_table ADD COLUMN status VARCHAR(255);
ALTER TABLE video_player ADD COLUMN workflow_status VARCHAR(255);
CREATE TABLE video_player (
    video_player_id VARCHAR(255) PRIMARY KEY,
    video_title VARCHAR(255) NOT NULL,
    filename VARCHAR(255) NOT NULL,
    file_location text NOT NULL,
    video_description TEXT,
    video_uploaded_by VARCHAR(100),
    is_delete BOOLEAN DEFAULT FALSE,
    action_status VARCHAR(100),
    publish_status VARCHAR(100),
    date_created DATE,
    date_modified DATE,
    user_created VARCHAR(100),
    user_modified VARCHAR(100)
);

CREATE TABLE video_player_modules (
    video_player_modules_id VARCHAR(255) PRIMARY KEY,
    video_player_id VARCHAR(255) NOT NULL,
    module_id VARCHAR(255) NOT NULL,
    FOREIGN KEY (video_player_id) REFERENCES video_player(video_player_id) ON DELETE CASCADE,
    FOREIGN KEY (module_id) REFERENCES module_table(module_id) ON DELETE CASCADE
);

CREATE TABLE video_player_tasks (
    video_player_tasks_id VARCHAR(255) PRIMARY KEY,
    video_player_id VARCHAR(255) NOT NULL,
    task_name VARCHAR(255) NOT NULL,
	entity_type VARCHAR(255) NOT NULL,
	entity_type_id VARCHAR(255) NOT NULL,
	task_id VARCHAR(255) NOT NULL,
    FOREIGN KEY (video_player_id) REFERENCES video_player(video_player_id) ON DELETE CASCADE
);
INSERT INTO video_player_modules(
   video_player_modules_id,
   video_player_id,
    module_id
)VALUES (
'video_player_module_id-uuid-002',
'video-uuid-002',
'module-uuid-001'
);
INSERT INTO video_player_tasks(
   video_player_tasks_id ,
   video_player_id,
   task_name,
   entity_type,
   entity_type_id,
   task_id
)VALUES (
'video_player_tasks_id-uuid-003',
'video-uuid-002',
'task 3',
'PI venture',
'entity-type-id',
'task-id'
);
INSERT INTO module_table (
    module_id,
    module_name,
    module_description,
    module_overview,
    status,
    user_created,
    date_created
) VALUES (
    'module-uuid-001',
    'Algebra Basics',
    'Learn the basics of algebra',
    'Covers expressions, equations, and variables.',
    'Active',
    'admin',
    '2025-08-07'
);

INSERT INTO video_player (
    video_player_id,
    video_title,
    filename,
    file_location,
    video_description,
    video_uploaded_by,
    is_delete,
	workflow_status,
    action_status,
    publish_status,
    date_created,
    user_created
) VALUES (
    'video-uuid-002',
    'Intro to Algebra',
    'intro_algebra.mp4',
    '/videos/intro_algebra.mp4',
    'First module video',
    'teacher123',
    false,
	'Approved',
    'Active',
    'PUBLISHED',
    '2025-08-07',
    'teacher123'
);
DELETE  FROM video_player_modules WHERE  video_player_id= 'video-uuid-001';
SELECT * FROM module_table ;
SELECT * FROM video_player ;
SELECT * FROM video_player_tasks ;
SELECT * FROM video_player_modules ;

SELECT * FROM compliance
SELECT * FROM compliance_history
SELECT * FROM avega_workflow_task

SELECT * FROM video_player WHERE
workflow_status = 'Approved' AND
action_status = 'Active' AND
publish_status = 'PUBLISHED';

SELECT * FROM module_table WHERE status = 'Active';


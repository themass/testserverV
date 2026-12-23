-- V122: 课程发布清单与每课一个活动指针。只新增表；不改旧脚本/素材发布路径。
-- 发布清单按 release_hash 内容寻址，指针单独存，回退只移动指针，不删历史。
CREATE TABLE IF NOT EXISTS poetry_course_release (
  course_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL,
  release_id VARCHAR(96) COLLATE utf8mb4_bin NOT NULL,
  release_hash CHAR(64) COLLATE utf8mb4_bin NOT NULL,
  progression_hash CHAR(71) COLLATE utf8mb4_bin NOT NULL,
  experience_hash CHAR(71) COLLATE utf8mb4_bin NOT NULL,
  bundle_hash CHAR(64) COLLATE utf8mb4_bin NOT NULL,
  published_by VARCHAR(100) NOT NULL,
  published_at VARCHAR(40) NOT NULL,
  manifest_json MEDIUMTEXT NOT NULL,
  PRIMARY KEY (course_id, release_id),
  UNIQUE KEY uk_poetry_course_release_hash (release_hash),
  KEY ix_poetry_course_release_course (course_id),
  KEY ix_poetry_course_release_bundle (bundle_hash)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS poetry_course_pointer (
  course_id VARCHAR(64) COLLATE utf8mb4_bin NOT NULL PRIMARY KEY,
  active_release_id VARCHAR(96) COLLATE utf8mb4_bin NOT NULL,
  active_release_hash CHAR(64) COLLATE utf8mb4_bin NOT NULL,
  updated_by VARCHAR(100) NOT NULL,
  updated_at VARCHAR(40) NOT NULL,
  KEY ix_poetry_course_pointer_release (active_release_hash)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO poetry_schema_version (version_no, description)
SELECT 122, '课程发布清单与活动指针：poetry_course_release / poetry_course_pointer'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM poetry_schema_version WHERE version_no = 122);

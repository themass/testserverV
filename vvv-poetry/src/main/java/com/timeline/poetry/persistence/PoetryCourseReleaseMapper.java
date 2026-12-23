package com.timeline.poetry.persistence;

import com.timeline.poetry.api.PoetryCourseReleaseModels.CoursePointer;
import com.timeline.poetry.api.PoetryCourseReleaseModels.CourseRelease;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;
import org.apache.ibatis.annotations.Update;

/** Course release ledger + one active pointer per course. Every write is conditional; no silent overwrite. */
public interface PoetryCourseReleaseMapper {
    @Select("SELECT course_id AS courseId, active_release_id AS activeReleaseId, active_release_hash AS activeReleaseHash,"
        + " updated_by AS updatedBy, updated_at AS updatedAt FROM poetry_course_pointer WHERE course_id=#{courseId}")
    CoursePointer pointer(@Param("courseId") String courseId);

    @Select("SELECT course_id AS courseId, release_id AS releaseId, release_hash AS releaseHash,"
        + " progression_hash AS progressionHash, experience_hash AS experienceHash, bundle_hash AS bundleHash,"
        + " published_by AS publishedBy, published_at AS publishedAt, manifest_json AS manifestJson"
        + " FROM poetry_course_release WHERE release_hash=#{releaseHash}")
    CourseRelease release(@Param("releaseHash") String releaseHash);

    @Select("SELECT course_id AS courseId, release_id AS releaseId, release_hash AS releaseHash,"
        + " progression_hash AS progressionHash, experience_hash AS experienceHash, bundle_hash AS bundleHash,"
        + " published_by AS publishedBy, published_at AS publishedAt, manifest_json AS manifestJson"
        + " FROM poetry_course_release WHERE course_id=#{courseId} AND release_id=#{releaseId}")
    CourseRelease releaseById(@Param("courseId") String courseId, @Param("releaseId") String releaseId);

    @Insert("INSERT INTO poetry_course_release (course_id, release_id, release_hash, progression_hash,"
        + " experience_hash, bundle_hash, published_by, published_at, manifest_json)"
        + " VALUES (#{courseId}, #{releaseId}, #{releaseHash}, #{progressionHash}, #{experienceHash},"
        + " #{bundleHash}, #{publishedBy}, #{publishedAt}, #{manifestJson})")
    int insertRelease(CourseRelease release);

    @Update("UPDATE poetry_course_pointer SET active_release_id=#{releaseId}, active_release_hash=#{releaseHash},"
        + " updated_by=#{by}, updated_at=#{at} WHERE course_id=#{courseId}")
    int updatePointer(@Param("courseId") String courseId, @Param("releaseId") String releaseId,
                      @Param("releaseHash") String releaseHash, @Param("by") String by, @Param("at") String at);

    @Insert("INSERT INTO poetry_course_pointer (course_id, active_release_id, active_release_hash, updated_by, updated_at)"
        + " VALUES (#{courseId}, #{releaseId}, #{releaseHash}, #{by}, #{at})")
    int insertPointer(@Param("courseId") String courseId, @Param("releaseId") String releaseId,
                      @Param("releaseHash") String releaseHash, @Param("by") String by, @Param("at") String at);
}

package com.timeline.poetry.api;

import com.fasterxml.jackson.annotation.JsonProperty;

/** Course release pointer wire models. The release manifest itself is the immutable JSON document produced by the course studio. */
public final class PoetryCourseReleaseModels {
    private PoetryCourseReleaseModels() {}

    public record CourseRelease(
        @JsonProperty("course_id") String courseId,
        @JsonProperty("release_id") String releaseId,
        @JsonProperty("release_hash") String releaseHash,
        @JsonProperty("progression_hash") String progressionHash,
        @JsonProperty("experience_hash") String experienceHash,
        @JsonProperty("bundle_hash") String bundleHash,
        @JsonProperty("published_by") String publishedBy,
        @JsonProperty("published_at") String publishedAt,
        @JsonProperty("manifest_json") String manifestJson) {}

    public record CoursePointer(
        @JsonProperty("course_id") String courseId,
        @JsonProperty("active_release_id") String activeReleaseId,
        @JsonProperty("active_release_hash") String activeReleaseHash,
        @JsonProperty("updated_by") String updatedBy,
        @JsonProperty("updated_at") String updatedAt) {}

    public record RollbackRequest(
        @JsonProperty("target_release_id") String targetReleaseId,
        @JsonProperty("reason") String reason,
        @JsonProperty("actor_id") String actorId,
        @JsonProperty("updated_at") String updatedAt) {}

    public record CourseReleaseView(CoursePointer pointer, CourseRelease active) {}
}

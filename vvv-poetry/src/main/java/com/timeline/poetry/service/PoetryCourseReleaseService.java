package com.timeline.poetry.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.timeline.poetry.api.PoetryCourseReleaseModels.CoursePointer;
import com.timeline.poetry.api.PoetryCourseReleaseModels.CourseRelease;
import com.timeline.poetry.api.PoetryCourseReleaseModels.CourseReleaseView;
import com.timeline.poetry.api.PoetryCourseReleaseModels.RollbackRequest;
import com.timeline.poetry.persistence.PoetryCourseReleaseMapper;
import com.timeline.poetry.service.PoetryDraftService.Invalid;
import java.time.Instant;
import java.util.regex.Pattern;

/**
 * Human-gated course release pointer. The studio compiles and reviews the manifest; this service stores it
 * immutably and moves one pointer per course. A release must be for the same course, carry a valid hash and
 * its stored manifest must agree. Rollback only moves the pointer back to an already stored release.
 */
public class PoetryCourseReleaseService {
    private static final Pattern HASH = Pattern.compile("^[a-f0-9]{64}$");
    private final PoetryCourseReleaseMapper mapper;
    private final ObjectMapper json;

    public PoetryCourseReleaseService(PoetryCourseReleaseMapper mapper, ObjectMapper json) {
        this.mapper = mapper; this.json = json;
    }

    public CourseReleaseView publish(String courseId, CourseRelease req, String actorId, String now) {
        if (courseId == null || courseId.isBlank() || req == null) throw new Invalid("course_id and release body are required");
        if (req.releaseId() == null || req.releaseId().isBlank() || req.releaseHash() == null || !HASH.matcher(req.releaseHash()).matches())
            throw new Invalid("release_id and 64-hex release_hash are required");
        if (req.manifestJson() == null || req.manifestJson().isBlank()) throw new Invalid("manifest_json is required");
        try {
            JsonNode manifest = json.readTree(req.manifestJson());
            String declaredCourse = manifest.path("course_id").asText("");
            String declaredHash = manifest.path("release_hash").asText("");
            if (!courseId.equals(declaredCourse)) throw new Invalid("manifest course_id does not match the route");
            if (!req.releaseHash().equals(declaredHash)) throw new Invalid("manifest release_hash does not match release_hash");
            String bundleHash = manifest.path("bundle").path("hash").asText("");
            if (!HASH.matcher(bundleHash).matches()) throw new Invalid("manifest bundle.hash is not a 64-hex hash");
            String progressionHash = manifest.path("progression").path("hash").asText("");
            String experienceHash = manifest.path("experience").path("hash").asText("");
            if (!progressionHash.startsWith("sha256:") || !experienceHash.startsWith("sha256:"))
                throw new Invalid("manifest progression/experience hashes are required");
        } catch (Invalid ex) {
            throw ex;
        } catch (Exception ex) {
            throw new Invalid("manifest_json is not valid JSON");
        }
        CourseRelease existing = mapper.release(req.releaseHash());
        if (existing != null) {
            if (!courseId.equals(existing.courseId())) throw new Invalid("release_hash already belongs to another course");
            return view(courseId);
        }
        CourseRelease stored = new CourseRelease(courseId, req.releaseId(), req.releaseHash(),
            req.progressionHash(), req.experienceHash(), req.bundleHash(), actorId == null ? req.publishedBy() : actorId,
            now == null ? Instant.now().toString() : now, req.manifestJson());
        if (stored.publishedBy() == null || stored.publishedBy().isBlank()) throw new Invalid("published_by is required");
        mapper.insertRelease(stored);
        movePointer(courseId, stored.releaseId(), stored.releaseHash(), stored.publishedBy(), stored.publishedAt());
        return view(courseId);
    }

    public CourseReleaseView rollback(String courseId, RollbackRequest req) {
        if (req == null || req.targetReleaseId() == null || req.reason() == null || req.reason().isBlank())
            throw new Invalid("target_release_id and reason are required");
        CourseRelease target = mapper.releaseById(courseId, req.targetReleaseId());
        if (target == null) throw new Invalid("target release does not belong to this course");
        CoursePointer pointer = mapper.pointer(courseId);
        if (pointer != null && target.releaseId().equals(pointer.activeReleaseId())) return view(courseId);
        String by = req.actorId() == null || req.actorId().isBlank() ? "system" : req.actorId();
        String at = req.updatedAt() == null || req.updatedAt().isBlank() ? Instant.now().toString() : req.updatedAt();
        movePointer(courseId, target.releaseId(), target.releaseHash(), by, at);
        return view(courseId);
    }

    public CourseReleaseView active(String courseId) { return view(courseId); }

    private void movePointer(String courseId, String releaseId, String releaseHash, String by, String at) {
        if (mapper.updatePointer(courseId, releaseId, releaseHash, by, at) == 0)
            mapper.insertPointer(courseId, releaseId, releaseHash, by, at);
    }

    private CourseReleaseView view(String courseId) {
        CoursePointer pointer = mapper.pointer(courseId);
        if (pointer == null) return new CourseReleaseView(null, null);
        return new CourseReleaseView(pointer, mapper.release(pointer.activeReleaseHash()));
    }
}

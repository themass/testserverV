package com.timeline.poetry.api;

import com.timeline.poetry.api.PoetryCourseReleaseModels.CourseRelease;
import com.timeline.poetry.api.PoetryCourseReleaseModels.CourseReleaseView;
import com.timeline.poetry.api.PoetryCourseReleaseModels.RollbackRequest;
import com.timeline.poetry.service.PoetryCourseReleaseService;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/** Human-only pointer writes (studio reviewer token); the active pointer is readable for the student client. */
@RestController
@RequestMapping("/api/poetry/v1")
public class PoetryCourseReleaseController {
    private final PoetryCourseReleaseService releases;
    private final String reviewerToken;
    private final String agentToken;

    public PoetryCourseReleaseController(PoetryCourseReleaseService releases, String reviewerToken, String agentToken) {
        this.releases = releases; this.reviewerToken = reviewerToken; this.agentToken = agentToken;
    }

    @PostMapping("/course/{courseId}/release")
    public ResponseEntity<PoetryModels.Response<CourseReleaseView>> publish(
        @RequestHeader(name = PoetryStudioWriteController.TOKEN, required = false) String token,
        @PathVariable("courseId") String courseId, @RequestBody CourseRelease body) {
        ResponseEntity<PoetryModels.Response<CourseReleaseView>> denied = gate(token);
        if (denied != null) return denied;
        return ResponseEntity.ok(new PoetryModels.Response<>(200, releases.publish(courseId, body, body.publishedBy(), body.publishedAt()), null));
    }

    @PostMapping("/course/{courseId}/rollback")
    public ResponseEntity<PoetryModels.Response<CourseReleaseView>> rollback(
        @RequestHeader(name = PoetryStudioWriteController.TOKEN, required = false) String token,
        @PathVariable("courseId") String courseId, @RequestBody RollbackRequest body) {
        ResponseEntity<PoetryModels.Response<CourseReleaseView>> denied = gate(token);
        if (denied != null) return denied;
        return ResponseEntity.ok(new PoetryModels.Response<>(200, releases.rollback(courseId, body), null));
    }

    @GetMapping("/course/{courseId}/release")
    public ResponseEntity<PoetryModels.Response<CourseReleaseView>> active(@PathVariable("courseId") String courseId) {
        return ResponseEntity.ok(new PoetryModels.Response<>(200, releases.active(courseId), null));
    }

    private <T> ResponseEntity<PoetryModels.Response<T>> gate(String token) {
        if (reviewerToken == null || reviewerToken.isBlank() || reviewerToken.equals(agentToken))
            return ResponseEntity.status(503).body(new PoetryModels.Response<>(503, null,
                "poetry.studioReviewerToken is not configured (and must differ from poetry.agentInternalToken): publishing stays closed"));
        if (token == null || !MessageDigest.isEqual(reviewerToken.getBytes(StandardCharsets.UTF_8), token.getBytes(StandardCharsets.UTF_8)))
            return ResponseEntity.status(401).body(new PoetryModels.Response<>(401, null,
                "invalid or missing " + PoetryStudioWriteController.TOKEN));
        return null;
    }
}

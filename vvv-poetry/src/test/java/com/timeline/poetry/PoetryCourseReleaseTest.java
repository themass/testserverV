package com.timeline.poetry;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.timeline.poetry.api.PoetryCourseReleaseController;
import com.timeline.poetry.api.PoetryCourseReleaseModels.CoursePointer;
import com.timeline.poetry.api.PoetryCourseReleaseModels.CourseRelease;
import com.timeline.poetry.api.PoetryCourseReleaseModels.RollbackRequest;
import com.timeline.poetry.persistence.PoetryCourseReleaseMapper;
import com.timeline.poetry.service.PoetryCourseReleaseService;
import com.timeline.poetry.service.PoetryDraftService.Invalid;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class PoetryCourseReleaseTest {
    private static final String COURSE = "course-chun-wang-classroom";
    private static final String HASH = "a".repeat(64);
    private static final String PHASH = "sha256:" + "b".repeat(64);
    private static final String EHASH = "sha256:" + "c".repeat(64);
    private static final String BHASH = "d".repeat(64);
    private PoetryCourseReleaseMapper mapper;
    private PoetryCourseReleaseService svc;

    @BeforeEach
    void setUp() {
        mapper = mock(PoetryCourseReleaseMapper.class);
        svc = new PoetryCourseReleaseService(mapper, new ObjectMapper());
    }

    private static String manifest(String courseId, String hash) {
        return "{\"course_id\":\"" + courseId + "\",\"release_hash\":\"" + hash + "\","
            + "\"progression\":{\"hash\":\"" + PHASH + "\"},\"experience\":{\"hash\":\"" + EHASH + "\"},"
            + "\"bundle\":{\"hash\":\"" + BHASH + "\"}}";
    }

    private static CourseRelease release(String id, String hash) {
        return new CourseRelease(COURSE, id, hash, PHASH, EHASH, BHASH, "release-1", "2026-12-23T00:00:00Z", manifest(COURSE, hash));
    }

    @Test
    void publishStoresManifestAndMovesPointer() {
        when(mapper.release(HASH)).thenReturn(null, release("rel-1", HASH));
        when(mapper.insertRelease(any())).thenReturn(1);
        when(mapper.updatePointer(COURSE, "rel-1", HASH, "release-1", "2026-12-23T00:00:00Z")).thenReturn(0);
        when(mapper.insertPointer(COURSE, "rel-1", HASH, "release-1", "2026-12-23T00:00:00Z")).thenReturn(1);
        when(mapper.pointer(COURSE)).thenReturn(new CoursePointer(COURSE, "rel-1", HASH, "release-1", "2026-12-23T00:00:00Z"));
        var view = svc.publish(COURSE, release("rel-1", HASH), "release-1", "2026-12-23T00:00:00Z");
        assertEquals("rel-1", view.pointer().activeReleaseId());
        assertEquals(HASH, view.active().releaseHash());
        verify(mapper).insertRelease(any());
    }

    @Test
    void publishRefusesManifestForAnotherCourseOrMismatchedHash() {
        assertThrows(Invalid.class, () -> svc.publish(COURSE,
            new CourseRelease(COURSE, "rel-1", HASH, PHASH, EHASH, BHASH, "r", "t", manifest("course-other", HASH)), "r", "t"));
        assertThrows(Invalid.class, () -> svc.publish(COURSE,
            new CourseRelease(COURSE, "rel-1", "e".repeat(64), PHASH, EHASH, BHASH, "r", "t", manifest(COURSE, HASH)), "r", "t"));
        verify(mapper, never()).insertRelease(any());
    }

    @Test
    void rollbackOnlyMovesPointerToStoredReleaseOfSameCourse() {
        when(mapper.releaseById(COURSE, "rel-1")).thenReturn(release("rel-1", HASH));
        when(mapper.pointer(COURSE)).thenReturn(
            new CoursePointer(COURSE, "rel-2", "f".repeat(64), "r", "t"),
            new CoursePointer(COURSE, "rel-1", HASH, "release-2", "u"));
        when(mapper.updatePointer(COURSE, "rel-1", HASH, "release-2", "u")).thenReturn(1);
        when(mapper.release(HASH)).thenReturn(release("rel-1", HASH));
        var view = svc.rollback(COURSE, new RollbackRequest("rel-1", "bad release", "release-2", "u"));
        assertEquals("rel-1", view.pointer().activeReleaseId());
        verify(mapper).updatePointer(COURSE, "rel-1", HASH, "release-2", "u");
        assertThrows(Invalid.class, () -> svc.rollback(COURSE, new RollbackRequest("missing", "x", "r", "t")));
    }

    @Test
    void controllerKeepsWritesClosedWithoutReviewerToken() {
        when(mapper.release(HASH)).thenReturn(null, release("rel-1", HASH));
        when(mapper.insertRelease(any())).thenReturn(1);
        when(mapper.pointer(COURSE)).thenReturn(new CoursePointer(COURSE, "rel-1", HASH, "release-1", "2026-12-23T00:00:00Z"));
        PoetryCourseReleaseController unset = new PoetryCourseReleaseController(svc, "", "agent");
        assertEquals(503, unset.publish(null, COURSE, release("rel-1", HASH)).getStatusCode().value());
        PoetryCourseReleaseController c = new PoetryCourseReleaseController(svc, "reviewer", "agent");
        assertEquals(401, c.publish("agent", COURSE, release("rel-1", HASH)).getStatusCode().value());
        assertEquals(200, c.publish("reviewer", COURSE, release("rel-1", HASH)).getStatusCode().value());
        verify(mapper, org.mockito.Mockito.times(1)).insertRelease(any());
        assertEquals(200, c.active(COURSE).getStatusCode().value());
    }
}

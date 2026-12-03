# Oynatıcı – Odaklı Kaynak İncelemesi

Bu dosya yalnızca oynatıcı ve oynatma istekleriyle ilgili kaynaklardan üretilmiştir.
Tam kaynak deposu: https://github.com/thechampisher/src-f0f9f854de011e
Bulunan ilgili dosya sayısı: 21615


## 02-apktool/base/smali_classes6/androidx/media3/exoplayer/ExoPlayerImplInternal.smali
```text

... satırlar 1-270 ...
1: .class final Landroidx/media3/exoplayer/ExoPlayerImplInternal;
2: .super Ljava/lang/Object;
3: .source "ExoPlayerImplInternal.java"
4: 
5: # interfaces
6: .implements Landroid/os/Handler$Callback;
7: .implements Landroidx/media3/exoplayer/source/MediaPeriod$Callback;
8: .implements Landroidx/media3/exoplayer/trackselection/TrackSelector$InvalidationListener;
9: .implements Landroidx/media3/exoplayer/MediaSourceList$MediaSourceListInfoRefreshListener;
10: .implements Landroidx/media3/exoplayer/DefaultMediaClock$PlaybackParametersListener;
11: .implements Landroidx/media3/exoplayer/PlayerMessage$Sender;
12: .implements Landroidx/media3/common/audio/AudioFocusManager$PlayerControl;
13: .implements Landroidx/media3/exoplayer/video/VideoFrameMetadataListener;
14: 
15: 
16: # annotations
17: .annotation system Ldalvik/annotation/MemberClasses;
18:     value = {
19:         Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdateListener;,
20:         Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;,
21:         Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;,
22:         Landroidx/media3/exoplayer/ExoPlayerImplInternal$MediaSourceListUpdateMessage;,
23:         Landroidx/media3/exoplayer/ExoPlayerImplInternal$MoveMediaItemsMessage;,
24:         Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;,
25:         Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;
26:     }
27: .end annotation
28: 
29: 
30: # static fields
31: .field private static final BUFFERING_MAXIMUM_INTERVAL_MS:J
32: 
33: .field private static final DURATION_TO_ADVANCE_READING_THRESHOLD_US:J = 0x989680L
34: 
35: .field private static final MSG_ADD_MEDIA_SOURCES:I = 0x12
36: 
37: .field private static final MSG_ATTEMPT_RENDERER_ERROR_RECOVERY:I = 0x19
38: 
39: .field private static final MSG_AUDIO_FOCUS_PLAYER_COMMAND:I = 0x21
40: 
41: .field private static final MSG_AUDIO_FOCUS_VOLUME_MULTIPLIER:I = 0x22
42: 
43: .field private static final MSG_DO_SOME_WORK:I = 0x2
44: 
45: .field private static final MSG_MOVE_MEDIA_SOURCES:I = 0x13
46: 
47: .field private static final MSG_PERIOD_PREPARED:I = 0x8
48: 
49: .field private static final MSG_PLAYBACK_PARAMETERS_CHANGED_INTERNAL:I = 0x10
50: 
51: .field private static final MSG_PLAYLIST_UPDATE_REQUESTED:I = 0x16
52: 
53: .field private static final MSG_PREPARE:I = 0x1d
54: 
55: .field private static final MSG_RELEASE:I = 0x7
56: 
57: .field private static final MSG_REMOVE_MEDIA_SOURCES:I = 0x14
58: 
59: .field private static final MSG_RENDERER_CAPABILITIES_CHANGED:I = 0x1a
60: 
61: .field private static final MSG_SEEK_COMPLETED_IN_SCRUBBING_MODE:I = 0x25
62: 
63: .field private static final MSG_SEEK_TO:I = 0x3
64: 
65: .field private static final MSG_SEND_MESSAGE:I = 0xe
66: 
67: .field private static final MSG_SEND_MESSAGE_TO_TARGET_THREAD:I = 0xf
68: 
69: .field private static final MSG_SET_AUDIO_ATTRIBUTES:I = 0x1f
70: 
71: .field private static final MSG_SET_AUDIO_SESSION_ID:I = 0x28
72: 
73: .field private static final MSG_SET_ENFORCE_AD_PLAYBACK_ON_TIMELINE_REFRESH:I = 0x18
74: 
75: .field private static final MSG_SET_FOREGROUND_MODE:I = 0xd
76: 
77: .field private static final MSG_SET_IMAGE_METADATA_LISTENER:I = 0x27
78: 
79: .field private static final MSG_SET_MEDIA_SOURCES:I = 0x11
80: 
81: .field private static final MSG_SET_PAUSE_AT_END_OF_WINDOW:I = 0x17
82: 
83: .field private static final MSG_SET_PLAYBACK_PARAMETERS:I = 0x4
84: 
85: .field private static final MSG_SET_PLAY_WHEN_READY:I = 0x1
86: 
87: .field private static final MSG_SET_PRELOAD_CONFIGURATION:I = 0x1c
88: 
89: .field private static final MSG_SET_REPEAT_MODE:I = 0xb
90: 
91: .field private static final MSG_SET_SCRUBBING_MODE_ENABLED:I = 0x24
92: 
93: .field private static final MSG_SET_SCRUBBING_MODE_PARAMETERS:I = 0x26
94: 
95: .field private static final MSG_SET_SEEK_PARAMETERS:I = 0x5
96: 
97: .field private static final MSG_SET_SHUFFLE_ENABLED:I = 0xc
98: 
99: .field private static final MSG_SET_SHUFFLE_ORDER:I = 0x15
100: 
101: .field private static final MSG_SET_VIDEO_FRAME_METADATA_LISTENER:I = 0x23
102: 
103: .field private static final MSG_SET_VIDEO_OUTPUT:I = 0x1e
104: 
105: .field private static final MSG_SET_VOLUME:I = 0x20
106: 
107: .field private static final MSG_SOURCE_CONTINUE_LOADING_REQUESTED:I = 0x9
108: 
109: .field private static final MSG_STOP:I = 0x6
110: 
111: .field private static final MSG_TRACK_SELECTION_INVALIDATED:I = 0xa
112: 
113: .field private static final MSG_UPDATE_MEDIA_SOURCES_WITH_MEDIA_ITEMS:I = 0x1b
114: 
115: .field private static final PLAYBACK_BUFFER_EMPTY_THRESHOLD_US:J = 0x7a120L
116: 
117: .field private static final PLAYBACK_STUCK_AFTER_MS:I = 0xfa0
118: 
119: .field private static final READY_MAXIMUM_INTERVAL_MS:J = 0x3e8L
120: 
121: .field private static final TAG:Ljava/lang/String; = "ExoPlayerImplInternal"
122: 
123: 
124: # instance fields
125: .field private final analyticsCollector:Landroidx/media3/exoplayer/analytics/AnalyticsCollector;
126: 
127: .field private final applicationLooperHandler:Landroidx/media3/common/util/HandlerWrapper;
128: 
129: .field private final audioFocusManager:Landroidx/media3/common/audio/AudioFocusManager;
130: 
131: .field private final backBufferDurationUs:J
132: 
133: .field private final clock:Landroidx/media3/common/util/Clock;
134: 
135: .field private deliverPendingMessageAtStartPositionRequired:Z
136: 
137: .field private droppedSeeksWhileScrubbing:I
138: 
139: .field private final dynamicSchedulingEnabled:Z
140: 
141: .field private final emptyTrackSelectorResult:Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
142: 
143: .field private enabledRendererCount:I
144: 
145: .field private enforceAdPlaybackOnTimelineRefresh:Z
146: 
147: .field private foregroundMode:Z
148: 
149: .field private final handler:Landroidx/media3/common/util/HandlerWrapper;
150: 
151: .field private final hasSecondaryRenderers:Z
152: 
153: .field private isPrewarmingDisabledUntilNextTransition:Z
154: 
155: .field private isRebuffering:Z
156: 
157: .field private lastPreloadPoolInvalidationTimeline:Landroidx/media3/common/Timeline;
158: 
159: .field private lastRebufferRealtimeMs:J
160: 
161: .field private final livePlaybackSpeedControl:Landroidx/media3/exoplayer/LivePlaybackSpeedControl;
162: 
163: .field private final loadControl:Landroidx/media3/exoplayer/LoadControl;
164: 
165: .field private final mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
166: 
167: .field private final mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
168: 
169: .field private nextPendingMessageIndexHint:I
170: 
171: .field private offloadSchedulingEnabled:Z
172: 
173: .field private pauseAtEndOfWindow:Z
174: 
175: .field private pendingInitialSeekPosition:Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;
176: 
177: .field private final pendingMessages:Ljava/util/ArrayList;
178:     .annotation system Ldalvik/annotation/Signature;
179:         value = {
180:             "Ljava/util/ArrayList<",
181:             "Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;",
182:             ">;"
183:         }
184:     .end annotation
185: .end field
186: 
187: .field private pendingPauseAtEndOfPeriod:Z
188: 
189: .field private pendingRecoverableRendererError:Landroidx/media3/exoplayer/ExoPlaybackException;
190: 
191: .field private final perStreamMediaProgressionEnabled:Z
192: 
193: .field private final period:Landroidx/media3/common/Timeline$Period;
194: 
195: .field private playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
196: 
197: .field private playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
198: 
199: .field private final playbackInfoUpdateListener:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdateListener;
200: 
201: .field private final playbackLooper:Landroid/os/Looper;
202: 
203: .field private final playbackLooperProvider:Landroidx/media3/exoplayer/PlaybackLooperProvider;
204: 
205: .field private playbackMaybeBecameStuckAtMs:J
206: 
207: .field private final playerId:Landroidx/media3/exoplayer/analytics/PlayerId;
208: 
209: .field private preloadConfiguration:Landroidx/media3/exoplayer/ExoPlayer$PreloadConfiguration;
210: 
211: .field private prewarmingMediaPeriodDiscontinuity:J
212: 
213: .field private final queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
214: 
215: .field private queuedSeekWhileScrubbing:Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;
216: 
217: .field private final releaseTimeoutMs:J
218: 
219: .field private releasedOnApplicationThread:Z
220: 
221: .field private final rendererCapabilities:[Landroidx/media3/exoplayer/RendererCapabilities;
222: 
223: .field private rendererPositionElapsedRealtimeUs:J
224: 
225: .field private rendererPositionUs:J
226: 
227: .field private final rendererReportedReady:[Z
228: 
229: .field private final renderers:[Landroidx/media3/exoplayer/RendererHolder;
230: 
231: .field private repeatMode:I
232: 
233: .field private requestForRendererSleep:Z
234: 
235: .field private final retainBackBufferFromKeyframe:Z
236: 
237: .field private scrubbingModeEnabled:Z
238: 
239: .field private scrubbingModeParameters:Landroidx/media3/exoplayer/ScrubbingModeParameters;
240: 
241: .field private scrubbingModeSeekParameters:Landroidx/media3/exoplayer/SeekParameters;
242: 
243: .field private seekIsPendingWhileScrubbing:Z
244: 
245: .field private seekParameters:Landroidx/media3/exoplayer/SeekParameters;
246: 
247: .field private setForegroundModeTimeoutMs:J
248: 
249: .field private shouldContinueLoading:Z
250: 
251: .field private shuffleModeEnabled:Z
252: 
253: .field private final trackSelector:Landroidx/media3/exoplayer/trackselection/TrackSelector;
254: 
255: .field private volume:F
256: 
257: .field private final window:Landroidx/media3/common/Timeline$Window;
258: 
259: 
260: # direct methods
261: .method public static synthetic $r8$lambda$4ByVomVrDZGMrfXELlhTrFd0naQ(Landroidx/media3/exoplayer/ExoPlayerImplInternal;Landroidx/media3/exoplayer/MediaPeriodInfo;J)Landroidx/media3/exoplayer/MediaPeriodHolder;
262:     .locals 0
263: 
264:     invoke-direct {p0, p1, p2, p3}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->createMediaPeriodHolder(Landroidx/media3/exoplayer/MediaPeriodInfo;J)Landroidx/media3/exoplayer/MediaPeriodHolder;
265: 
266:     move-result-object p0
267: 
268:     return-object p0
269: .end method
270: 

... satırlar 272-292 ...
272:     .locals 2
273: 
274:     const-wide/16 v0, 0x2710
275: 
276:     .line 195
277:     invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->usToMs(J)J
278: 
279:     move-result-wide v0
280: 
281:     sput-wide v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->BUFFERING_MAXIMUM_INTERVAL_MS:J
282: 
283:     return-void
284: .end method
285: 
286: .method public constructor <init>(Landroid/content/Context;[Landroidx/media3/exoplayer/Renderer;[Landroidx/media3/exoplayer/Renderer;Landroidx/media3/exoplayer/trackselection/TrackSelector;Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;Landroidx/media3/exoplayer/LoadControl;Landroidx/media3/exoplayer/upstream/BandwidthMeter;IZLandroidx/media3/exoplayer/analytics/AnalyticsCollector;Landroidx/media3/exoplayer/SeekParameters;Landroidx/media3/exoplayer/LivePlaybackSpeedControl;JZZZLandroid/os/Looper;Landroidx/media3/common/util/Clock;Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdateListener;Landroidx/media3/exoplayer/analytics/PlayerId;Landroidx/media3/exoplayer/PlaybackLooperProvider;Landroidx/media3/exoplayer/ExoPlayer$PreloadConfiguration;Landroidx/media3/exoplayer/video/VideoFrameMetadataListener;Z)V
287:     .locals 12
288: 
289:     move-object/from16 v0, p4
290: 
291:     move-object/from16 v1, p6
292: 

... satırlar 300-466 ...
300:     invoke-direct {p0}, Ljava/lang/Object;-><init>()V
301: 
302:     const-wide v6, -0x7fffffffffffffffL    # -4.9E-324
303: 
304:     .line 278
305:     iput-wide v6, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->prewarmingMediaPeriodDiscontinuity:J
306: 
307:     move-object/from16 v8, p20
308: 
309:     .line 307
310:     iput-object v8, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdateListener:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdateListener;
311: 
312:     .line 308
313:     iput-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->trackSelector:Landroidx/media3/exoplayer/trackselection/TrackSelector;
314: 
315:     move-object/from16 v8, p5
316: 
317:     .line 309
318:     iput-object v8, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->emptyTrackSelectorResult:Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
319: 
320:     .line 310
321:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->loadControl:Landroidx/media3/exoplayer/LoadControl;
322: 
323:     move/from16 v9, p8
324: 
325:     .line 311
326:     iput v9, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->repeatMode:I
327: 
328:     move/from16 v9, p9
329: 
330:     .line 312
331:     iput-boolean v9, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shuffleModeEnabled:Z
332: 
333:     move-object/from16 v9, p11
334: 
335:     .line 313
336:     iput-object v9, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->seekParameters:Landroidx/media3/exoplayer/SeekParameters;
337: 
338:     move-object/from16 v9, p12
339: 
340:     .line 314
341:     iput-object v9, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->livePlaybackSpeedControl:Landroidx/media3/exoplayer/LivePlaybackSpeedControl;
342: 
343:     .line 315
344:     iput-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->releaseTimeoutMs:J
345: 
346:     .line 316
347:     iput-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setForegroundModeTimeoutMs:J
348: 
349:     move/from16 v2, p15
350: 
351:     .line 317
352:     iput-boolean v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pauseAtEndOfWindow:Z
353: 
354:     move/from16 v2, p16
355: 
356:     .line 318
357:     iput-boolean v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->dynamicSchedulingEnabled:Z
358: 
359:     move/from16 v2, p17
360: 
361:     .line 319
362:     iput-boolean v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->perStreamMediaProgressionEnabled:Z
363: 
364:     .line 320
365:     iput-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->clock:Landroidx/media3/common/util/Clock;
366: 
367:     .line 321
368:     iput-object v5, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;
369: 
370:     move-object/from16 v2, p23
371: 
372:     .line 322
373:     iput-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->preloadConfiguration:Landroidx/media3/exoplayer/ExoPlayer$PreloadConfiguration;
374: 
375:     move-object/from16 v3, p10
376: 
377:     .line 323
378:     iput-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->analyticsCollector:Landroidx/media3/exoplayer/analytics/AnalyticsCollector;
379: 
380:     const/high16 v9, 0x3f800000    # 1.0f
381: 
382:     .line 324
383:     iput v9, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->volume:F
384: 
385:     .line 325
386:     sget-object v9, Landroidx/media3/exoplayer/ScrubbingModeParameters;->DEFAULT:Landroidx/media3/exoplayer/ScrubbingModeParameters;
387: 
388:     iput-object v9, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeParameters:Landroidx/media3/exoplayer/ScrubbingModeParameters;
389: 
390:     move/from16 v9, p25
391: 
392:     .line 326
393:     iput-boolean v9, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enforceAdPlaybackOnTimelineRefresh:Z
394: 
395:     .line 328
396:     iput-wide v6, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackMaybeBecameStuckAtMs:J
397: 
398:     .line 329
399:     iput-wide v6, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->lastRebufferRealtimeMs:J
400: 
401:     .line 330
402:     invoke-interface {v1, v5}, Landroidx/media3/exoplayer/LoadControl;->getBackBufferDurationUs(Landroidx/media3/exoplayer/analytics/PlayerId;)J
403: 
404:     move-result-wide v6
405: 
406:     iput-wide v6, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->backBufferDurationUs:J
407: 
408:     .line 331
409:     invoke-interface {v1, v5}, Landroidx/media3/exoplayer/LoadControl;->retainBackBufferFromKeyframe(Landroidx/media3/exoplayer/analytics/PlayerId;)Z
410: 
411:     move-result v1
412: 
413:     iput-boolean v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->retainBackBufferFromKeyframe:Z
414: 
415:     .line 332
416:     sget-object v1, Landroidx/media3/common/Timeline;->EMPTY:Landroidx/media3/common/Timeline;
417: 
418:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->lastPreloadPoolInvalidationTimeline:Landroidx/media3/common/Timeline;
419: 
420:     .line 334
421:     invoke-static {v8}, Landroidx/media3/exoplayer/PlaybackInfo;->createDummy(Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;)Landroidx/media3/exoplayer/PlaybackInfo;
422: 
423:     move-result-object v1
424: 
425:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
426: 
427:     .line 335
428:     new-instance v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
429: 
430:     iget-object v6, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
431: 
432:     invoke-direct {v1, v6}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;-><init>(Landroidx/media3/exoplayer/PlaybackInfo;)V
433: 
434:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
435: 
436:     .line 336
437:     array-length v1, p2
438: 
439:     new-array v1, v1, [Landroidx/media3/exoplayer/RendererCapabilities;
440: 
441:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererCapabilities:[Landroidx/media3/exoplayer/RendererCapabilities;
442: 
443:     .line 337
444:     array-length v1, p2
445: 
446:     new-array v1, v1, [Z
447: 
448:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererReportedReady:[Z
449: 
450:     .line 340
451:     invoke-virtual {v0}, Landroidx/media3/exoplayer/trackselection/TrackSelector;->getRendererCapabilitiesListener()Landroidx/media3/exoplayer/RendererCapabilities$Listener;
452: 
453:     move-result-object v1
454: 
455:     .line 343
456:     array-length v6, p2
457: 
458:     new-array v6, v6, [Landroidx/media3/exoplayer/RendererHolder;
459: 
460:     iput-object v6, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
461: 
462:     const/4 v6, 0x0
463: 
464:     move v7, v6
465: 
466:     .line 344

... satırlar 472-590 ...
472:     if-ge v6, v8, :cond_2
473: 
474:     .line 345
475:     aget-object v8, p2, v6
476: 
477:     invoke-interface {v8, v6, v5, v4}, Landroidx/media3/exoplayer/Renderer;->init(ILandroidx/media3/exoplayer/analytics/PlayerId;Landroidx/media3/common/util/Clock;)V
478: 
479:     .line 346
480:     iget-object v8, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererCapabilities:[Landroidx/media3/exoplayer/RendererCapabilities;
481: 
482:     aget-object v10, p2, v6
483: 
484:     invoke-interface {v10}, Landroidx/media3/exoplayer/Renderer;->getCapabilities()Landroidx/media3/exoplayer/RendererCapabilities;
485: 
486:     move-result-object v10
487: 
488:     aput-object v10, v8, v6
489: 
490:     if-eqz v1, :cond_0
491: 
492:     .line 348
493:     iget-object v8, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererCapabilities:[Landroidx/media3/exoplayer/RendererCapabilities;
494: 
495:     aget-object v8, v8, v6
496: 
497:     invoke-interface {v8, v1}, Landroidx/media3/exoplayer/RendererCapabilities;->setListener(Landroidx/media3/exoplayer/RendererCapabilities$Listener;)V
498: 
499:     .line 350
500:     :cond_0
501:     aget-object v8, p3, v6
502: 
503:     if-eqz v8, :cond_1
504: 
505:     .line 351
506:     invoke-interface {v8, v6, v5, v4}, Landroidx/media3/exoplayer/Renderer;->init(ILandroidx/media3/exoplayer/analytics/PlayerId;Landroidx/media3/common/util/Clock;)V
507: 
508:     move v7, v9
509: 
510:     .line 354
511:     :cond_1
512:     iget-object v8, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
513: 
514:     new-instance v9, Landroidx/media3/exoplayer/RendererHolder;
515: 
516:     aget-object v10, p2, v6
517: 
518:     aget-object v11, p3, v6
519: 
520:     invoke-direct {v9, v10, v11, v6}, Landroidx/media3/exoplayer/RendererHolder;-><init>(Landroidx/media3/exoplayer/Renderer;Landroidx/media3/exoplayer/Renderer;I)V
521: 
522:     aput-object v9, v8, v6
523: 
524:     add-int/lit8 v6, v6, 0x1
525: 
526:     goto :goto_0
527: 
528:     .line 356
529:     :cond_2
530:     iput-boolean v7, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->hasSecondaryRenderers:Z
531: 
532:     .line 358
533:     new-instance v1, Landroidx/media3/exoplayer/DefaultMediaClock;
534: 
535:     invoke-direct {v1, p0, v4}, Landroidx/media3/exoplayer/DefaultMediaClock;-><init>(Landroidx/media3/exoplayer/DefaultMediaClock$PlaybackParametersListener;Landroidx/media3/common/util/Clock;)V
536: 
537:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
538: 
539:     .line 359
540:     new-instance v1, Ljava/util/ArrayList;
541: 
542:     invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
543: 
544:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
545: 
546:     .line 360
547:     new-instance v1, Landroidx/media3/common/Timeline$Window;
548: 
549:     invoke-direct {v1}, Landroidx/media3/common/Timeline$Window;-><init>()V
550: 
551:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
552: 
553:     .line 361
554:     new-instance v1, Landroidx/media3/common/Timeline$Period;
555: 
556:     invoke-direct {v1}, Landroidx/media3/common/Timeline$Period;-><init>()V
557: 
558:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
559: 
560:     move-object/from16 v1, p7
561: 
562:     .line 362
563:     invoke-virtual {v0, p0, v1}, Landroidx/media3/exoplayer/trackselection/TrackSelector;->init(Landroidx/media3/exoplayer/trackselection/TrackSelector$InvalidationListener;Landroidx/media3/exoplayer/upstream/BandwidthMeter;)V
564: 
565:     .line 364
566:     iput-boolean v9, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->deliverPendingMessageAtStartPositionRequired:Z
567: 
568:     const/4 v0, 0x0
569: 
570:     move-object/from16 v6, p18
571: 
572:     .line 366
573:     invoke-interface {v4, v6, v0}, Landroidx/media3/common/util/Clock;->createHandler(Landroid/os/Looper;Landroid/os/Handler$Callback;)Landroidx/media3/common/util/HandlerWrapper;
574: 
575:     move-result-object v0
576: 
577:     iput-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->applicationLooperHandler:Landroidx/media3/common/util/HandlerWrapper;
578: 
579:     .line 367
580:     new-instance v6, Landroidx/media3/exoplayer/MediaPeriodQueue;
581: 
582:     new-instance v7, Landroidx/media3/exoplayer/ExoPlayerImplInternal$$ExternalSyntheticLambda3;
583: 
584:     invoke-direct {v7, p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/exoplayer/ExoPlayerImplInternal;)V
585: 
586:     array-length p2, p2
587: 
588:     move/from16 p16, p2
589: 
590:     move-object/from16 p13, v0

... satırlar 595-615 ...
595: 
596:     move-object/from16 p11, v6
597: 
598:     move-object/from16 p14, v7
599: 
600:     invoke-direct/range {p11 .. p16}, Landroidx/media3/exoplayer/MediaPeriodQueue;-><init>(Landroidx/media3/exoplayer/analytics/AnalyticsCollector;Landroidx/media3/common/util/HandlerWrapper;Landroidx/media3/exoplayer/MediaPeriodHolder$Factory;Landroidx/media3/exoplayer/ExoPlayer$PreloadConfiguration;I)V
601: 
602:     move-object/from16 v0, p11
603: 
604:     move-object/from16 p2, p13
605: 
606:     iput-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
607: 
608:     .line 374
609:     new-instance v0, Landroidx/media3/exoplayer/MediaSourceList;
610: 
611:     move-object/from16 p12, p0
612: 
613:     move-object/from16 p14, p2
614: 
615:     move-object/from16 p13, p10

... satırlar 618-832 ...
618: 
619:     move-object/from16 p16, v1
620: 
621:     move-object/from16 p15, v5
622: 
623:     invoke-direct/range {p11 .. p16}, Landroidx/media3/exoplayer/MediaSourceList;-><init>(Landroidx/media3/exoplayer/MediaSourceList$MediaSourceListInfoRefreshListener;Landroidx/media3/exoplayer/analytics/AnalyticsCollector;Landroidx/media3/common/util/HandlerWrapper;Landroidx/media3/exoplayer/analytics/PlayerId;Landroidx/media3/exoplayer/upstream/BandwidthMeter;)V
624: 
625:     iput-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
626: 
627:     if-nez p22, :cond_3
628: 
629:     .line 383
630:     new-instance v0, Landroidx/media3/exoplayer/PlaybackLooperProvider;
631: 
632:     invoke-direct {v0}, Landroidx/media3/exoplayer/PlaybackLooperProvider;-><init>()V
633: 
634:     goto :goto_1
635: 
636:     :cond_3
637:     move-object/from16 v0, p22
638: 
639:     :goto_1
640:     iput-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackLooperProvider:Landroidx/media3/exoplayer/PlaybackLooperProvider;
641: 
642:     .line 384
643:     invoke-virtual {v0}, Landroidx/media3/exoplayer/PlaybackLooperProvider;->obtainLooper()Landroid/os/Looper;
644: 
645:     move-result-object v0
646: 
647:     iput-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackLooper:Landroid/os/Looper;
648: 
649:     .line 385
650:     invoke-interface {v4, v0, p0}, Landroidx/media3/common/util/Clock;->createHandler(Landroid/os/Looper;Landroid/os/Handler$Callback;)Landroidx/media3/common/util/HandlerWrapper;
651: 
652:     move-result-object v1
653: 
654:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
655: 
656:     .line 387
657:     new-instance v2, Landroidx/media3/common/audio/AudioFocusManager;
658: 
659:     invoke-direct {v2, p1, v0, p0}, Landroidx/media3/common/audio/AudioFocusManager;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroidx/media3/common/audio/AudioFocusManager$PlayerControl;)V
660: 
661:     iput-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->audioFocusManager:Landroidx/media3/common/audio/AudioFocusManager;
662: 
663:     .line 388
664:     new-instance p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$$ExternalSyntheticLambda4;
665: 
666:     move-object/from16 v0, p24
667: 
668:     invoke-direct {p1, p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/exoplayer/ExoPlayerImplInternal;Landroidx/media3/exoplayer/video/VideoFrameMetadataListener;)V
669: 
670:     const/16 v0, 0x23
671: 
672:     .line 395
673:     invoke-interface {v1, v0, p1}, Landroidx/media3/common/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroidx/media3/common/util/HandlerWrapper$Message;
674: 
675:     move-result-object p1
676: 
677:     .line 396
678:     invoke-interface {p1}, Landroidx/media3/common/util/HandlerWrapper$Message;->sendToTarget()V
679: 
680:     .line 398
681:     new-instance p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$$ExternalSyntheticLambda5;
682: 
683:     invoke-direct {p1, p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$$ExternalSyntheticLambda5;-><init>(Landroidx/media3/exoplayer/ExoPlayerImplInternal;)V
684: 
685:     const/16 v0, 0x27
686: 
687:     .line 405
688:     invoke-interface {v1, v0, p1}, Landroidx/media3/common/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroidx/media3/common/util/HandlerWrapper$Message;
689: 
690:     move-result-object p1
691: 
692:     .line 406
693:     invoke-interface {p1}, Landroidx/media3/common/util/HandlerWrapper$Message;->sendToTarget()V
694: 
695:     return-void
696: .end method
697: 
698: .method static synthetic access$1000(Landroidx/media3/exoplayer/ExoPlayerImplInternal;)Z
699:     .locals 0
700: 
701:     .line 99
702:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isDynamicSchedulingEnabled()Z
703: 
704:     move-result p0
705: 
706:     return p0
707: .end method
708: 
709: .method static synthetic access$1100(Landroidx/media3/exoplayer/ExoPlayerImplInternal;)Z
710:     .locals 0
711: 
712:     .line 99
713:     iget-boolean p0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->offloadSchedulingEnabled:Z
714: 
715:     return p0
716: .end method
717: 
718: .method static synthetic access$1200(Landroidx/media3/exoplayer/ExoPlayerImplInternal;)Landroidx/media3/common/util/HandlerWrapper;
719:     .locals 0
720: 
721:     .line 99
722:     iget-object p0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
723: 
724:     return-object p0
725: .end method
726: 
727: .method static synthetic access$902(Landroidx/media3/exoplayer/ExoPlayerImplInternal;Z)Z
728:     .locals 0
729: 
730:     .line 99
731:     iput-boolean p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->requestForRendererSleep:Z
732: 
733:     return p1
734: .end method
735: 
736: .method private addMediaItemsInternal(Landroidx/media3/exoplayer/ExoPlayerImplInternal$MediaSourceListUpdateMessage;I)V
737:     .locals 2
738:     .annotation system Ldalvik/annotation/Throws;
739:         value = {
740:             Landroidx/media3/exoplayer/ExoPlaybackException;
741:         }
742:     .end annotation
743: 
744:     .line 1096
745:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
746: 
747:     const/4 v1, 0x1
748: 
749:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;->incrementPendingOperationAcks(I)V
750: 
751:     .line 1097
752:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
753: 
754:     const/4 v1, -0x1
755: 
756:     if-ne p2, v1, :cond_0
757: 
758:     .line 1099
759:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaSourceList;->getSize()I
760: 
761:     move-result p2
762: 
763:     .line 1100
764:     :cond_0
765:     invoke-static {p1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$MediaSourceListUpdateMessage;->access$300(Landroidx/media3/exoplayer/ExoPlayerImplInternal$MediaSourceListUpdateMessage;)Ljava/util/List;
766: 
767:     move-result-object v1
768: 
769:     .line 1101
770:     invoke-static {p1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$MediaSourceListUpdateMessage;->access$400(Landroidx/media3/exoplayer/ExoPlayerImplInternal$MediaSourceListUpdateMessage;)Landroidx/media3/exoplayer/source/ShuffleOrder;
771: 
772:     move-result-object p1
773: 
774:     .line 1098
775:     invoke-virtual {v0, p2, v1, p1}, Landroidx/media3/exoplayer/MediaSourceList;->addMediaSources(ILjava/util/List;Landroidx/media3/exoplayer/source/ShuffleOrder;)Landroidx/media3/common/Timeline;
776: 
777:     move-result-object p1
778: 
779:     const/4 p2, 0x0
780: 
781:     .line 1102
782:     invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleMediaSourceListInfoRefreshed(Landroidx/media3/common/Timeline;Z)V
783: 
784:     return-void
785: .end method
786: 
787: .method private allowRenderersToRenderStartOfStreams()V
788:     .locals 3
789: 
790:     .line 3375
791:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
792: 
793:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
794: 
795:     move-result-object v0
796: 
797:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
798: 
799:     move-result-object v0
800: 
801:     const/4 v1, 0x0
802: 
803:     .line 3376
804:     :goto_0
805:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
806: 
807:     array-length v2, v2
808: 
809:     if-ge v1, v2, :cond_1
810: 
811:     .line 3377
812:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z
813: 
814:     move-result v2
815: 
816:     if-nez v2, :cond_0
817: 
818:     goto :goto_1
819: 
820:     .line 3380
821:     :cond_0
822:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
823: 
824:     aget-object v2, v2, v1
825: 
826:     invoke-virtual {v2}, Landroidx/media3/exoplayer/RendererHolder;->enableMayRenderStartOfStream()V
827: 
828:     :goto_1
829:     add-int/lit8 v1, v1, 0x1
830: 
831:     goto :goto_0
832: 

... satırlar 836-902 ...
836: 
837: .method private applyScrubbingModeParameters()V
838:     .locals 5
839:     .annotation system Ldalvik/annotation/Throws;
840:         value = {
841:             Landroidx/media3/exoplayer/ExoPlaybackException;
842:         }
843:     .end annotation
844: 
845:     .line 2006
846:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
847: 
848:     array-length v1, v0
849: 
850:     const/4 v2, 0x0
851: 
852:     :goto_0
853:     if-ge v2, v1, :cond_1
854: 
855:     aget-object v3, v0, v2
856: 
857:     .line 2007
858:     iget-boolean v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeEnabled:Z
859: 
860:     if-eqz v4, :cond_0
861: 
862:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeParameters:Landroidx/media3/exoplayer/ScrubbingModeParameters;
863: 
864:     goto :goto_1
865: 
866:     :cond_0
867:     const/4 v4, 0x0
868: 
869:     :goto_1
870:     invoke-virtual {v3, v4}, Landroidx/media3/exoplayer/RendererHolder;->setScrubbingMode(Landroidx/media3/exoplayer/ScrubbingModeParameters;)V
871: 
872:     add-int/lit8 v2, v2, 0x1
873: 
874:     goto :goto_0
875: 
876:     :cond_1
877:     return-void
878: .end method
879: 
880: .method private areAllRenderersInCorrectState(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
881:     .locals 3
882: 
883:     const/4 v0, 0x0
884: 
885:     move v1, v0
886: 
887:     .line 3755
888:     :goto_0
889:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
890: 
891:     array-length v2, v2
892: 
893:     if-ge v1, v2, :cond_1
894: 
895:     .line 3756
896:     invoke-virtual {p1, v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->isRendererInCorrectState(I)Z
897: 
898:     move-result v2
899: 
900:     if-nez v2, :cond_0
901: 
902:     return v0

... satırlar 914-947 ...
914: 
915: .method private areRenderersPrewarming()Z
916:     .locals 5
917: 
918:     .line 3886
919:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->hasSecondaryRenderers:Z
920: 
921:     const/4 v1, 0x0
922: 
923:     if-nez v0, :cond_0
924: 
925:     return v1
926: 
927:     .line 3889
928:     :cond_0
929:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
930: 
931:     array-length v2, v0
932: 
933:     move v3, v1
934: 
935:     :goto_0
936:     if-ge v3, v2, :cond_2
937: 
938:     aget-object v4, v0, v3
939: 
940:     .line 3890
941:     invoke-virtual {v4}, Landroidx/media3/exoplayer/RendererHolder;->isPrewarming()Z
942: 
943:     move-result v4
944: 
945:     if-eqz v4, :cond_1
946: 
947:     const/4 v0, 0x1

... satırlar 959-1027 ...
959: 
960: .method private attemptRendererErrorRecovery()V
961:     .locals 0
962:     .annotation system Ldalvik/annotation/Throws;
963:         value = {
964:             Landroidx/media3/exoplayer/ExoPlaybackException;
965:         }
966:     .end annotation
967: 
968:     .line 1348
969:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->reselectTracksInternalAndSeek()V
970: 
971:     return-void
972: .end method
973: 
974: .method private createMediaPeriodHolder(Landroidx/media3/exoplayer/MediaPeriodInfo;J)Landroidx/media3/exoplayer/MediaPeriodHolder;
975:     .locals 12
976: 
977:     .line 411
978:     new-instance v0, Landroidx/media3/exoplayer/MediaPeriodHolder;
979: 
980:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererCapabilities:[Landroidx/media3/exoplayer/RendererCapabilities;
981: 
982:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->trackSelector:Landroidx/media3/exoplayer/trackselection/TrackSelector;
983: 
984:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->loadControl:Landroidx/media3/exoplayer/LoadControl;
985: 
986:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;
987: 
988:     .line 415
989:     invoke-interface {v2, v3}, Landroidx/media3/exoplayer/LoadControl;->getAllocator(Landroidx/media3/exoplayer/analytics/PlayerId;)Landroidx/media3/exoplayer/upstream/Allocator;
990: 
991:     move-result-object v5
992: 
993:     iget-object v6, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
994: 
995:     iget-object v8, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->emptyTrackSelectorResult:Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
996: 
997:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->preloadConfiguration:Landroidx/media3/exoplayer/ExoPlayer$PreloadConfiguration;
998: 
999:     iget-wide v9, v2, Landroidx/media3/exoplayer/ExoPlayer$PreloadConfiguration;->targetPreloadDurationUs:J
1000: 
1001:     iget-boolean v11, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->perStreamMediaProgressionEnabled:Z
1002: 
1003:     move-object v7, p1
1004: 
1005:     move-wide v2, p2
1006: 
1007:     invoke-direct/range {v0 .. v11}, Landroidx/media3/exoplayer/MediaPeriodHolder;-><init>([Landroidx/media3/exoplayer/RendererCapabilities;JLandroidx/media3/exoplayer/trackselection/TrackSelector;Landroidx/media3/exoplayer/upstream/Allocator;Landroidx/media3/exoplayer/MediaSourceList;Landroidx/media3/exoplayer/MediaPeriodInfo;Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;JZ)V
1008: 
1009:     return-object v0
1010: .end method
1011: 
1012: .method private deliverMessage(Landroidx/media3/exoplayer/PlayerMessage;)V
1013:     .locals 4
1014:     .annotation system Ldalvik/annotation/Throws;
1015:         value = {
1016:             Landroidx/media3/exoplayer/ExoPlaybackException;
1017:         }
1018:     .end annotation
1019: 
1020:     .line 2261
1021:     invoke-virtual {p1}, Landroidx/media3/exoplayer/PlayerMessage;->isCanceled()Z
1022: 
1023:     move-result v0
1024: 
1025:     if-eqz v0, :cond_0
1026: 
1027:     return-void

... satırlar 1029-1363 ...
1029:     :cond_0
1030:     const/4 v0, 0x1
1031: 
1032:     .line 2265
1033:     :try_start_0
1034:     invoke-virtual {p1}, Landroidx/media3/exoplayer/PlayerMessage;->getTarget()Landroidx/media3/exoplayer/PlayerMessage$Target;
1035: 
1036:     move-result-object v1
1037: 
1038:     invoke-virtual {p1}, Landroidx/media3/exoplayer/PlayerMessage;->getType()I
1039: 
1040:     move-result v2
1041: 
1042:     invoke-virtual {p1}, Landroidx/media3/exoplayer/PlayerMessage;->getPayload()Ljava/lang/Object;
1043: 
1044:     move-result-object v3
1045: 
1046:     invoke-interface {v1, v2, v3}, Landroidx/media3/exoplayer/PlayerMessage$Target;->handleMessage(ILjava/lang/Object;)V
1047:     :try_end_0
1048:     .catchall {:try_start_0 .. :try_end_0} :catchall_0
1049: 
1050:     .line 2267
1051:     invoke-virtual {p1, v0}, Landroidx/media3/exoplayer/PlayerMessage;->markAsProcessed(Z)V
1052: 
1053:     return-void
1054: 
1055:     :catchall_0
1056:     move-exception v1
1057: 
1058:     invoke-virtual {p1, v0}, Landroidx/media3/exoplayer/PlayerMessage;->markAsProcessed(Z)V
1059: 
1060:     .line 2268
1061:     throw v1
1062: .end method
1063: 
1064: .method private disableAndResetPrewarmingRenderers()V
1065:     .locals 6
1066: 
1067:     .line 2373
1068:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->hasSecondaryRenderers:Z
1069: 
1070:     if-eqz v0, :cond_2
1071: 
1072:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->areRenderersPrewarming()Z
1073: 
1074:     move-result v0
1075: 
1076:     if-nez v0, :cond_0
1077: 
1078:     goto :goto_1
1079: 
1080:     .line 2376
1081:     :cond_0
1082:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
1083: 
1084:     array-length v1, v0
1085: 
1086:     const/4 v2, 0x0
1087: 
1088:     :goto_0
1089:     if-ge v2, v1, :cond_1
1090: 
1091:     aget-object v3, v0, v2
1092: 
1093:     .line 2377
1094:     invoke-virtual {v3}, Landroidx/media3/exoplayer/RendererHolder;->getEnabledRendererCount()I
1095: 
1096:     move-result v4
1097: 
1098:     .line 2378
1099:     iget-object v5, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
1100: 
1101:     invoke-virtual {v3, v5}, Landroidx/media3/exoplayer/RendererHolder;->disablePrewarming(Landroidx/media3/exoplayer/DefaultMediaClock;)V
1102: 
1103:     .line 2379
1104:     iget v5, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
1105: 
1106:     .line 2380
1107:     invoke-virtual {v3}, Landroidx/media3/exoplayer/RendererHolder;->getEnabledRendererCount()I
1108: 
1109:     move-result v3
1110: 
1111:     sub-int/2addr v4, v3
1112: 
1113:     sub-int/2addr v5, v4
1114: 
1115:     iput v5, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
1116: 
1117:     add-int/lit8 v2, v2, 0x1
1118: 
1119:     goto :goto_0
1120: 
1121:     :cond_1
1122:     const-wide v0, -0x7fffffffffffffffL    # -4.9E-324
1123: 
1124:     .line 2382
1125:     iput-wide v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->prewarmingMediaPeriodDiscontinuity:J
1126: 
1127:     :cond_2
1128:     :goto_1
1129:     return-void
1130: .end method
1131: 
1132: .method private disableRenderer(I)V
1133:     .locals 3
1134:     .annotation system Ldalvik/annotation/Throws;
1135:         value = {
1136:             Landroidx/media3/exoplayer/ExoPlaybackException;
1137:         }
1138:     .end annotation
1139: 
1140:     .line 2366
1141:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
1142: 
1143:     aget-object v0, v0, p1
1144: 
1145:     invoke-virtual {v0}, Landroidx/media3/exoplayer/RendererHolder;->getEnabledRendererCount()I
1146: 
1147:     move-result v0
1148: 
1149:     .line 2367
1150:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
1151: 
1152:     aget-object v1, v1, p1
1153: 
1154:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
1155: 
1156:     invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/RendererHolder;->disable(Landroidx/media3/exoplayer/DefaultMediaClock;)V
1157: 
1158:     const/4 v1, 0x0
1159: 
1160:     .line 2368
1161:     invoke-direct {p0, p1, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeTriggerOnRendererReadyChanged(IZ)V
1162: 
1163:     .line 2369
1164:     iget p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
1165: 
1166:     sub-int/2addr p1, v0
1167: 
1168:     iput p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
1169: 
1170:     return-void
1171: .end method
1172: 
1173: .method private disableRenderers()V
1174:     .locals 2
1175:     .annotation system Ldalvik/annotation/Throws;
1176:         value = {
1177:             Landroidx/media3/exoplayer/ExoPlaybackException;
1178:         }
1179:     .end annotation
1180: 
1181:     const/4 v0, 0x0
1182: 
1183:     .line 2359
1184:     :goto_0
1185:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
1186: 
1187:     array-length v1, v1
1188: 
1189:     if-ge v0, v1, :cond_0
1190: 
1191:     .line 2360
1192:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->disableRenderer(I)V
1193: 
1194:     add-int/lit8 v0, v0, 0x1
1195: 
1196:     goto :goto_0
1197: 
1198:     :cond_0
1199:     const-wide v0, -0x7fffffffffffffffL    # -4.9E-324
1200: 
1201:     .line 2362
1202:     iput-wide v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->prewarmingMediaPeriodDiscontinuity:J
1203: 
1204:     return-void
1205: .end method
1206: 
1207: .method private doSomeWork()V
1208:     .locals 18
1209:     .annotation system Ldalvik/annotation/Throws;
1210:         value = {
1211:             Landroidx/media3/exoplayer/ExoPlaybackException;,
1212:             Ljava/io/IOException;
1213:         }
1214:     .end annotation
1215: 
1216:     move-object/from16 v0, p0
1217: 
1218:     .line 1448
1219:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->clock:Landroidx/media3/common/util/Clock;
1220: 
1221:     invoke-interface {v1}, Landroidx/media3/common/util/Clock;->uptimeMillis()J
1222: 
1223:     move-result-wide v1
1224: 
1225:     .line 1450
1226:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
1227: 
1228:     const/4 v4, 0x2
1229: 
1230:     invoke-interface {v3, v4}, Landroidx/media3/common/util/HandlerWrapper;->removeMessages(I)V
1231: 
1232:     .line 1452
1233:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1234: 
1235:     iget v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1236: 
1237:     const/4 v5, 0x1
1238: 
1239:     if-eq v3, v5, :cond_1f
1240: 
1241:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1242: 
1243:     iget v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1244: 
1245:     const/4 v6, 0x4
1246: 
1247:     if-ne v3, v6, :cond_0
1248: 
1249:     goto/16 :goto_d
1250: 
1251:     .line 1458
1252:     :cond_0
1253:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePeriods()V
1254: 
1255:     .line 1460
1256:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
1257: 
1258:     invoke-virtual {v3}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
1259: 
1260:     move-result-object v3
1261: 
1262:     if-nez v3, :cond_1
1263: 
1264:     .line 1463
1265:     invoke-direct {v0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scheduleNextWork(J)V
1266: 
1267:     return-void
1268: 
1269:     .line 1467
1270:     :cond_1
1271:     const-string v7, "doSomeWork"
1272: 
1273:     invoke-static {v7}, Landroidx/media3/common/util/TraceUtil;->beginSection(Ljava/lang/String;)V
1274: 
1275:     .line 1469
1276:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePlaybackPositions()V
1277: 
1278:     .line 1474
1279:     iget-boolean v7, v3, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
1280: 
1281:     const/4 v8, 0x0
1282: 
1283:     if-eqz v7, :cond_9
1284: 
1285:     .line 1475
1286:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->clock:Landroidx/media3/common/util/Clock;
1287: 
1288:     invoke-interface {v7}, Landroidx/media3/common/util/Clock;->elapsedRealtime()J
1289: 
1290:     move-result-wide v9
1291: 
1292:     invoke-static {v9, v10}, Landroidx/media3/common/util/Util;->msToUs(J)J
1293: 
1294:     move-result-wide v9
1295: 
1296:     iput-wide v9, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionElapsedRealtimeUs:J
1297: 
1298:     .line 1476
1299:     iget-object v7, v3, Landroidx/media3/exoplayer/MediaPeriodHolder;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;
1300: 
1301:     iget-object v9, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1302: 
1303:     iget-wide v9, v9, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
1304: 
1305:     iget-wide v11, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->backBufferDurationUs:J
1306: 
1307:     sub-long/2addr v9, v11
1308: 
1309:     iget-boolean v11, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->retainBackBufferFromKeyframe:Z
1310: 
1311:     invoke-interface {v7, v9, v10, v11}, Landroidx/media3/exoplayer/source/MediaPeriod;->discardBuffer(JZ)V
1312: 
1313:     move v10, v5
1314: 
1315:     move v11, v10
1316: 
1317:     move v7, v8
1318: 
1319:     move v9, v7
1320: 
1321:     .line 1478
1322:     :goto_0
1323:     iget-object v12, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
1324: 
1325:     array-length v13, v12
1326: 
1327:     if-ge v7, v13, :cond_8
1328: 
1329:     .line 1479
1330:     aget-object v12, v12, v7
1331: 
1332:     .line 1480
1333:     invoke-virtual {v12}, Landroidx/media3/exoplayer/RendererHolder;->getEnabledRendererCount()I
1334: 
1335:     move-result v13
1336: 
1337:     if-nez v13, :cond_2
1338: 
1339:     .line 1481
1340:     invoke-direct {v0, v7, v8}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeTriggerOnRendererReadyChanged(IZ)V
1341: 
1342:     goto :goto_4
1343: 
1344:     .line 1484
1345:     :cond_2
1346:     iget-wide v13, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
1347: 
1348:     move/from16 v16, v9
1349: 
1350:     iget-wide v8, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionElapsedRealtimeUs:J
1351: 
1352:     invoke-virtual {v12, v13, v14, v8, v9}, Landroidx/media3/exoplayer/RendererHolder;->render(JJ)V
1353: 
1354:     if-eqz v10, :cond_3
1355: 
1356:     .line 1490
1357:     invoke-virtual {v12}, Landroidx/media3/exoplayer/RendererHolder;->isEnded()Z
1358: 
1359:     move-result v8
1360: 
1361:     if-eqz v8, :cond_3
1362: 
1363:     move v10, v5

... satırlar 1367-1405 ...
1367:     :cond_3
1368:     const/4 v10, 0x0
1369: 
1370:     .line 1491
1371:     :goto_1
1372:     iget-boolean v8, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->seekIsPendingWhileScrubbing:Z
1373: 
1374:     if-eqz v8, :cond_5
1375: 
1376:     .line 1492
1377:     invoke-virtual {v12}, Landroidx/media3/exoplayer/RendererHolder;->isRendererEnabled()Z
1378: 
1379:     move-result v8
1380: 
1381:     if-eqz v8, :cond_5
1382: 
1383:     .line 1493
1384:     invoke-virtual {v12}, Landroidx/media3/exoplayer/RendererHolder;->getTrackType()I
1385: 
1386:     move-result v8
1387: 
1388:     if-eq v8, v4, :cond_4
1389: 
1390:     .line 1494
1391:     invoke-virtual {v12}, Landroidx/media3/exoplayer/RendererHolder;->getTrackType()I
1392: 
1393:     move-result v8
1394: 
1395:     if-ne v8, v6, :cond_5
1396: 
1397:     .line 1495
1398:     :cond_4
1399:     invoke-virtual {v12}, Landroidx/media3/exoplayer/RendererHolder;->isEnded()Z
1400: 
1401:     move-result v8
1402: 
1403:     if-nez v8, :cond_5
1404: 
1405:     move v9, v5

... satırlar 1409-1425 ...
1409:     :cond_5
1410:     move/from16 v9, v16
1411: 
1412:     .line 1498
1413:     :goto_2
1414:     invoke-virtual {v12, v3}, Landroidx/media3/exoplayer/RendererHolder;->allowsPlayback(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
1415: 
1416:     move-result v8
1417: 
1418:     .line 1499
1419:     invoke-direct {v0, v7, v8}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeTriggerOnRendererReadyChanged(IZ)V
1420: 
1421:     if-eqz v11, :cond_6
1422: 
1423:     if-eqz v8, :cond_6
1424: 
1425:     move v11, v5

... satırlar 1431-1442 ...
1431: 
1432:     :goto_3
1433:     if-nez v8, :cond_7
1434: 
1435:     .line 1502
1436:     invoke-direct {v0, v7}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeThrowRendererStreamError(I)V
1437: 
1438:     :cond_7
1439:     :goto_4
1440:     add-int/lit8 v7, v7, 0x1
1441: 
1442:     const/4 v8, 0x0

... satırlar 1445-1516 ...
1445: 
1446:     :cond_8
1447:     move/from16 v16, v9
1448: 
1449:     .line 1505
1450:     iget-boolean v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->seekIsPendingWhileScrubbing:Z
1451: 
1452:     if-eqz v7, :cond_a
1453: 
1454:     if-nez v16, :cond_a
1455: 
1456:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
1457: 
1458:     const/16 v8, 0x25
1459: 
1460:     .line 1507
1461:     invoke-interface {v7, v8}, Landroidx/media3/common/util/HandlerWrapper;->hasMessages(I)Z
1462: 
1463:     move-result v7
1464: 
1465:     if-nez v7, :cond_a
1466: 
1467:     .line 1508
1468:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
1469: 
1470:     invoke-interface {v7, v8}, Landroidx/media3/common/util/HandlerWrapper;->obtainMessage(I)Landroidx/media3/common/util/HandlerWrapper$Message;
1471: 
1472:     move-result-object v7
1473: 
1474:     invoke-interface {v7}, Landroidx/media3/common/util/HandlerWrapper$Message;->sendToTarget()V
1475: 
1476:     goto :goto_5
1477: 
1478:     .line 1511
1479:     :cond_9
1480:     iget-object v7, v3, Landroidx/media3/exoplayer/MediaPeriodHolder;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;
1481: 
1482:     invoke-interface {v7}, Landroidx/media3/exoplayer/source/MediaPeriod;->maybeThrowPrepareError()V
1483: 
1484:     move v10, v5
1485: 
1486:     move v11, v10
1487: 
1488:     .line 1514
1489:     :cond_a
1490:     :goto_5
1491:     iget-object v7, v3, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
1492: 
1493:     iget-wide v7, v7, Landroidx/media3/exoplayer/MediaPeriodInfo;->durationUs:J
1494: 
1495:     const-wide v12, -0x7fffffffffffffffL    # -4.9E-324
1496: 
1497:     if-eqz v10, :cond_c
1498: 
1499:     .line 1515
1500:     iget-boolean v9, v3, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
1501: 
1502:     if-eqz v9, :cond_c
1503: 
1504:     cmp-long v9, v7, v12
1505: 
1506:     if-eqz v9, :cond_b
1507: 
1508:     iget-object v9, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1509: 
1510:     iget-wide v9, v9, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
1511: 
1512:     cmp-long v7, v7, v9
1513: 
1514:     if-gtz v7, :cond_c
1515: 
1516:     :cond_b

... satırlar 1523-1630 ...
1523: 
1524:     :goto_6
1525:     if-eqz v7, :cond_d
1526: 
1527:     .line 1520
1528:     iget-boolean v8, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingPauseAtEndOfPeriod:Z
1529: 
1530:     if-eqz v8, :cond_d
1531: 
1532:     const/4 v15, 0x0
1533: 
1534:     .line 1521
1535:     iput-boolean v15, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingPauseAtEndOfPeriod:Z
1536: 
1537:     .line 1522
1538:     iget-object v8, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1539: 
1540:     iget v8, v8, Landroidx/media3/exoplayer/PlaybackInfo;->playbackSuppressionReason:I
1541: 
1542:     const/4 v9, 0x5
1543: 
1544:     invoke-direct {v0, v15, v8, v15, v9}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setPlayWhenReadyInternal(ZIZI)V
1545: 
1546:     :cond_d
1547:     const/4 v8, 0x3
1548: 
1549:     if-eqz v7, :cond_e
1550: 
1551:     .line 1528
1552:     iget-object v7, v3, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
1553: 
1554:     iget-boolean v7, v7, Landroidx/media3/exoplayer/MediaPeriodInfo;->isFinal:Z
1555: 
1556:     if-eqz v7, :cond_e
1557: 
1558:     .line 1529
1559:     invoke-direct {v0, v6}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setState(I)V
1560: 
1561:     .line 1530
1562:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->stopRenderers()V
1563: 
1564:     goto :goto_7
1565: 
1566:     .line 1531
1567:     :cond_e
1568:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1569: 
1570:     iget v7, v7, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1571: 
1572:     if-ne v7, v4, :cond_f
1573: 
1574:     .line 1532
1575:     invoke-direct {v0, v11}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldTransitionToReadyState(Z)Z
1576: 
1577:     move-result v7
1578: 
1579:     if-eqz v7, :cond_f
1580: 
1581:     .line 1533
1582:     invoke-direct {v0, v8}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setState(I)V
1583: 
1584:     const/4 v7, 0x0
1585: 
1586:     .line 1534
1587:     iput-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingRecoverableRendererError:Landroidx/media3/exoplayer/ExoPlaybackException;
1588: 
1589:     .line 1535
1590:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldPlayWhenReady()Z
1591: 
1592:     move-result v7
1593: 
1594:     if-eqz v7, :cond_13
1595: 
1596:     const/4 v15, 0x0
1597: 
1598:     .line 1536
1599:     invoke-direct {v0, v15, v15}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateRebufferingState(ZZ)V
1600: 
1601:     .line 1538
1602:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
1603: 
1604:     invoke-virtual {v7}, Landroidx/media3/exoplayer/DefaultMediaClock;->start()V
1605: 
1606:     .line 1539
1607:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->startRenderers()V
1608: 
1609:     goto :goto_7
1610: 
1611:     .line 1541
1612:     :cond_f
1613:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1614: 
1615:     iget v7, v7, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1616: 
1617:     if-ne v7, v8, :cond_13
1618: 
1619:     iget v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
1620: 
1621:     if-nez v7, :cond_10
1622: 
1623:     .line 1542
1624:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isTimelineReady()Z
1625: 
1626:     move-result v7
1627: 
1628:     if-eqz v7, :cond_11
1629: 
1630:     goto :goto_7

... satırlar 1632-1772 ...
1632:     :cond_10
1633:     if-nez v11, :cond_13
1634: 
1635:     .line 1544
1636:     :cond_11
1637:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldPlayWhenReady()Z
1638: 
1639:     move-result v7
1640: 
1641:     const/4 v15, 0x0
1642: 
1643:     .line 1543
1644:     invoke-direct {v0, v7, v15}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateRebufferingState(ZZ)V
1645: 
1646:     .line 1545
1647:     invoke-direct {v0, v4}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setState(I)V
1648: 
1649:     .line 1546
1650:     iget-boolean v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isRebuffering:Z
1651: 
1652:     if-eqz v7, :cond_12
1653: 
1654:     .line 1547
1655:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->notifyTrackSelectionRebuffer()V
1656: 
1657:     .line 1548
1658:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->livePlaybackSpeedControl:Landroidx/media3/exoplayer/LivePlaybackSpeedControl;
1659: 
1660:     invoke-interface {v7}, Landroidx/media3/exoplayer/LivePlaybackSpeedControl;->notifyRebuffer()V
1661: 
1662:     .line 1550
1663:     :cond_12
1664:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->stopRenderers()V
1665: 
1666:     .line 1554
1667:     :cond_13
1668:     :goto_7
1669:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1670: 
1671:     iget v7, v7, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1672: 
1673:     if-ne v7, v4, :cond_18
1674: 
1675:     const/4 v7, 0x0
1676: 
1677:     .line 1555
1678:     :goto_8
1679:     iget-object v9, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
1680: 
1681:     array-length v10, v9
1682: 
1683:     if-ge v7, v10, :cond_15
1684: 
1685:     .line 1556
1686:     aget-object v9, v9, v7
1687: 
1688:     invoke-virtual {v9, v3}, Landroidx/media3/exoplayer/RendererHolder;->isReadingFromPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
1689: 
1690:     move-result v9
1691: 
1692:     if-eqz v9, :cond_14
1693: 
1694:     .line 1557
1695:     invoke-direct {v0, v7}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeThrowRendererStreamError(I)V
1696: 
1697:     :cond_14
1698:     add-int/lit8 v7, v7, 0x1
1699: 
1700:     goto :goto_8
1701: 
1702:     .line 1560
1703:     :cond_15
1704:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1705: 
1706:     iget-boolean v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->isLoading:Z
1707: 
1708:     if-nez v3, :cond_18
1709: 
1710:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1711: 
1712:     iget-wide v9, v3, Landroidx/media3/exoplayer/PlaybackInfo;->totalBufferedDurationUs:J
1713: 
1714:     const-wide/32 v16, 0x7a120
1715: 
1716:     cmp-long v3, v9, v16
1717: 
1718:     if-gez v3, :cond_18
1719: 
1720:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
1721: 
1722:     .line 1562
1723:     invoke-virtual {v3}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getLoadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
1724: 
1725:     move-result-object v3
1726: 
1727:     invoke-direct {v0, v3}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isLoadingPossible(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
1728: 
1729:     move-result v3
1730: 
1731:     if-eqz v3, :cond_18
1732: 
1733:     .line 1563
1734:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldPlayWhenReady()Z
1735: 
1736:     move-result v3
1737: 
1738:     if-eqz v3, :cond_18
1739: 
1740:     .line 1576
1741:     iget-wide v9, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackMaybeBecameStuckAtMs:J
1742: 
1743:     cmp-long v3, v9, v12
1744: 
1745:     if-nez v3, :cond_16
1746: 
1747:     .line 1577
1748:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->clock:Landroidx/media3/common/util/Clock;
1749: 
1750:     invoke-interface {v3}, Landroidx/media3/common/util/Clock;->elapsedRealtime()J
1751: 
1752:     move-result-wide v9
1753: 
1754:     iput-wide v9, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackMaybeBecameStuckAtMs:J
1755: 
1756:     goto :goto_9
1757: 
1758:     .line 1578
1759:     :cond_16
1760:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->clock:Landroidx/media3/common/util/Clock;
1761: 
1762:     invoke-interface {v3}, Landroidx/media3/common/util/Clock;->elapsedRealtime()J
1763: 
1764:     move-result-wide v9
1765: 
1766:     iget-wide v11, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackMaybeBecameStuckAtMs:J
1767: 
1768:     sub-long/2addr v9, v11
1769: 
1770:     const-wide/16 v11, 0xfa0
1771: 
1772:     cmp-long v3, v9, v11

... satırlar 1775-1810 ...
1775: 
1776:     goto :goto_9
1777: 
1778:     .line 1579
1779:     :cond_17
1780:     new-instance v1, Landroidx/media3/common/util/StuckPlayerException;
1781: 
1782:     const/16 v2, 0xfa0
1783: 
1784:     const/4 v15, 0x0
1785: 
1786:     invoke-direct {v1, v15, v2}, Landroidx/media3/common/util/StuckPlayerException;-><init>(II)V
1787: 
1788:     throw v1
1789: 
1790:     .line 1575
1791:     :cond_18
1792:     iput-wide v12, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackMaybeBecameStuckAtMs:J
1793: 
1794:     .line 1583
1795:     :goto_9
1796:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldPlayWhenReady()Z
1797: 
1798:     move-result v3
1799: 
1800:     if-eqz v3, :cond_19
1801: 
1802:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1803: 
1804:     iget v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1805: 
1806:     if-ne v3, v8, :cond_19
1807: 
1808:     move v3, v5
1809: 
1810:     goto :goto_a

... satırlar 1812-1827 ...
1812:     :cond_19
1813:     const/4 v3, 0x0
1814: 
1815:     .line 1584
1816:     :goto_a
1817:     iget-boolean v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->offloadSchedulingEnabled:Z
1818: 
1819:     if-eqz v7, :cond_1a
1820: 
1821:     iget-boolean v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->requestForRendererSleep:Z
1822: 
1823:     if-eqz v7, :cond_1a
1824: 
1825:     if-eqz v3, :cond_1a
1826: 
1827:     goto :goto_b

... satırlar 1829-1936 ...
1829:     :cond_1a
1830:     const/4 v5, 0x0
1831: 
1832:     .line 1585
1833:     :goto_b
1834:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1835: 
1836:     iget-boolean v7, v7, Landroidx/media3/exoplayer/PlaybackInfo;->sleepingForOffload:Z
1837: 
1838:     if-eq v7, v5, :cond_1b
1839: 
1840:     .line 1586
1841:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1842: 
1843:     invoke-virtual {v7, v5}, Landroidx/media3/exoplayer/PlaybackInfo;->copyWithSleepingForOffload(Z)Landroidx/media3/exoplayer/PlaybackInfo;
1844: 
1845:     move-result-object v7
1846: 
1847:     iput-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1848: 
1849:     :cond_1b
1850:     const/4 v15, 0x0
1851: 
1852:     .line 1588
1853:     iput-boolean v15, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->requestForRendererSleep:Z
1854: 
1855:     if-nez v5, :cond_1e
1856: 
1857:     .line 1590
1858:     iget-object v5, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1859: 
1860:     iget v5, v5, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1861: 
1862:     if-ne v5, v6, :cond_1c
1863: 
1864:     goto :goto_c
1865: 
1866:     :cond_1c
1867:     if-nez v3, :cond_1d
1868: 
1869:     .line 1592
1870:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1871: 
1872:     iget v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1873: 
1874:     if-eq v3, v4, :cond_1d
1875: 
1876:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1877: 
1878:     iget v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1879: 
1880:     if-ne v3, v8, :cond_1e
1881: 
1882:     iget v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
1883: 
1884:     if-eqz v3, :cond_1e
1885: 
1886:     .line 1596
1887:     :cond_1d
1888:     invoke-direct {v0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scheduleNextWork(J)V
1889: 
1890:     .line 1599
1891:     :cond_1e
1892:     :goto_c
1893:     invoke-static {}, Landroidx/media3/common/util/TraceUtil;->endSection()V
1894: 
1895:     :cond_1f
1896:     :goto_d
1897:     return-void
1898: .end method
1899: 
1900: .method private enableRenderer(Landroidx/media3/exoplayer/MediaPeriodHolder;IZJ)V
1901:     .locals 18
1902:     .annotation system Ldalvik/annotation/Throws;
1903:         value = {
1904:             Landroidx/media3/exoplayer/ExoPlaybackException;
1905:         }
1906:     .end annotation
1907: 
1908:     move-object/from16 v0, p0
1909: 
1910:     move-object/from16 v1, p1
1911: 
1912:     .line 3692
1913:     iget-object v2, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
1914: 
1915:     aget-object v3, v2, p2
1916: 
1917:     .line 3693
1918:     invoke-virtual {v3}, Landroidx/media3/exoplayer/RendererHolder;->isRendererEnabled()Z
1919: 
1920:     move-result v2
1921: 
1922:     if-eqz v2, :cond_0
1923: 
1924:     goto/16 :goto_3
1925: 
1926:     .line 3696
1927:     :cond_0
1928:     iget-object v2, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
1929: 
1930:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
1931: 
1932:     move-result-object v2
1933: 
1934:     const/4 v4, 0x0
1935: 
1936:     const/4 v5, 0x1

... satırlar 1944-1978 ...
1944:     :cond_1
1945:     move v10, v4
1946: 
1947:     .line 3697
1948:     :goto_0
1949:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
1950: 
1951:     move-result-object v2
1952: 
1953:     .line 3698
1954:     iget-object v6, v2, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->rendererConfigurations:[Landroidx/media3/exoplayer/RendererConfiguration;
1955: 
1956:     aget-object v6, v6, p2
1957: 
1958:     .line 3700
1959:     iget-object v2, v2, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
1960: 
1961:     aget-object v2, v2, p2
1962: 
1963:     .line 3702
1964:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldPlayWhenReady()Z
1965: 
1966:     move-result v7
1967: 
1968:     if-eqz v7, :cond_2
1969: 
1970:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
1971: 
1972:     iget v7, v7, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
1973: 
1974:     const/4 v8, 0x3
1975: 
1976:     if-ne v7, v8, :cond_2
1977: 
1978:     move/from16 v17, v5

... satırlar 1994-2027 ...
1994:     :cond_3
1995:     move v9, v4
1996: 
1997:     .line 3707
1998:     :goto_2
1999:     iget v4, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
2000: 
2001:     add-int/2addr v4, v5
2002: 
2003:     iput v4, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
2004: 
2005:     .line 3708
2006:     iget-object v4, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->sampleStreams:[Landroidx/media3/exoplayer/source/SampleStream;
2007: 
2008:     aget-object v4, v4, p2
2009: 
2010:     iget-wide v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
2011: 
2012:     .line 3716
2013:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getRendererOffset()J
2014: 
2015:     move-result-wide v13
2016: 
2017:     iget-object v5, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
2018: 
2019:     iget-object v15, v5, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
2020: 
2021:     iget-object v5, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
2022: 
2023:     move-object v11, v6
2024: 
2025:     move-object v6, v4
2026: 
2027:     move-object v4, v11

... satırlar 2031-2189 ...
2031:     move-object/from16 v16, v5
2032: 
2033:     move-object v5, v2
2034: 
2035:     .line 3708
2036:     invoke-virtual/range {v3 .. v16}, Landroidx/media3/exoplayer/RendererHolder;->enable(Landroidx/media3/exoplayer/RendererConfiguration;Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;Landroidx/media3/exoplayer/source/SampleStream;JZZJJLandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;Landroidx/media3/exoplayer/DefaultMediaClock;)V
2037: 
2038:     .line 3719
2039:     new-instance v2, Landroidx/media3/exoplayer/ExoPlayerImplInternal$1;
2040: 
2041:     invoke-direct {v2, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$1;-><init>(Landroidx/media3/exoplayer/ExoPlayerImplInternal;)V
2042: 
2043:     const/16 v4, 0xb
2044: 
2045:     invoke-virtual {v3, v4, v2, v1}, Landroidx/media3/exoplayer/RendererHolder;->handleMessage(ILjava/lang/Object;Landroidx/media3/exoplayer/MediaPeriodHolder;)V
2046: 
2047:     if-eqz v17, :cond_4
2048: 
2049:     if-eqz v10, :cond_4
2050: 
2051:     .line 3737
2052:     invoke-virtual {v3}, Landroidx/media3/exoplayer/RendererHolder;->start()V
2053: 
2054:     :cond_4
2055:     :goto_3
2056:     return-void
2057: .end method
2058: 
2059: .method private enableRenderers()V
2060:     .locals 3
2061:     .annotation system Ldalvik/annotation/Throws;
2062:         value = {
2063:             Landroidx/media3/exoplayer/ExoPlaybackException;
2064:         }
2065:     .end annotation
2066: 
2067:     .line 3656
2068:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isReadingAhead()Z
2069: 
2070:     move-result v0
2071: 
2072:     xor-int/lit8 v0, v0, 0x1
2073: 
2074:     invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V
2075: 
2076:     .line 3657
2077:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
2078: 
2079:     array-length v0, v0
2080: 
2081:     new-array v0, v0, [Z
2082: 
2083:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
2084: 
2085:     .line 3659
2086:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
2087: 
2088:     move-result-object v1
2089: 
2090:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
2091: 
2092:     move-result-wide v1
2093: 
2094:     .line 3657
2095:     invoke-direct {p0, v0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enableRenderers([ZJ)V
2096: 
2097:     return-void
2098: .end method
2099: 
2100: .method private enableRenderers([ZJ)V
2101:     .locals 7
2102:     .annotation system Ldalvik/annotation/Throws;
2103:         value = {
2104:             Landroidx/media3/exoplayer/ExoPlaybackException;
2105:         }
2106:     .end annotation
2107: 
2108:     .line 3664
2109:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isReadingAhead()Z
2110: 
2111:     move-result v0
2112: 
2113:     xor-int/lit8 v0, v0, 0x1
2114: 
2115:     invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V
2116: 
2117:     .line 3665
2118:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
2119: 
2120:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
2121: 
2122:     move-result-object v2
2123: 
2124:     .line 3666
2125:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
2126: 
2127:     move-result-object v0
2128: 
2129:     const/4 v1, 0x0
2130: 
2131:     move v3, v1
2132: 
2133:     .line 3669
2134:     :goto_0
2135:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
2136: 
2137:     array-length v4, v4
2138: 
2139:     if-ge v3, v4, :cond_1
2140: 
2141:     .line 3670
2142:     invoke-virtual {v0, v3}, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z
2143: 
2144:     move-result v4
2145: 
2146:     if-nez v4, :cond_0
2147: 
2148:     .line 3671
2149:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
2150: 
2151:     aget-object v4, v4, v3
2152: 
2153:     invoke-virtual {v4}, Landroidx/media3/exoplayer/RendererHolder;->reset()V
2154: 
2155:     :cond_0
2156:     add-int/lit8 v3, v3, 0x1
2157: 
2158:     goto :goto_0
2159: 
2160:     :cond_1
2161:     move v3, v1
2162: 
2163:     .line 3674
2164:     :goto_1
2165:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
2166: 
2167:     array-length v1, v1
2168: 
2169:     if-ge v3, v1, :cond_3
2170: 
2171:     .line 3675
2172:     invoke-virtual {v0, v3}, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z
2173: 
2174:     move-result v1
2175: 
2176:     if-eqz v1, :cond_2
2177: 
2178:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
2179: 
2180:     aget-object v1, v1, v3
2181: 
2182:     .line 3676
2183:     invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/RendererHolder;->isReadingFromPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
2184: 
2185:     move-result v1
2186: 
2187:     if-nez v1, :cond_2
2188: 
2189:     .line 3677

... satırlar 2191-2202 ...
2191: 
2192:     move-object v1, p0
2193: 
2194:     move-wide v5, p2
2195: 
2196:     invoke-direct/range {v1 .. v6}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enableRenderer(Landroidx/media3/exoplayer/MediaPeriodHolder;IZJ)V
2197: 
2198:     goto :goto_2
2199: 
2200:     :cond_2
2201:     move-wide v5, p2
2202: 

... satırlar 2209-2228 ...
2209: 
2210:     :cond_3
2211:     return-void
2212: .end method
2213: 
2214: .method private extractMetadataFromTrackSelectionArray([Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;)Lcom/google/common/collect/ImmutableList;
2215:     .locals 7
2216:     .annotation system Ldalvik/annotation/Signature;
2217:         value = {
2218:             "([",
2219:             "Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;",
2220:             ")",
2221:             "Lcom/google/common/collect/ImmutableList<",
2222:             "Landroidx/media3/common/Metadata;",
2223:             ">;"
2224:         }
2225:     .end annotation
2226: 
2227:     .line 3639
2228:     new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

... satırlar 2244-2277 ...
2244:     aget-object v5, p1, v3
2245: 
2246:     if-eqz v5, :cond_1
2247: 
2248:     .line 3643
2249:     invoke-interface {v5, v2}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getFormat(I)Landroidx/media3/common/Format;
2250: 
2251:     move-result-object v5
2252: 
2253:     .line 3644
2254:     iget-object v6, v5, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;
2255: 
2256:     if-nez v6, :cond_0
2257: 
2258:     .line 3645
2259:     new-instance v5, Landroidx/media3/common/Metadata;
2260: 
2261:     new-array v6, v2, [Landroidx/media3/common/Metadata$Entry;
2262: 
2263:     invoke-direct {v5, v6}, Landroidx/media3/common/Metadata;-><init>([Landroidx/media3/common/Metadata$Entry;)V
2264: 
2265:     invoke-virtual {v0, v5}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;
2266: 
2267:     goto :goto_1
2268: 
2269:     .line 3647
2270:     :cond_0
2271:     iget-object v4, v5, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;
2272: 
2273:     invoke-virtual {v0, v4}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;
2274: 
2275:     const/4 v4, 0x1
2276: 
2277:     :cond_1

... satırlar 2300-2358 ...
2300: 
2301: .method private getCurrentLiveOffsetUs()J
2302:     .locals 4
2303: 
2304:     .line 1613
2305:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2306: 
2307:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
2308: 
2309:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2310: 
2311:     iget-object v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
2312: 
2313:     iget-object v1, v1, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
2314: 
2315:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2316: 
2317:     iget-wide v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
2318: 
2319:     invoke-direct {p0, v0, v1, v2, v3}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getLiveOffsetUs(Landroidx/media3/common/Timeline;Ljava/lang/Object;J)J
2320: 
2321:     move-result-wide v0
2322: 
2323:     return-wide v0
2324: .end method
2325: 
2326: .method private getDurationToMediaPeriodUs(Landroidx/media3/exoplayer/MediaPeriodHolder;)J
2327:     .locals 4
2328: 
2329:     .line 3802
2330:     iget-boolean v0, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
2331: 
2332:     invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkState(Z)V
2333: 
2334:     .line 3804
2335:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
2336: 
2337:     move-result-wide v0
2338: 
2339:     iget-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
2340: 
2341:     sub-long/2addr v0, v2
2342: 
2343:     long-to-float p1, v0
2344: 
2345:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
2346: 
2347:     .line 3805
2348:     invoke-virtual {v0}, Landroidx/media3/exoplayer/DefaultMediaClock;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;
2349: 
2350:     move-result-object v0
2351: 
2352:     iget v0, v0, Landroidx/media3/common/PlaybackParameters;->speed:F
2353: 
2354:     div-float/2addr p1, v0
2355: 
2356:     float-to-long v0, p1
2357: 
2358:     return-wide v0

... satırlar 2360-2411 ...
2360: 
2361: .method private getDynamicSchedulingWakeUpIntervalMs()J
2362:     .locals 10
2363: 
2364:     .line 1648
2365:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2366: 
2367:     iget v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
2368: 
2369:     const/4 v1, 0x3
2370: 
2371:     if-ne v0, v1, :cond_0
2372: 
2373:     const-wide/16 v0, 0x3e8
2374: 
2375:     goto :goto_0
2376: 
2377:     .line 1650
2378:     :cond_0
2379:     sget-wide v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->BUFFERING_MAXIMUM_INTERVAL_MS:J
2380: 
2381:     .line 1651
2382:     :goto_0
2383:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
2384: 
2385:     array-length v3, v2
2386: 
2387:     const/4 v4, 0x0
2388: 
2389:     :goto_1
2390:     if-ge v4, v3, :cond_1
2391: 
2392:     aget-object v5, v2, v4
2393: 
2394:     .line 1652
2395:     iget-wide v6, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
2396: 
2397:     iget-wide v8, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionElapsedRealtimeUs:J
2398: 
2399:     .line 1656
2400:     invoke-virtual {v5, v6, v7, v8, v9}, Landroidx/media3/exoplayer/RendererHolder;->getMinDurationToProgressUs(JJ)J
2401: 
2402:     move-result-wide v5
2403: 
2404:     .line 1655
2405:     invoke-static {v5, v6}, Landroidx/media3/common/util/Util;->usToMs(J)J
2406: 
2407:     move-result-wide v5
2408: 
2409:     .line 1653
2410:     invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->min(JJ)J
2411: 

... satırlar 2415-2449 ...
2415: 
2416:     goto :goto_1
2417: 
2418:     .line 1660
2419:     :cond_1
2420:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2421: 
2422:     invoke-virtual {v2}, Landroidx/media3/exoplayer/PlaybackInfo;->isPlaying()Z
2423: 
2424:     move-result v2
2425: 
2426:     if-eqz v2, :cond_3
2427: 
2428:     .line 1662
2429:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
2430: 
2431:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
2432: 
2433:     move-result-object v2
2434: 
2435:     if-eqz v2, :cond_2
2436: 
2437:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
2438: 
2439:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
2440: 
2441:     move-result-object v2
2442: 
2443:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
2444: 
2445:     move-result-object v2
2446: 
2447:     goto :goto_2
2448: 
2449:     :cond_2

... satırlar 2451-2570 ...
2451: 
2452:     :goto_2
2453:     if-eqz v2, :cond_3
2454: 
2455:     .line 1663
2456:     iget-wide v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
2457: 
2458:     long-to-float v3, v3
2459: 
2460:     .line 1665
2461:     invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->msToUs(J)J
2462: 
2463:     move-result-wide v4
2464: 
2465:     long-to-float v4, v4
2466: 
2467:     iget-object v5, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2468: 
2469:     iget-object v5, v5, Landroidx/media3/exoplayer/PlaybackInfo;->playbackParameters:Landroidx/media3/common/PlaybackParameters;
2470: 
2471:     iget v5, v5, Landroidx/media3/common/PlaybackParameters;->speed:F
2472: 
2473:     mul-float/2addr v4, v5
2474: 
2475:     add-float/2addr v3, v4
2476: 
2477:     .line 1666
2478:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
2479: 
2480:     move-result-wide v4
2481: 
2482:     long-to-float v2, v4
2483: 
2484:     cmpl-float v2, v3, v2
2485: 
2486:     if-ltz v2, :cond_3
2487: 
2488:     .line 1667
2489:     sget-wide v2, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->BUFFERING_MAXIMUM_INTERVAL_MS:J
2490: 
2491:     invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J
2492: 
2493:     move-result-wide v0
2494: 
2495:     :cond_3
2496:     return-wide v0
2497: .end method
2498: 
2499: .method private getLiveOffsetUs(Landroidx/media3/common/Timeline;Ljava/lang/Object;J)J
2500:     .locals 2
2501: 
2502:     .line 1618
2503:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
2504: 
2505:     invoke-virtual {p1, p2, v0}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
2506: 
2507:     move-result-object p2
2508: 
2509:     iget p2, p2, Landroidx/media3/common/Timeline$Period;->windowIndex:I
2510: 
2511:     .line 1619
2512:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
2513: 
2514:     invoke-virtual {p1, p2, v0}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;
2515: 
2516:     .line 1620
2517:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
2518: 
2519:     iget-wide p1, p1, Landroidx/media3/common/Timeline$Window;->windowStartTimeMs:J
2520: 
2521:     const-wide v0, -0x7fffffffffffffffL    # -4.9E-324
2522: 
2523:     cmp-long p1, p1, v0
2524: 
2525:     if-eqz p1, :cond_1
2526: 
2527:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
2528: 
2529:     invoke-virtual {p1}, Landroidx/media3/common/Timeline$Window;->isLive()Z
2530: 
2531:     move-result p1
2532: 
2533:     if-eqz p1, :cond_1
2534: 
2535:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
2536: 
2537:     iget-boolean p1, p1, Landroidx/media3/common/Timeline$Window;->isDynamic:Z
2538: 
2539:     if-nez p1, :cond_0
2540: 
2541:     goto :goto_0
2542: 
2543:     .line 1623
2544:     :cond_0
2545:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
2546: 
2547:     invoke-virtual {p1}, Landroidx/media3/common/Timeline$Window;->getCurrentUnixTimeMs()J
2548: 
2549:     move-result-wide p1
2550: 
2551:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
2552: 
2553:     iget-wide v0, v0, Landroidx/media3/common/Timeline$Window;->windowStartTimeMs:J
2554: 
2555:     sub-long/2addr p1, v0
2556: 
2557:     invoke-static {p1, p2}, Landroidx/media3/common/util/Util;->msToUs(J)J
2558: 
2559:     move-result-wide p1
2560: 
2561:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
2562: 
2563:     .line 1624
2564:     invoke-virtual {v0}, Landroidx/media3/common/Timeline$Period;->getPositionInWindowUs()J
2565: 
2566:     move-result-wide v0
2567: 
2568:     add-long/2addr p3, v0
2569: 
2570:     sub-long/2addr p1, p3

... satırlar 2574-2609 ...
2574:     :cond_1
2575:     :goto_0
2576:     return-wide v0
2577: .end method
2578: 
2579: .method private getPlaceholderFirstMediaPeriodPositionUs(Landroidx/media3/common/Timeline;)Landroid/util/Pair;
2580:     .locals 11
2581:     .annotation system Ldalvik/annotation/Signature;
2582:         value = {
2583:             "(",
2584:             "Landroidx/media3/common/Timeline;",
2585:             ")",
2586:             "Landroid/util/Pair<",
2587:             "Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;",
2588:             "Ljava/lang/Long;",
2589:             ">;"
2590:         }
2591:     .end annotation
2592: 
2593:     .line 2174
2594:     invoke-virtual {p1}, Landroidx/media3/common/Timeline;->isEmpty()Z
2595: 
2596:     move-result v0
2597: 
2598:     const-wide/16 v1, 0x0
2599: 
2600:     if-eqz v0, :cond_0
2601: 
2602:     .line 2175
2603:     invoke-static {}, Landroidx/media3/exoplayer/PlaybackInfo;->getDummyPeriodForEmptyTimeline()Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
2604: 
2605:     move-result-object p1
2606: 
2607:     invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
2608: 
2609:     move-result-object v0

... satırlar 2614-2648 ...
2614: 
2615:     return-object p1
2616: 
2617:     .line 2177
2618:     :cond_0
2619:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shuffleModeEnabled:Z
2620: 
2621:     invoke-virtual {p1, v0}, Landroidx/media3/common/Timeline;->getFirstWindowIndex(Z)I
2622: 
2623:     move-result v6
2624: 
2625:     .line 2178
2626:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
2627: 
2628:     iget-object v5, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
2629: 
2630:     const-wide v7, -0x7fffffffffffffffL    # -4.9E-324
2631: 
2632:     move-object v3, p1
2633: 
2634:     .line 2179
2635:     invoke-virtual/range {v3 .. v8}, Landroidx/media3/common/Timeline;->getPeriodPositionUs(Landroidx/media3/common/Timeline$Window;Landroidx/media3/common/Timeline$Period;IJ)Landroid/util/Pair;
2636: 
2637:     move-result-object p1
2638: 
2639:     .line 2182
2640:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
2641: 
2642:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2643: 
2644:     iget-object v6, p1, Landroid/util/Pair;->first:Ljava/lang/Object;
2645: 
2646:     const/4 v9, 0x1
2647: 
2648:     const/4 v10, 0x0

... satırlar 2652-2663 ...
2652:     move-object v5, v3
2653: 
2654:     move-object v3, v0
2655: 
2656:     .line 2183
2657:     invoke-virtual/range {v3 .. v10}, Landroidx/media3/exoplayer/MediaPeriodQueue;->resolveMediaPeriodIdForAdsAfterPeriodPositionChange(Landroidx/media3/exoplayer/PlaybackInfo;Landroidx/media3/common/Timeline;Ljava/lang/Object;JZZ)Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
2658: 
2659:     move-result-object v0
2660: 
2661:     move-object v3, v5
2662: 
2663:     .line 2190

... satırlar 2668-2708 ...
2668:     invoke-virtual {p1}, Ljava/lang/Long;->longValue()J
2669: 
2670:     move-result-wide v4
2671: 
2672:     .line 2191
2673:     invoke-virtual {v0}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->isAd()Z
2674: 
2675:     move-result p1
2676: 
2677:     if-eqz p1, :cond_2
2678: 
2679:     .line 2192
2680:     iget-object p1, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
2681: 
2682:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
2683: 
2684:     invoke-virtual {v3, p1, v4}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
2685: 
2686:     .line 2194
2687:     iget p1, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I
2688: 
2689:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
2690: 
2691:     iget v4, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adGroupIndex:I
2692: 
2693:     invoke-virtual {v3, v4}, Landroidx/media3/common/Timeline$Period;->getFirstAdIndexToPlay(I)I
2694: 
2695:     move-result v3
2696: 
2697:     if-ne p1, v3, :cond_1
2698: 
2699:     .line 2195
2700:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
2701: 
2702:     invoke-virtual {p1}, Landroidx/media3/common/Timeline$Period;->getAdResumePositionUs()J
2703: 
2704:     move-result-wide v1
2705: 
2706:     :cond_1
2707:     move-wide v4, v1
2708: 

... satırlar 2717-2809 ...
2717:     move-result-object p1
2718: 
2719:     return-object p1
2720: .end method
2721: 
2722: .method private getRendererReadingPositionUs(Landroidx/media3/exoplayer/MediaPeriodHolder;I)J
2723:     .locals 1
2724: 
2725:     if-nez p1, :cond_0
2726: 
2727:     const-wide/16 p1, 0x0
2728: 
2729:     return-wide p1
2730: 
2731:     .line 2742
2732:     :cond_0
2733:     iget-boolean v0, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
2734: 
2735:     if-eqz v0, :cond_2
2736: 
2737:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
2738: 
2739:     aget-object v0, v0, p2
2740: 
2741:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/RendererHolder;->isReadingFromPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
2742: 
2743:     move-result v0
2744: 
2745:     if-nez v0, :cond_1
2746: 
2747:     goto :goto_0
2748: 
2749:     .line 2745
2750:     :cond_1
2751:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
2752: 
2753:     aget-object p2, v0, p2
2754: 
2755:     invoke-virtual {p2, p1}, Landroidx/media3/exoplayer/RendererHolder;->getReadingPositionUs(Landroidx/media3/exoplayer/MediaPeriodHolder;)J
2756: 
2757:     move-result-wide p1
2758: 
2759:     return-wide p1
2760: 
2761:     .line 2743
2762:     :cond_2
2763:     :goto_0
2764:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getRendererOffset()J
2765: 
2766:     move-result-wide p1
2767: 
2768:     return-wide p1
2769: .end method
2770: 
2771: .method private getSeekParameters(J)Landroidx/media3/exoplayer/SeekParameters;
2772:     .locals 4
2773: 
2774:     .line 1805
2775:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeEnabled:Z
2776: 
2777:     if-eqz v0, :cond_3
2778: 
2779:     const-wide v0, -0x7fffffffffffffffL    # -4.9E-324
2780: 
2781:     cmp-long v0, p1, v0
2782: 
2783:     if-eqz v0, :cond_3
2784: 
2785:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeParameters:Landroidx/media3/exoplayer/ScrubbingModeParameters;
2786: 
2787:     iget-object v0, v0, Landroidx/media3/exoplayer/ScrubbingModeParameters;->fractionalSeekToleranceBefore:Ljava/lang/Double;
2788: 
2789:     if-eqz v0, :cond_3
2790: 
2791:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeParameters:Landroidx/media3/exoplayer/ScrubbingModeParameters;
2792: 
2793:     iget-object v0, v0, Landroidx/media3/exoplayer/ScrubbingModeParameters;->fractionalSeekToleranceAfter:Ljava/lang/Double;
2794: 
2795:     if-nez v0, :cond_0
2796: 
2797:     goto :goto_0
2798: 
2799:     .line 1811
2800:     :cond_0
2801:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeParameters:Landroidx/media3/exoplayer/ScrubbingModeParameters;
2802: 
2803:     iget-object v0, v0, Landroidx/media3/exoplayer/ScrubbingModeParameters;->fractionalSeekToleranceBefore:Ljava/lang/Double;
2804: 
2805:     .line 1813
2806:     invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D
2807: 
2808:     move-result-wide v0
2809: 

... satırlar 2817-2830 ...
2817:     invoke-static {v0, v1, v2}, Lcom/google/common/math/DoubleMath;->roundToLong(DLjava/math/RoundingMode;)J
2818: 
2819:     move-result-wide v0
2820: 
2821:     .line 1814
2822:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeParameters:Landroidx/media3/exoplayer/ScrubbingModeParameters;
2823: 
2824:     iget-object v2, v2, Landroidx/media3/exoplayer/ScrubbingModeParameters;->fractionalSeekToleranceAfter:Ljava/lang/Double;
2825: 
2826:     .line 1816
2827:     invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D
2828: 
2829:     move-result-wide v2
2830: 

... satırlar 2836-2952 ...
2836:     invoke-static {v2, v3, p1}, Lcom/google/common/math/DoubleMath;->roundToLong(DLjava/math/RoundingMode;)J
2837: 
2838:     move-result-wide p1
2839: 
2840:     .line 1817
2841:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeSeekParameters:Landroidx/media3/exoplayer/SeekParameters;
2842: 
2843:     if-eqz v2, :cond_1
2844: 
2845:     iget-wide v2, v2, Landroidx/media3/exoplayer/SeekParameters;->toleranceBeforeUs:J
2846: 
2847:     cmp-long v2, v2, v0
2848: 
2849:     if-nez v2, :cond_1
2850: 
2851:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeSeekParameters:Landroidx/media3/exoplayer/SeekParameters;
2852: 
2853:     iget-wide v2, v2, Landroidx/media3/exoplayer/SeekParameters;->toleranceAfterUs:J
2854: 
2855:     cmp-long v2, v2, p1
2856: 
2857:     if-eqz v2, :cond_2
2858: 
2859:     .line 1820
2860:     :cond_1
2861:     new-instance v2, Landroidx/media3/exoplayer/SeekParameters;
2862: 
2863:     invoke-direct {v2, v0, v1, p1, p2}, Landroidx/media3/exoplayer/SeekParameters;-><init>(JJ)V
2864: 
2865:     iput-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeSeekParameters:Landroidx/media3/exoplayer/SeekParameters;
2866: 
2867:     .line 1822
2868:     :cond_2
2869:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeSeekParameters:Landroidx/media3/exoplayer/SeekParameters;
2870: 
2871:     return-object p1
2872: 
2873:     .line 1809
2874:     :cond_3
2875:     :goto_0
2876:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->seekParameters:Landroidx/media3/exoplayer/SeekParameters;
2877: 
2878:     return-object p1
2879: .end method
2880: 
2881: .method private getStaticSchedulingWakeUpIntervalMs()J
2882:     .locals 2
2883: 
2884:     .line 1674
2885:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2886: 
2887:     iget v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
2888: 
2889:     const/4 v1, 0x3
2890: 
2891:     if-ne v0, v1, :cond_0
2892: 
2893:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldPlayWhenReady()Z
2894: 
2895:     move-result v0
2896: 
2897:     if-nez v0, :cond_0
2898: 
2899:     const-wide/16 v0, 0x3e8
2900: 
2901:     return-wide v0
2902: 
2903:     .line 1676
2904:     :cond_0
2905:     sget-wide v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->BUFFERING_MAXIMUM_INTERVAL_MS:J
2906: 
2907:     return-wide v0
2908: .end method
2909: 
2910: .method private getTotalBufferedDurationUs()J
2911:     .locals 2
2912: 
2913:     .line 3788
2914:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2915: 
2916:     iget-wide v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->bufferedPositionUs:J
2917: 
2918:     invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getTotalBufferedDurationUs(J)J
2919: 
2920:     move-result-wide v0
2921: 
2922:     return-wide v0
2923: .end method
2924: 
2925: .method private getTotalBufferedDurationUs(J)J
2926:     .locals 5
2927: 
2928:     .line 3792
2929:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
2930: 
2931:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getLoadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
2932: 
2933:     move-result-object v0
2934: 
2935:     const-wide/16 v1, 0x0
2936: 
2937:     if-nez v0, :cond_0
2938: 
2939:     return-wide v1
2940: 
2941:     .line 3796
2942:     :cond_0
2943:     iget-wide v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
2944: 
2945:     .line 3797
2946:     invoke-virtual {v0, v3, v4}, Landroidx/media3/exoplayer/MediaPeriodHolder;->toPeriodTime(J)J
2947: 
2948:     move-result-wide v3
2949: 
2950:     sub-long/2addr p1, v3
2951: 
2952:     .line 3798

... satırlar 2955-3459 ...
2955:     move-result-wide p1
2956: 
2957:     return-wide p1
2958: .end method
2959: 
2960: .method private handleAudioFocusPlayerCommandInternal(I)V
2961:     .locals 3
2962:     .annotation system Ldalvik/annotation/Throws;
2963:         value = {
2964:             Landroidx/media3/exoplayer/ExoPlaybackException;
2965:         }
2966:     .end annotation
2967: 
2968:     .line 571
2969:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2970: 
2971:     iget-boolean v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->playWhenReady:Z
2972: 
2973:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2974: 
2975:     iget v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->playbackSuppressionReason:I
2976: 
2977:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
2978: 
2979:     iget v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->playWhenReadyChangeReason:I
2980: 
2981:     invoke-direct {p0, v0, p1, v1, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePlayWhenReadyWithAudioFocus(ZIII)V
2982: 
2983:     return-void
2984: .end method
2985: 
2986: .method private handleAudioFocusVolumeMultiplierChange()V
2987:     .locals 1
2988:     .annotation system Ldalvik/annotation/Throws;
2989:         value = {
2990:             Landroidx/media3/exoplayer/ExoPlaybackException;
2991:         }
2992:     .end annotation
2993: 
2994:     .line 579
2995:     iget v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->volume:F
2996: 
2997:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setVolumeInternal(F)V
2998: 
2999:     return-void
3000: .end method
3001: 
3002: .method private handleContinueLoadingRequested(Landroidx/media3/exoplayer/source/MediaPeriod;)V
3003:     .locals 2
3004: 
3005:     .line 3474
3006:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3007: 
3008:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->isLoading(Landroidx/media3/exoplayer/source/MediaPeriod;)Z
3009: 
3010:     move-result v0
3011: 
3012:     if-eqz v0, :cond_0
3013: 
3014:     .line 3475
3015:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3016: 
3017:     iget-wide v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
3018: 
3019:     invoke-virtual {p1, v0, v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->reevaluateBuffer(J)V
3020: 
3021:     .line 3476
3022:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeContinueLoading()V
3023: 
3024:     return-void
3025: 
3026:     .line 3477
3027:     :cond_0
3028:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3029: 
3030:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->isPreloading(Landroidx/media3/exoplayer/source/MediaPeriod;)Z
3031: 
3032:     move-result p1
3033: 
3034:     if-eqz p1, :cond_1
3035: 
3036:     .line 3478
3037:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeContinuePreloading()V
3038: 
3039:     :cond_1
3040:     return-void
3041: .end method
3042: 
3043: .method private handleIoException(Ljava/io/IOException;I)V
3044:     .locals 1
3045: 
3046:     .line 1017
3047:     invoke-static {p1, p2}, Landroidx/media3/exoplayer/ExoPlaybackException;->createForSource(Ljava/io/IOException;I)Landroidx/media3/exoplayer/ExoPlaybackException;
3048: 
3049:     move-result-object p1
3050: 
3051:     .line 1018
3052:     iget-object p2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3053: 
3054:     invoke-virtual {p2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
3055: 
3056:     move-result-object p2
3057: 
3058:     if-eqz p2, :cond_0
3059: 
3060:     .line 1021
3061:     iget-object p2, p2, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3062: 
3063:     iget-object p2, p2, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3064: 
3065:     invoke-virtual {p1, p2}, Landroidx/media3/exoplayer/ExoPlaybackException;->copyWithMediaPeriodId(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;)Landroidx/media3/exoplayer/ExoPlaybackException;
3066: 
3067:     move-result-object p1
3068: 
3069:     .line 1023
3070:     :cond_0
3071:     const-string p2, "ExoPlayerImplInternal"
3072: 
3073:     const-string v0, "Playback error"
3074: 
3075:     invoke-static {p2, v0, p1}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
3076: 
3077:     const/4 p2, 0x0
3078: 
3079:     .line 1024
3080:     invoke-direct {p0, p2, p2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->stopInternal(ZZ)V
3081: 
3082:     .line 1025
3083:     iget-object p2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3084: 
3085:     invoke-virtual {p2, p1}, Landroidx/media3/exoplayer/PlaybackInfo;->copyWithPlaybackError(Landroidx/media3/exoplayer/ExoPlaybackException;)Landroidx/media3/exoplayer/PlaybackInfo;
3086: 
3087:     move-result-object p1
3088: 
3089:     iput-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3090: 
3091:     return-void
3092: .end method
3093: 
3094: .method private handleLoadingMediaPeriodChanged(Z)V
3095:     .locals 5
3096: 
3097:     .line 3764
3098:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3099: 
3100:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getLoadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
3101: 
3102:     move-result-object v0
3103: 
3104:     if-nez v0, :cond_0
3105: 
3106:     .line 3766
3107:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3108: 
3109:     iget-object v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3110: 
3111:     goto :goto_0
3112: 
3113:     :cond_0
3114:     iget-object v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3115: 
3116:     iget-object v1, v1, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3117: 
3118:     .line 3767
3119:     :goto_0
3120:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3121: 
3122:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->loadingMediaPeriodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3123: 
3124:     .line 3768
3125:     invoke-virtual {v2, v1}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z
3126: 
3127:     move-result v2
3128: 
3129:     if-nez v2, :cond_1
3130: 
3131:     .line 3770
3132:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3133: 
3134:     invoke-virtual {v3, v1}, Landroidx/media3/exoplayer/PlaybackInfo;->copyWithLoadingMediaPeriodId(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;)Landroidx/media3/exoplayer/PlaybackInfo;
3135: 
3136:     move-result-object v1
3137: 
3138:     iput-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3139: 
3140:     .line 3772
3141:     :cond_1
3142:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3143: 
3144:     if-nez v0, :cond_2
3145: 
3146:     .line 3774
3147:     iget-wide v3, v1, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
3148: 
3149:     goto :goto_1
3150: 
3151:     .line 3775
3152:     :cond_2
3153:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getBufferedPositionUs()J
3154: 
3155:     move-result-wide v3
3156: 
3157:     :goto_1
3158:     iput-wide v3, v1, Landroidx/media3/exoplayer/PlaybackInfo;->bufferedPositionUs:J
3159: 
3160:     .line 3776
3161:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3162: 
3163:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getTotalBufferedDurationUs()J
3164: 
3165:     move-result-wide v3
3166: 
3167:     iput-wide v3, v1, Landroidx/media3/exoplayer/PlaybackInfo;->totalBufferedDurationUs:J
3168: 
3169:     if-eqz v2, :cond_3
3170: 
3171:     if-eqz p1, :cond_4
3172: 
3173:     :cond_3
3174:     if-eqz v0, :cond_4
3175: 
3176:     .line 3777
3177:     iget-boolean p1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
3178: 
3179:     if-eqz p1, :cond_4
3180: 
3181:     .line 3780
3182:     iget-object p1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3183: 
3184:     iget-object p1, p1, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3185: 
3186:     .line 3782
3187:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;
3188: 
3189:     move-result-object v1
3190: 
3191:     .line 3783
3192:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
3193: 
3194:     move-result-object v0
3195: 
3196:     .line 3780
3197:     invoke-direct {p0, p1, v1, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateLoadControlTrackSelection(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;Landroidx/media3/exoplayer/source/TrackGroupArray;Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;)V
3198: 
3199:     :cond_4
3200:     return-void
3201: .end method
3202: 
3203: .method private handleLoadingPeriodPrepared(Landroidx/media3/exoplayer/MediaPeriodHolder;)V
3204:     .locals 11
3205:     .annotation system Ldalvik/annotation/Throws;
3206:         value = {
3207:             Landroidx/media3/exoplayer/ExoPlaybackException;
3208:         }
3209:     .end annotation
3210: 
3211:     .line 3445
3212:     iget-boolean v0, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
3213: 
3214:     if-nez v0, :cond_0
3215: 
3216:     .line 3446
3217:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
3218: 
3219:     .line 3447
3220:     invoke-virtual {v0}, Landroidx/media3/exoplayer/DefaultMediaClock;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;
3221: 
3222:     move-result-object v0
3223: 
3224:     iget v0, v0, Landroidx/media3/common/PlaybackParameters;->speed:F
3225: 
3226:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3227: 
3228:     iget-object v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
3229: 
3230:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3231: 
3232:     iget-boolean v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->playWhenReady:Z
3233: 
3234:     .line 3446
3235:     invoke-virtual {p1, v0, v1, v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->handlePrepared(FLandroidx/media3/common/Timeline;Z)V
3236: 
3237:     .line 3451
3238:     :cond_0
3239:     iget-object v0, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3240: 
3241:     iget-object v0, v0, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3242: 
3243:     .line 3453
3244:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;
3245: 
3246:     move-result-object v1
3247: 
3248:     .line 3454
3249:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
3250: 
3251:     move-result-object v2
3252: 
3253:     .line 3451
3254:     invoke-direct {p0, v0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateLoadControlTrackSelection(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;Landroidx/media3/exoplayer/source/TrackGroupArray;Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;)V
3255: 
3256:     .line 3455
3257:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3258: 
3259:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
3260: 
3261:     move-result-object v0
3262: 
3263:     if-ne p1, v0, :cond_1
3264: 
3265:     .line 3457
3266:     iget-object v0, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3267: 
3268:     iget-wide v0, v0, Landroidx/media3/exoplayer/MediaPeriodInfo;->startPositionUs:J
3269: 
3270:     const/4 v2, 0x1
3271: 
3272:     invoke-direct {p0, v0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetRendererPosition(JZ)V
3273: 
3274:     .line 3459
3275:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enableRenderers()V
3276: 
3277:     .line 3460
3278:     invoke-direct {p0, p1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setAllRenderersToCorrectState(Landroidx/media3/exoplayer/MediaPeriodHolder;)V
3279: 
3280:     .line 3461
3281:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3282: 
3283:     iget-object v2, v0, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3284: 
3285:     iget-object v0, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3286: 
3287:     iget-wide v3, v0, Landroidx/media3/exoplayer/MediaPeriodInfo;->startPositionUs:J
3288: 
3289:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3290: 
3291:     iget-wide v5, v0, Landroidx/media3/exoplayer/PlaybackInfo;->requestedContentPositionUs:J
3292: 
3293:     iget-object p1, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3294: 
3295:     iget-wide v7, p1, Landroidx/media3/exoplayer/MediaPeriodInfo;->startPositionUs:J
3296: 
3297:     const/4 v9, 0x0
3298: 
3299:     const/4 v10, 0x5
3300: 
3301:     move-object v1, p0
3302: 
3303:     .line 3462
3304:     invoke-direct/range {v1 .. v10}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handlePositionDiscontinuity(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JJJZI)Landroidx/media3/exoplayer/PlaybackInfo;
3305: 
3306:     move-result-object p1
3307: 
3308:     iput-object p1, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3309: 
3310:     goto :goto_0
3311: 
3312:     :cond_1
3313:     move-object v1, p0
3314: 
3315:     .line 3470
3316:     :goto_0
3317:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeContinueLoading()V
3318: 
3319:     return-void
3320: .end method
3321: 
3322: .method private handleMediaSourceListInfoRefreshed(Landroidx/media3/common/Timeline;Z)V
3323:     .locals 18
3324:     .annotation system Ldalvik/annotation/Throws;
3325:         value = {
3326:             Landroidx/media3/exoplayer/ExoPlaybackException;
3327:         }
3328:     .end annotation
3329: 
3330:     move-object/from16 v1, p0
3331: 
3332:     .line 2591
3333:     iget-object v3, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3334: 
3335:     iget-object v4, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingInitialSeekPosition:Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;
3336: 
3337:     iget-object v5, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3338: 
3339:     iget v6, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->repeatMode:I
3340: 
3341:     iget-boolean v7, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shuffleModeEnabled:Z
3342: 
3343:     iget-object v9, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
3344: 
3345:     iget-object v10, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
3346: 
3347:     iget-boolean v11, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enforceAdPlaybackOnTimelineRefresh:Z
3348: 
3349:     move-object/from16 v2, p1
3350: 
3351:     move/from16 v8, p2
3352: 
3353:     .line 2592
3354:     invoke-static/range {v2 .. v11}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resolvePositionForPlaylistChange(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/PlaybackInfo;Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;Landroidx/media3/exoplayer/MediaPeriodQueue;IZZLandroidx/media3/common/Timeline$Window;Landroidx/media3/common/Timeline$Period;Z)Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;
3355: 
3356:     move-result-object v9
3357: 
3358:     .line 2603
3359:     iget-object v8, v9, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3360: 
3361:     .line 2604
3362:     iget-wide v10, v9, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->periodPositionUs:J
3363: 
3364:     const/4 v12, 0x0
3365: 
3366:     const/4 v15, 0x2
3367: 
3368:     const/4 v3, 0x0
3369: 
3370:     .line 2606
3371:     :try_start_0
3372:     iget-boolean v0, v9, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->endPlayback:Z
3373: 
3374:     if-eqz v0, :cond_1
3375: 
3376:     .line 2607
3377:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3378: 
3379:     iget v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
3380: 
3381:     const/4 v4, 0x1
3382: 
3383:     if-eq v0, v4, :cond_0
3384: 
3385:     const/4 v0, 0x4
3386: 
3387:     .line 2608
3388:     invoke-direct {v1, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setState(I)V
3389: 
3390:     .line 2610
3391:     :cond_0
3392:     invoke-direct {v1, v3, v3, v3, v4}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetInternal(ZZZZ)V
3393: 
3394:     .line 2616
3395:     :cond_1
3396:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
3397: 
3398:     array-length v4, v0
3399: 
3400:     move v5, v3
3401: 
3402:     :goto_0
3403:     if-ge v5, v4, :cond_2
3404: 
3405:     aget-object v6, v0, v5
3406: 
3407:     .line 2617
3408:     invoke-virtual {v6, v2}, Landroidx/media3/exoplayer/RendererHolder;->setTimeline(Landroidx/media3/common/Timeline;)V
3409: 
3410:     add-int/lit8 v5, v5, 0x1
3411: 
3412:     goto :goto_0
3413: 
3414:     .line 2619
3415:     :cond_2
3416:     invoke-static {v9}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->access$600(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;)Z
3417: 
3418:     move-result v0
3419:     :try_end_0
3420:     .catchall {:try_start_0 .. :try_end_0} :catchall_4
3421: 
3422:     if-nez v0, :cond_6
3423: 
3424:     .line 2621
3425:     :try_start_1
3426:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
3427: 
3428:     array-length v0, v0
3429: 
3430:     new-array v6, v0, [J
3431: 
3432:     move v0, v3
3433: 
3434:     .line 2622
3435:     :goto_1
3436:     iget-object v4, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
3437: 
3438:     array-length v5, v4
3439:     :try_end_1
3440:     .catchall {:try_start_1 .. :try_end_1} :catchall_2
3441: 
3442:     if-ge v0, v5, :cond_3
3443: 
3444:     .line 2623
3445:     :try_start_2
3446:     iget-object v4, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3447: 
3448:     .line 2624
3449:     invoke-virtual {v4, v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getReadingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
3450: 
3451:     move-result-object v4
3452: 
3453:     invoke-direct {v1, v4, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getRendererReadingPositionUs(Landroidx/media3/exoplayer/MediaPeriodHolder;I)J
3454: 
3455:     move-result-wide v4
3456: 
3457:     aput-wide v4, v6, v0
3458:     :try_end_2
3459:     .catchall {:try_start_2 .. :try_end_2} :catchall_4

... satırlar 3471-3499 ...
3471: 
3472:     move v0, v3
3473: 
3474:     .line 2627
3475:     :goto_2
3476:     iget-object v4, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
3477: 
3478:     array-length v4, v4
3479:     :try_end_3
3480:     .catchall {:try_start_3 .. :try_end_3} :catchall_2
3481: 
3482:     if-ge v0, v4, :cond_4
3483: 
3484:     .line 2628
3485:     :try_start_4
3486:     iget-object v4, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3487: 
3488:     .line 2629
3489:     invoke-virtual {v4, v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPrewarmingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
3490: 
3491:     move-result-object v4
3492: 
3493:     invoke-direct {v1, v4, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getRendererReadingPositionUs(Landroidx/media3/exoplayer/MediaPeriodHolder;I)J
3494: 
3495:     move-result-wide v4
3496: 
3497:     aput-wide v4, v7, v0
3498:     :try_end_4
3499:     .catchall {:try_start_4 .. :try_end_4} :catchall_4

... satırlar 3503-3526 ...
3503:     goto :goto_2
3504: 
3505:     .line 2632
3506:     :cond_4
3507:     :try_start_5
3508:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3509: 
3510:     iget-wide v4, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
3511:     :try_end_5
3512:     .catchall {:try_start_5 .. :try_end_5} :catchall_1
3513: 
3514:     move v13, v3
3515: 
3516:     move-object/from16 v3, p1
3517: 
3518:     .line 2633
3519:     :try_start_6
3520:     invoke-virtual/range {v2 .. v7}, Landroidx/media3/exoplayer/MediaPeriodQueue;->updateQueuedPeriods(Landroidx/media3/common/Timeline;J[J[J)I
3521: 
3522:     move-result v0
3523:     :try_end_6
3524:     .catchall {:try_start_6 .. :try_end_6} :catchall_0
3525: 
3526:     move-object v2, v3

... satırlar 3529-3550 ...
3529: 
3530:     if-eqz v3, :cond_5
3531: 
3532:     .line 2639
3533:     :try_start_7
3534:     invoke-direct {v1, v13}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->seekToCurrentPosition(Z)V
3535: 
3536:     goto :goto_5
3537: 
3538:     :cond_5
3539:     and-int/2addr v0, v15
3540: 
3541:     if-eqz v0, :cond_9
3542: 
3543:     .line 2642
3544:     invoke-direct {v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->disableAndResetPrewarmingRenderers()V
3545: 
3546:     goto :goto_5
3547: 
3548:     :catchall_0
3549:     move-exception v0
3550: 

... satırlar 3569-3649 ...
3569: 
3570:     :cond_6
3571:     move v13, v3
3572: 
3573:     .line 2644
3574:     invoke-virtual {v2}, Landroidx/media3/common/Timeline;->isEmpty()Z
3575: 
3576:     move-result v0
3577: 
3578:     if-nez v0, :cond_9
3579: 
3580:     .line 2646
3581:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3582: 
3583:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
3584: 
3585:     move-result-object v0
3586: 
3587:     :goto_4
3588:     if-eqz v0, :cond_8
3589: 
3590:     .line 2649
3591:     iget-object v3, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3592: 
3593:     iget-object v3, v3, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3594: 
3595:     invoke-virtual {v3, v8}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z
3596: 
3597:     move-result v3
3598: 
3599:     if-eqz v3, :cond_7
3600: 
3601:     .line 2650
3602:     iget-object v3, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3603: 
3604:     iget-object v4, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3605: 
3606:     invoke-virtual {v3, v2, v4}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getUpdatedMediaPeriodInfo(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/MediaPeriodInfo;)Landroidx/media3/exoplayer/MediaPeriodInfo;
3607: 
3608:     move-result-object v3
3609: 
3610:     iput-object v3, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
3611: 
3612:     .line 2652
3613:     :cond_7
3614:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
3615: 
3616:     move-result-object v0
3617: 
3618:     goto :goto_4
3619: 
3620:     .line 2654
3621:     :cond_8
3622:     iget-boolean v0, v9, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->forceBufferingState:Z
3623: 
3624:     .line 2655
3625:     invoke-direct {v1, v8, v10, v11, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->seekToPeriodPosition(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JZ)J
3626: 
3627:     move-result-wide v10
3628:     :try_end_7
3629:     .catchall {:try_start_7 .. :try_end_7} :catchall_3
3630: 
3631:     .line 2658
3632:     :cond_9
3633:     :goto_5
3634:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3635: 
3636:     iget-object v4, v0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
3637: 
3638:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3639: 
3640:     iget-object v5, v0, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3641: 
3642:     .line 2663
3643:     iget-boolean v0, v9, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->setTargetLiveOffset:Z
3644: 
3645:     if-eqz v0, :cond_a
3646: 
3647:     move-wide v6, v10
3648: 
3649:     goto :goto_6

... satırlar 3655-3712 ...
3655:     move-object v3, v8
3656: 
3657:     const/4 v8, 0x0
3658: 
3659:     .line 2658
3660:     invoke-direct/range {v1 .. v8}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePlaybackSpeedSettingsForNewPeriod(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JZ)V
3661: 
3662:     move-object v14, v2
3663: 
3664:     .line 2667
3665:     invoke-static {v9}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->access$600(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;)Z
3666: 
3667:     move-result v0
3668: 
3669:     if-nez v0, :cond_b
3670: 
3671:     iget-wide v4, v9, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->requestedContentPositionUs:J
3672: 
3673:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3674: 
3675:     iget-wide v6, v0, Landroidx/media3/exoplayer/PlaybackInfo;->requestedContentPositionUs:J
3676: 
3677:     cmp-long v0, v4, v6
3678: 
3679:     if-eqz v0, :cond_d
3680: 
3681:     .line 2669
3682:     :cond_b
3683:     iget-wide v5, v9, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->requestedContentPositionUs:J
3684: 
3685:     .line 2674
3686:     invoke-static {v9}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->access$700(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;)Z
3687: 
3688:     move-result v0
3689: 
3690:     if-eqz v0, :cond_c
3691: 
3692:     move-wide v7, v10
3693: 
3694:     goto :goto_7
3695: 
3696:     .line 2676
3697:     :cond_c
3698:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3699: 
3700:     iget-wide v7, v0, Landroidx/media3/exoplayer/PlaybackInfo;->discontinuityStartPositionUs:J
3701: 
3702:     :goto_7
3703:     move-object v2, v9
3704: 
3705:     .line 2677
3706:     invoke-static {v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->access$700(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;)Z
3707: 
3708:     move-result v9
3709: 
3710:     move-wide/from16 v16, v10
3711: 
3712:     move-object v10, v2

... satırlar 3714-3773 ...
3714:     move-object v2, v3
3715: 
3716:     move-wide/from16 v3, v16
3717: 
3718:     .line 2678
3719:     invoke-static {v10}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->access$800(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;)I
3720: 
3721:     move-result v10
3722: 
3723:     .line 2670
3724:     invoke-direct/range {v1 .. v10}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handlePositionDiscontinuity(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JJJZI)Landroidx/media3/exoplayer/PlaybackInfo;
3725: 
3726:     move-result-object v0
3727: 
3728:     iput-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3729: 
3730:     .line 2680
3731:     :cond_d
3732:     invoke-direct {v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetPendingPauseAtEndOfPeriod()V
3733: 
3734:     .line 2681
3735:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3736: 
3737:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
3738: 
3739:     invoke-direct {v1, v14, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resolvePendingMessagePositions(Landroidx/media3/common/Timeline;Landroidx/media3/common/Timeline;)V
3740: 
3741:     .line 2683
3742:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3743: 
3744:     invoke-virtual {v0, v14}, Landroidx/media3/exoplayer/PlaybackInfo;->copyWithTimeline(Landroidx/media3/common/Timeline;)Landroidx/media3/exoplayer/PlaybackInfo;
3745: 
3746:     move-result-object v0
3747: 
3748:     iput-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3749: 
3750:     .line 2684
3751:     invoke-virtual {v14}, Landroidx/media3/common/Timeline;->isEmpty()Z
3752: 
3753:     move-result v0
3754: 
3755:     if-nez v0, :cond_e
3756: 
3757:     .line 2686
3758:     iput-object v12, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingInitialSeekPosition:Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;
3759: 
3760:     .line 2688
3761:     :cond_e
3762:     invoke-direct {v1, v13}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V
3763: 
3764:     .line 2689
3765:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
3766: 
3767:     invoke-interface {v0, v15}, Landroidx/media3/common/util/HandlerWrapper;->sendEmptyMessage(I)Z
3768: 
3769:     return-void
3770: 
3771:     :catchall_3
3772:     move-exception v0
3773: 

... satırlar 3787-3807 ...
3787:     move-object v3, v8
3788: 
3789:     move-object v2, v9
3790: 
3791:     .line 2658
3792:     iget-object v4, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3793: 
3794:     iget-object v4, v4, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
3795: 
3796:     iget-object v5, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3797: 
3798:     iget-object v5, v5, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
3799: 
3800:     .line 2663
3801:     iget-boolean v6, v2, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->setTargetLiveOffset:Z
3802: 
3803:     if-eqz v6, :cond_f
3804: 
3805:     move-wide v6, v10
3806: 
3807:     goto :goto_a

... satırlar 3815-3875 ...
3815:     move-object v9, v2
3816: 
3817:     move-object v2, v14
3818: 
3819:     .line 2658
3820:     invoke-direct/range {v1 .. v8}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePlaybackSpeedSettingsForNewPeriod(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JZ)V
3821: 
3822:     .line 2667
3823:     invoke-static {v9}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->access$600(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;)Z
3824: 
3825:     move-result v2
3826: 
3827:     if-nez v2, :cond_10
3828: 
3829:     iget-wide v4, v9, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->requestedContentPositionUs:J
3830: 
3831:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3832: 
3833:     iget-wide v6, v2, Landroidx/media3/exoplayer/PlaybackInfo;->requestedContentPositionUs:J
3834: 
3835:     cmp-long v2, v4, v6
3836: 
3837:     if-eqz v2, :cond_12
3838: 
3839:     .line 2669
3840:     :cond_10
3841:     iget-wide v5, v9, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->requestedContentPositionUs:J
3842: 
3843:     .line 2674
3844:     invoke-static {v9}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->access$700(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;)Z
3845: 
3846:     move-result v2
3847: 
3848:     if-eqz v2, :cond_11
3849: 
3850:     move-wide v7, v10
3851: 
3852:     goto :goto_b
3853: 
3854:     .line 2676
3855:     :cond_11
3856:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3857: 
3858:     iget-wide v7, v2, Landroidx/media3/exoplayer/PlaybackInfo;->discontinuityStartPositionUs:J
3859: 
3860:     :goto_b
3861:     move-object v2, v9
3862: 
3863:     .line 2677
3864:     invoke-static {v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->access$700(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;)Z
3865: 
3866:     move-result v9
3867: 
3868:     .line 2678
3869:     invoke-static {v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;->access$800(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PositionUpdateForPlaylistChange;)I
3870: 
3871:     move-result v2
3872: 
3873:     move-wide/from16 v16, v10
3874: 
3875:     move v10, v2

... satırlar 3877-4126 ...
3877:     move-object v2, v3
3878: 
3879:     move-wide/from16 v3, v16
3880: 
3881:     .line 2670
3882:     invoke-direct/range {v1 .. v10}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handlePositionDiscontinuity(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JJJZI)Landroidx/media3/exoplayer/PlaybackInfo;
3883: 
3884:     move-result-object v2
3885: 
3886:     iput-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3887: 
3888:     .line 2680
3889:     :cond_12
3890:     invoke-direct {v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetPendingPauseAtEndOfPeriod()V
3891: 
3892:     .line 2681
3893:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3894: 
3895:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
3896: 
3897:     invoke-direct {v1, v14, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resolvePendingMessagePositions(Landroidx/media3/common/Timeline;Landroidx/media3/common/Timeline;)V
3898: 
3899:     .line 2683
3900:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3901: 
3902:     invoke-virtual {v2, v14}, Landroidx/media3/exoplayer/PlaybackInfo;->copyWithTimeline(Landroidx/media3/common/Timeline;)Landroidx/media3/exoplayer/PlaybackInfo;
3903: 
3904:     move-result-object v2
3905: 
3906:     iput-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3907: 
3908:     .line 2684
3909:     invoke-virtual {v14}, Landroidx/media3/common/Timeline;->isEmpty()Z
3910: 
3911:     move-result v2
3912: 
3913:     if-nez v2, :cond_13
3914: 
3915:     .line 2686
3916:     iput-object v12, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingInitialSeekPosition:Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;
3917: 
3918:     .line 2688
3919:     :cond_13
3920:     invoke-direct {v1, v13}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V
3921: 
3922:     .line 2689
3923:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
3924: 
3925:     invoke-interface {v2, v15}, Landroidx/media3/common/util/HandlerWrapper;->sendEmptyMessage(I)Z
3926: 
3927:     .line 2690
3928:     throw v0
3929: .end method
3930: 
3931: .method private handlePeriodPrepared(Landroidx/media3/exoplayer/source/MediaPeriod;)V
3932:     .locals 4
3933:     .annotation system Ldalvik/annotation/Throws;
3934:         value = {
3935:             Landroidx/media3/exoplayer/ExoPlaybackException;
3936:         }
3937:     .end annotation
3938: 
3939:     .line 3426
3940:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3941: 
3942:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->isLoading(Landroidx/media3/exoplayer/source/MediaPeriod;)Z
3943: 
3944:     move-result v0
3945: 
3946:     if-eqz v0, :cond_0
3947: 
3948:     .line 3427
3949:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3950: 
3951:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getLoadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
3952: 
3953:     move-result-object p1
3954: 
3955:     invoke-static {p1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
3956: 
3957:     move-result-object p1
3958: 
3959:     check-cast p1, Landroidx/media3/exoplayer/MediaPeriodHolder;
3960: 
3961:     invoke-direct {p0, p1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleLoadingPeriodPrepared(Landroidx/media3/exoplayer/MediaPeriodHolder;)V
3962: 
3963:     return-void
3964: 
3965:     .line 3429
3966:     :cond_0
3967:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
3968: 
3969:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPreloadHolderByMediaPeriod(Landroidx/media3/exoplayer/source/MediaPeriod;)Landroidx/media3/exoplayer/MediaPeriodHolder;
3970: 
3971:     move-result-object v0
3972: 
3973:     if-eqz v0, :cond_1
3974: 
3975:     .line 3431
3976:     iget-boolean v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
3977: 
3978:     xor-int/lit8 v1, v1, 0x1
3979: 
3980:     invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkState(Z)V
3981: 
3982:     .line 3432
3983:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
3984: 
3985:     .line 3433
3986:     invoke-virtual {v1}, Landroidx/media3/exoplayer/DefaultMediaClock;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;
3987: 
3988:     move-result-object v1
3989: 
3990:     iget v1, v1, Landroidx/media3/common/PlaybackParameters;->speed:F
3991: 
3992:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3993: 
3994:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
3995: 
3996:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
3997: 
3998:     iget-boolean v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->playWhenReady:Z
3999: 
4000:     .line 3432
4001:     invoke-virtual {v0, v1, v2, v3}, Landroidx/media3/exoplayer/MediaPeriodHolder;->handlePrepared(FLandroidx/media3/common/Timeline;Z)V
4002: 
4003:     .line 3436
4004:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4005: 
4006:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->isPreloading(Landroidx/media3/exoplayer/source/MediaPeriod;)Z
4007: 
4008:     move-result p1
4009: 
4010:     if-eqz p1, :cond_1
4011: 
4012:     .line 3437
4013:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeContinuePreloading()V
4014: 
4015:     :cond_1
4016:     return-void
4017: .end method
4018: 
4019: .method private handlePlaybackParameters(Landroidx/media3/common/PlaybackParameters;FZZ)V
4020:     .locals 3
4021:     .annotation system Ldalvik/annotation/Throws;
4022:         value = {
4023:             Landroidx/media3/exoplayer/ExoPlaybackException;
4024:         }
4025:     .end annotation
4026: 
4027:     if-eqz p3, :cond_1
4028: 
4029:     if-eqz p4, :cond_0
4030: 
4031:     .line 3500
4032:     iget-object p3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
4033: 
4034:     const/4 p4, 0x1
4035: 
4036:     invoke-virtual {p3, p4}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;->incrementPendingOperationAcks(I)V
4037: 
4038:     .line 3502
4039:     :cond_0
4040:     iget-object p3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4041: 
4042:     invoke-virtual {p3, p1}, Landroidx/media3/exoplayer/PlaybackInfo;->copyWithPlaybackParameters(Landroidx/media3/common/PlaybackParameters;)Landroidx/media3/exoplayer/PlaybackInfo;
4043: 
4044:     move-result-object p3
4045: 
4046:     iput-object p3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4047: 
4048:     .line 3504
4049:     :cond_1
4050:     iget p3, p1, Landroidx/media3/common/PlaybackParameters;->speed:F
4051: 
4052:     invoke-direct {p0, p3}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateTrackSelectionPlaybackSpeed(F)V
4053: 
4054:     .line 3505
4055:     iget-object p3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
4056: 
4057:     array-length p4, p3
4058: 
4059:     const/4 v0, 0x0
4060: 
4061:     :goto_0
4062:     if-ge v0, p4, :cond_2
4063: 
4064:     aget-object v1, p3, v0
4065: 
4066:     .line 3506
4067:     iget v2, p1, Landroidx/media3/common/PlaybackParameters;->speed:F
4068: 
4069:     invoke-virtual {v1, p2, v2}, Landroidx/media3/exoplayer/RendererHolder;->setPlaybackSpeed(FF)V
4070: 
4071:     add-int/lit8 v0, v0, 0x1
4072: 
4073:     goto :goto_0
4074: 
4075:     :cond_2
4076:     return-void
4077: .end method
4078: 
4079: .method private handlePlaybackParameters(Landroidx/media3/common/PlaybackParameters;Z)V
4080:     .locals 2
4081:     .annotation system Ldalvik/annotation/Throws;
4082:         value = {
4083:             Landroidx/media3/exoplayer/ExoPlaybackException;
4084:         }
4085:     .end annotation
4086: 
4087:     .line 3485
4088:     iget v0, p1, Landroidx/media3/common/PlaybackParameters;->speed:F
4089: 
4090:     const/4 v1, 0x1
4091: 
4092:     invoke-direct {p0, p1, v0, v1, p2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handlePlaybackParameters(Landroidx/media3/common/PlaybackParameters;FZZ)V
4093: 
4094:     return-void
4095: .end method
4096: 
4097: .method private handlePositionDiscontinuity(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JJJZI)Landroidx/media3/exoplayer/PlaybackInfo;
4098:     .locals 13
4099: 
4100:     move-wide/from16 v4, p4
4101: 
4102:     .line 3591
4103:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->deliverPendingMessageAtStartPositionRequired:Z
4104: 
4105:     if-nez v0, :cond_1
4106: 
4107:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4108: 
4109:     iget-wide v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
4110: 
4111:     cmp-long v0, p2, v0
4112: 
4113:     if-nez v0, :cond_1
4114: 
4115:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4116: 
4117:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
4118: 
4119:     .line 3594
4120:     invoke-virtual {p1, v0}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z
4121: 
4122:     move-result v0
4123: 
4124:     if-nez v0, :cond_0
4125: 
4126:     goto :goto_0

... satırlar 4133-4264 ...
4133:     :cond_1
4134:     :goto_0
4135:     const/4 v0, 0x1
4136: 
4137:     :goto_1
4138:     iput-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->deliverPendingMessageAtStartPositionRequired:Z
4139: 
4140:     .line 3595
4141:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetPendingPauseAtEndOfPeriod()V
4142: 
4143:     .line 3596
4144:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4145: 
4146:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->trackGroups:Landroidx/media3/exoplayer/source/TrackGroupArray;
4147: 
4148:     .line 3597
4149:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4150: 
4151:     iget-object v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->trackSelectorResult:Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
4152: 
4153:     .line 3598
4154:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4155: 
4156:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->staticMetadata:Ljava/util/List;
4157: 
4158:     .line 3599
4159:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
4160: 
4161:     invoke-virtual {v3}, Landroidx/media3/exoplayer/MediaSourceList;->isPrepared()Z
4162: 
4163:     move-result v3
4164: 
4165:     if-eqz v3, :cond_5
4166: 
4167:     .line 3600
4168:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4169: 
4170:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
4171: 
4172:     move-result-object v0
4173: 
4174:     if-nez v0, :cond_2
4175: 
4176:     .line 3603
4177:     sget-object v1, Landroidx/media3/exoplayer/source/TrackGroupArray;->EMPTY:Landroidx/media3/exoplayer/source/TrackGroupArray;
4178: 
4179:     goto :goto_2
4180: 
4181:     .line 3604
4182:     :cond_2
4183:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;
4184: 
4185:     move-result-object v1
4186: 
4187:     :goto_2
4188:     if-nez v0, :cond_3
4189: 
4190:     .line 3607
4191:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->emptyTrackSelectorResult:Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
4192: 
4193:     goto :goto_3
4194: 
4195:     .line 3608
4196:     :cond_3
4197:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
4198: 
4199:     move-result-object v2
4200: 
4201:     .line 3609
4202:     :goto_3
4203:     iget-object v3, v2, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
4204: 
4205:     invoke-direct {p0, v3}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->extractMetadataFromTrackSelectionArray([Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;)Lcom/google/common/collect/ImmutableList;
4206: 
4207:     move-result-object v3
4208: 
4209:     if-eqz v0, :cond_4
4210: 
4211:     .line 3611
4212:     iget-object v6, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4213: 
4214:     iget-wide v6, v6, Landroidx/media3/exoplayer/MediaPeriodInfo;->requestedContentPositionUs:J
4215: 
4216:     cmp-long v6, v6, v4
4217: 
4218:     if-eqz v6, :cond_4
4219: 
4220:     .line 3613
4221:     iget-object v6, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4222: 
4223:     .line 3614
4224:     invoke-virtual {v6, v4, v5}, Landroidx/media3/exoplayer/MediaPeriodInfo;->copyWithRequestedContentPositionUs(J)Landroidx/media3/exoplayer/MediaPeriodInfo;
4225: 
4226:     move-result-object v6
4227: 
4228:     iput-object v6, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4229: 
4230:     .line 3616
4231:     :cond_4
4232:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeUpdateOffloadScheduling()V
4233: 
4234:     move-object v10, v1
4235: 
4236:     move-object v11, v2
4237: 
4238:     move-object v12, v3
4239: 
4240:     goto :goto_4
4241: 
4242:     .line 3617
4243:     :cond_5
4244:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4245: 
4246:     iget-object v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
4247: 
4248:     invoke-virtual {p1, v3}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z
4249: 
4250:     move-result v3
4251: 
4252:     if-nez v3, :cond_6
4253: 
4254:     .line 3619
4255:     sget-object v0, Landroidx/media3/exoplayer/source/TrackGroupArray;->EMPTY:Landroidx/media3/exoplayer/source/TrackGroupArray;
4256: 
4257:     .line 3620
4258:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->emptyTrackSelectorResult:Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
4259: 
4260:     .line 3621
4261:     invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;
4262: 
4263:     move-result-object v2
4264: 

... satırlar 4271-4337 ...
4271: 
4272:     :goto_4
4273:     if-eqz p8, :cond_7
4274: 
4275:     .line 3624
4276:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
4277: 
4278:     move/from16 v1, p9
4279: 
4280:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;->setPositionDiscontinuity(I)V
4281: 
4282:     .line 3626
4283:     :cond_7
4284:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4285: 
4286:     .line 3631
4287:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getTotalBufferedDurationUs()J
4288: 
4289:     move-result-wide v8
4290: 
4291:     move-object v1, p1
4292: 
4293:     move-wide v2, p2
4294: 
4295:     move-wide/from16 v6, p6
4296: 
4297:     .line 3626
4298:     invoke-virtual/range {v0 .. v12}, Landroidx/media3/exoplayer/PlaybackInfo;->copyWithNewPosition(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JJJJLandroidx/media3/exoplayer/source/TrackGroupArray;Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;Ljava/util/List;)Landroidx/media3/exoplayer/PlaybackInfo;
4299: 
4300:     move-result-object p1
4301: 
4302:     return-object p1
4303: .end method
4304: 
4305: .method private haveAllRenderersFinishedReading(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
4306:     .locals 5
4307: 
4308:     .line 3408
4309:     iget-boolean v0, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
4310: 
4311:     const/4 v1, 0x0
4312: 
4313:     if-nez v0, :cond_0
4314: 
4315:     return v1
4316: 
4317:     .line 3411
4318:     :cond_0
4319:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
4320: 
4321:     array-length v2, v0
4322: 
4323:     move v3, v1
4324: 
4325:     :goto_0
4326:     if-ge v3, v2, :cond_2
4327: 
4328:     aget-object v4, v0, v3
4329: 
4330:     .line 3412
4331:     invoke-virtual {v4, p1}, Landroidx/media3/exoplayer/RendererHolder;->hasFinishedReadingFromPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
4332: 
4333:     move-result v4
4334: 
4335:     if-nez v4, :cond_1
4336: 
4337:     return v1

... satırlar 4349-4370 ...
4349: 
4350: .method private isDynamicSchedulingEnabled()Z
4351:     .locals 1
4352: 
4353:     .line 3905
4354:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->dynamicSchedulingEnabled:Z
4355: 
4356:     if-nez v0, :cond_1
4357: 
4358:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeEnabled:Z
4359: 
4360:     if-eqz v0, :cond_0
4361: 
4362:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->scrubbingModeParameters:Landroidx/media3/exoplayer/ScrubbingModeParameters;
4363: 
4364:     iget-boolean v0, v0, Landroidx/media3/exoplayer/ScrubbingModeParameters;->shouldEnableDynamicScheduling:Z
4365: 
4366:     if-eqz v0, :cond_0
4367: 
4368:     goto :goto_0
4369: 
4370:     :cond_0

... satırlar 4377-4402 ...
4377:     const/4 v0, 0x1
4378: 
4379:     return v0
4380: .end method
4381: 
4382: .method private static isIgnorableServerSideAdInsertionPeriodChange(Landroidx/media3/common/Timeline;ZLandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JLandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JLandroidx/media3/common/Timeline$Period;)Z
4383:     .locals 1
4384: 
4385:     const/4 v0, 0x0
4386: 
4387:     if-nez p1, :cond_3
4388: 
4389:     cmp-long p1, p3, p6
4390: 
4391:     if-nez p1, :cond_3
4392: 
4393:     .line 4163
4394:     iget-object p1, p2, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
4395: 
4396:     iget-object p3, p5, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
4397: 
4398:     .line 4165
4399:     invoke-virtual {p1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
4400: 
4401:     move-result p1
4402: 

... satırlar 4404-4454 ...
4404: 
4405:     goto :goto_0
4406: 
4407:     .line 4169
4408:     :cond_0
4409:     iget-object p1, p5, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
4410: 
4411:     invoke-virtual {p0, p1, p8}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
4412: 
4413:     .line 4170
4414:     invoke-virtual {p2}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->isAd()Z
4415: 
4416:     move-result p0
4417: 
4418:     const/4 p1, 0x1
4419: 
4420:     if-eqz p0, :cond_2
4421: 
4422:     iget p0, p2, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adGroupIndex:I
4423: 
4424:     invoke-virtual {p8, p0}, Landroidx/media3/common/Timeline$Period;->isServerSideInsertedAdGroup(I)Z
4425: 
4426:     move-result p0
4427: 
4428:     if-eqz p0, :cond_2
4429: 
4430:     .line 4172
4431:     iget p0, p2, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adGroupIndex:I
4432: 
4433:     iget p3, p2, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I
4434: 
4435:     invoke-virtual {p8, p0, p3}, Landroidx/media3/common/Timeline$Period;->getAdState(II)I
4436: 
4437:     move-result p0
4438: 
4439:     const/4 p3, 0x4
4440: 
4441:     if-eq p0, p3, :cond_1
4442: 
4443:     iget p0, p2, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adGroupIndex:I
4444: 
4445:     iget p2, p2, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adIndexInAdGroup:I
4446: 
4447:     .line 4174
4448:     invoke-virtual {p8, p0, p2}, Landroidx/media3/common/Timeline$Period;->getAdState(II)I
4449: 
4450:     move-result p0
4451: 
4452:     const/4 p2, 0x2
4453: 
4454:     if-eq p0, p2, :cond_1

... satırlar 4458-4477 ...
4458:     :cond_1
4459:     return v0
4460: 
4461:     .line 4178
4462:     :cond_2
4463:     invoke-virtual {p5}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->isAd()Z
4464: 
4465:     move-result p0
4466: 
4467:     if-eqz p0, :cond_3
4468: 
4469:     iget p0, p5, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adGroupIndex:I
4470: 
4471:     invoke-virtual {p8, p0}, Landroidx/media3/common/Timeline$Period;->isServerSideInsertedAdGroup(I)Z
4472: 
4473:     move-result p0
4474: 
4475:     if-eqz p0, :cond_3
4476: 
4477:     return p1

... satırlar 4479-4503 ...
4479:     :cond_3
4480:     :goto_0
4481:     return v0
4482: .end method
4483: 
4484: .method private isLoadingPossible(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
4485:     .locals 4
4486: 
4487:     if-eqz p1, :cond_0
4488: 
4489:     .line 3570
4490:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->hasLoadingError()Z
4491: 
4492:     move-result v0
4493: 
4494:     if-nez v0, :cond_0
4495: 
4496:     .line 3571
4497:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNextLoadPositionUs()J
4498: 
4499:     move-result-wide v0
4500: 
4501:     const-wide/high16 v2, -0x8000000000000000L
4502: 
4503:     cmp-long p1, v0, v2

... satırlar 4521-4547 ...
4521: 
4522:     move v1, v0
4523: 
4524:     .line 3338
4525:     :goto_0
4526:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
4527: 
4528:     array-length v2, v2
4529: 
4530:     if-ge v1, v2, :cond_1
4531: 
4532:     .line 3339
4533:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4534: 
4535:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
4536: 
4537:     move-result-object v2
4538: 
4539:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4540: 
4541:     invoke-virtual {v3, v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getReadingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
4542: 
4543:     move-result-object v3
4544: 
4545:     invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
4546: 
4547:     move-result v2

... satırlar 4563-4638 ...
4563: 
4564: .method private isRendererPrewarming(I)Z
4565:     .locals 1
4566: 
4567:     .line 3898
4568:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->hasSecondaryRenderers:Z
4569: 
4570:     if-nez v0, :cond_0
4571: 
4572:     const/4 p1, 0x0
4573: 
4574:     return p1
4575: 
4576:     .line 3901
4577:     :cond_0
4578:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
4579: 
4580:     aget-object p1, v0, p1
4581: 
4582:     invoke-virtual {p1}, Landroidx/media3/exoplayer/RendererHolder;->isPrewarming()Z
4583: 
4584:     move-result p1
4585: 
4586:     return p1
4587: .end method
4588: 
4589: .method private isRendererPrewarmingMediaPeriod(ILandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;)Z
4590:     .locals 1
4591: 
4592:     .line 2386
4593:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4594: 
4595:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPrewarmingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
4596: 
4597:     move-result-object v0
4598: 
4599:     if-eqz v0, :cond_1
4600: 
4601:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4602: 
4603:     .line 2387
4604:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPrewarmingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
4605: 
4606:     move-result-object v0
4607: 
4608:     iget-object v0, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4609: 
4610:     iget-object v0, v0, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
4611: 
4612:     invoke-virtual {v0, p2}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z
4613: 
4614:     move-result p2
4615: 
4616:     if-nez p2, :cond_0
4617: 
4618:     goto :goto_0
4619: 
4620:     .line 2390
4621:     :cond_0
4622:     iget-object p2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
4623: 
4624:     aget-object p2, p2, p1
4625: 
4626:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4627: 
4628:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPrewarmingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
4629: 
4630:     move-result-object p1
4631: 
4632:     invoke-virtual {p2, p1}, Landroidx/media3/exoplayer/RendererHolder;->isPrewarmingPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
4633: 
4634:     move-result p1
4635: 
4636:     return p1
4637: 
4638:     :cond_1

... satırlar 4640-4754 ...
4640:     const/4 p1, 0x0
4641: 
4642:     return p1
4643: .end method
4644: 
4645: .method private isSafeToAdvancePerStream(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
4646:     .locals 5
4647: 
4648:     .line 3123
4649:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
4650: 
4651:     move-result-object v0
4652: 
4653:     invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
4654: 
4655:     move-result-object v0
4656: 
4657:     check-cast v0, Landroidx/media3/exoplayer/MediaPeriodHolder;
4658: 
4659:     .line 3124
4660:     iget-object v1, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4661: 
4662:     iget-object v1, v1, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
4663: 
4664:     invoke-virtual {v1}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->isAd()Z
4665: 
4666:     move-result v1
4667: 
4668:     iget-object v2, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4669: 
4670:     iget-object v2, v2, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
4671: 
4672:     invoke-virtual {v2}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->isAd()Z
4673: 
4674:     move-result v2
4675: 
4676:     const/4 v3, 0x0
4677: 
4678:     if-eq v1, v2, :cond_0
4679: 
4680:     return v3
4681: 
4682:     .line 3129
4683:     :cond_0
4684:     new-instance v1, Landroidx/media3/common/Timeline$Window;
4685: 
4686:     invoke-direct {v1}, Landroidx/media3/common/Timeline$Window;-><init>()V
4687: 
4688:     .line 3131
4689:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4690: 
4691:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
4692: 
4693:     iget-object p1, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4694: 
4695:     iget-object p1, p1, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
4696: 
4697:     iget-object p1, p1, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
4698: 
4699:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
4700: 
4701:     .line 3132
4702:     invoke-virtual {v2, p1, v4}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
4703: 
4704:     move-result-object p1
4705: 
4706:     iget p1, p1, Landroidx/media3/common/Timeline$Period;->windowIndex:I
4707: 
4708:     .line 3133
4709:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4710: 
4711:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
4712: 
4713:     invoke-virtual {v2, p1, v1}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;
4714: 
4715:     .line 3134
4716:     invoke-virtual {v1}, Landroidx/media3/common/Timeline$Window;->isLive()Z
4717: 
4718:     move-result p1
4719: 
4720:     .line 3136
4721:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4722: 
4723:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
4724: 
4725:     iget-object v0, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4726: 
4727:     iget-object v0, v0, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
4728: 
4729:     iget-object v0, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
4730: 
4731:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
4732: 
4733:     .line 3137
4734:     invoke-virtual {v2, v0, v4}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
4735: 
4736:     move-result-object v0
4737: 
4738:     iget v0, v0, Landroidx/media3/common/Timeline$Period;->windowIndex:I
4739: 
4740:     .line 3138
4741:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4742: 
4743:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
4744: 
4745:     invoke-virtual {v2, v0, v1}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;
4746: 
4747:     .line 3139
4748:     invoke-virtual {v1}, Landroidx/media3/common/Timeline$Window;->isLive()Z
4749: 
4750:     move-result v0
4751: 
4752:     if-nez p1, :cond_1
4753: 
4754:     if-nez v0, :cond_1

... satırlar 4763-4805 ...
4763: 
4764: .method private isTimelineReady()Z
4765:     .locals 5
4766: 
4767:     .line 2581
4768:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4769: 
4770:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
4771: 
4772:     move-result-object v0
4773: 
4774:     .line 2582
4775:     iget-object v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4776: 
4777:     iget-wide v1, v1, Landroidx/media3/exoplayer/MediaPeriodInfo;->durationUs:J
4778: 
4779:     .line 2583
4780:     iget-boolean v0, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
4781: 
4782:     if-eqz v0, :cond_1
4783: 
4784:     const-wide v3, -0x7fffffffffffffffL    # -4.9E-324
4785: 
4786:     cmp-long v0, v1, v3
4787: 
4788:     if-eqz v0, :cond_0
4789: 
4790:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4791: 
4792:     iget-wide v3, v0, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
4793: 
4794:     cmp-long v0, v3, v1
4795: 
4796:     if-ltz v0, :cond_0
4797: 
4798:     .line 2586
4799:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldPlayWhenReady()Z
4800: 
4801:     move-result v0
4802: 
4803:     if-nez v0, :cond_1
4804: 
4805:     :cond_0

... satırlar 4811-4844 ...
4811:     const/4 v0, 0x0
4812: 
4813:     return v0
4814: .end method
4815: 
4816: .method private static isUsingPlaceholderPeriod(Landroidx/media3/exoplayer/PlaybackInfo;Landroidx/media3/common/Timeline$Period;)Z
4817:     .locals 2
4818: 
4819:     .line 4183
4820:     iget-object v0, p0, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
4821: 
4822:     .line 4184
4823:     iget-object p0, p0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
4824: 
4825:     .line 4185
4826:     invoke-virtual {p0}, Landroidx/media3/common/Timeline;->isEmpty()Z
4827: 
4828:     move-result v1
4829: 
4830:     if-nez v1, :cond_1
4831: 
4832:     iget-object v0, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
4833: 
4834:     invoke-virtual {p0, v0, p1}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
4835: 
4836:     move-result-object p0
4837: 
4838:     iget-boolean p0, p0, Landroidx/media3/common/Timeline$Period;->isPlaceholder:Z
4839: 
4840:     if-eqz p0, :cond_0
4841: 
4842:     goto :goto_0
4843: 
4844:     :cond_0

... satırlar 4855-5119 ...
4855: 
4856: .method private maybeContinueLoading()V
4857:     .locals 4
4858: 
4859:     .line 3512
4860:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldContinueLoading()Z
4861: 
4862:     move-result v0
4863: 
4864:     iput-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldContinueLoading:Z
4865: 
4866:     if-eqz v0, :cond_0
4867: 
4868:     .line 3514
4869:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4870: 
4871:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getLoadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
4872: 
4873:     move-result-object v0
4874: 
4875:     invoke-static {v0}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
4876: 
4877:     move-result-object v0
4878: 
4879:     check-cast v0, Landroidx/media3/exoplayer/MediaPeriodHolder;
4880: 
4881:     .line 3515
4882:     new-instance v1, Landroidx/media3/exoplayer/LoadingInfo$Builder;
4883: 
4884:     invoke-direct {v1}, Landroidx/media3/exoplayer/LoadingInfo$Builder;-><init>()V
4885: 
4886:     iget-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
4887: 
4888:     .line 3517
4889:     invoke-virtual {v0, v2, v3}, Landroidx/media3/exoplayer/MediaPeriodHolder;->toPeriodTime(J)J
4890: 
4891:     move-result-wide v2
4892: 
4893:     invoke-virtual {v1, v2, v3}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->setPlaybackPositionUs(J)Landroidx/media3/exoplayer/LoadingInfo$Builder;
4894: 
4895:     move-result-object v1
4896: 
4897:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
4898: 
4899:     .line 3518
4900:     invoke-virtual {v2}, Landroidx/media3/exoplayer/DefaultMediaClock;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;
4901: 
4902:     move-result-object v2
4903: 
4904:     iget v2, v2, Landroidx/media3/common/PlaybackParameters;->speed:F
4905: 
4906:     invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->setPlaybackSpeed(F)Landroidx/media3/exoplayer/LoadingInfo$Builder;
4907: 
4908:     move-result-object v1
4909: 
4910:     iget-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->lastRebufferRealtimeMs:J
4911: 
4912:     .line 3519
4913:     invoke-virtual {v1, v2, v3}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->setLastRebufferRealtimeMs(J)Landroidx/media3/exoplayer/LoadingInfo$Builder;
4914: 
4915:     move-result-object v1
4916: 
4917:     .line 3520
4918:     invoke-virtual {v1}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->build()Landroidx/media3/exoplayer/LoadingInfo;
4919: 
4920:     move-result-object v1
4921: 
4922:     .line 3515
4923:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->continueLoading(Landroidx/media3/exoplayer/LoadingInfo;)V
4924: 
4925:     .line 3522
4926:     :cond_0
4927:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateIsLoading()V
4928: 
4929:     return-void
4930: .end method
4931: 
4932: .method private maybeContinuePreloading()V
4933:     .locals 8
4934: 
4935:     .line 3274
4936:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4937: 
4938:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->maybeUpdatePreloadMediaPeriodHolder()V
4939: 
4940:     .line 3275
4941:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
4942: 
4943:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPreloadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
4944: 
4945:     move-result-object v0
4946: 
4947:     if-eqz v0, :cond_4
4948: 
4949:     .line 3276
4950:     iget-boolean v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepareCalled:Z
4951: 
4952:     if-eqz v1, :cond_0
4953: 
4954:     iget-boolean v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
4955: 
4956:     if-eqz v1, :cond_4
4957: 
4958:     :cond_0
4959:     iget-object v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;
4960: 
4961:     .line 3278
4962:     invoke-interface {v1}, Landroidx/media3/exoplayer/source/MediaPeriod;->isLoading()Z
4963: 
4964:     move-result v1
4965: 
4966:     if-nez v1, :cond_4
4967: 
4968:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->loadControl:Landroidx/media3/exoplayer/LoadControl;
4969: 
4970:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;
4971: 
4972:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
4973: 
4974:     iget-object v4, v1, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
4975: 
4976:     iget-object v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
4977: 
4978:     iget-object v5, v1, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
4979: 
4980:     .line 3283
4981:     iget-boolean v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
4982: 
4983:     if-eqz v1, :cond_1
4984: 
4985:     iget-object v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;
4986: 
4987:     invoke-interface {v1}, Landroidx/media3/exoplayer/source/MediaPeriod;->getBufferedPositionUs()J
4988: 
4989:     move-result-wide v6
4990: 
4991:     goto :goto_0
4992: 
4993:     :cond_1
4994:     const-wide/16 v6, 0x0
4995: 
4996:     .line 3279
4997:     :goto_0
4998:     invoke-interface/range {v2 .. v7}, Landroidx/media3/exoplayer/LoadControl;->shouldContinuePreloading(Landroidx/media3/exoplayer/analytics/PlayerId;Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;J)Z
4999: 
5000:     move-result v1
5001: 
5002:     if-nez v1, :cond_2
5003: 
5004:     goto :goto_1
5005: 
5006:     .line 3286
5007:     :cond_2
5008:     iget-boolean v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepareCalled:Z
5009: 
5010:     if-nez v1, :cond_3
5011: 
5012:     .line 3287
5013:     iget-object v1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
5014: 
5015:     iget-wide v1, v1, Landroidx/media3/exoplayer/MediaPeriodInfo;->startPositionUs:J
5016: 
5017:     invoke-virtual {v0, p0, v1, v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepare(Landroidx/media3/exoplayer/source/MediaPeriod$Callback;J)V
5018: 
5019:     return-void
5020: 
5021:     .line 3289
5022:     :cond_3
5023:     new-instance v1, Landroidx/media3/exoplayer/LoadingInfo$Builder;
5024: 
5025:     invoke-direct {v1}, Landroidx/media3/exoplayer/LoadingInfo$Builder;-><init>()V
5026: 
5027:     iget-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
5028: 
5029:     .line 3291
5030:     invoke-virtual {v0, v2, v3}, Landroidx/media3/exoplayer/MediaPeriodHolder;->toPeriodTime(J)J
5031: 
5032:     move-result-wide v2
5033: 
5034:     invoke-virtual {v1, v2, v3}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->setPlaybackPositionUs(J)Landroidx/media3/exoplayer/LoadingInfo$Builder;
5035: 
5036:     move-result-object v1
5037: 
5038:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
5039: 
5040:     .line 3292
5041:     invoke-virtual {v2}, Landroidx/media3/exoplayer/DefaultMediaClock;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;
5042: 
5043:     move-result-object v2
5044: 
5045:     iget v2, v2, Landroidx/media3/common/PlaybackParameters;->speed:F
5046: 
5047:     invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->setPlaybackSpeed(F)Landroidx/media3/exoplayer/LoadingInfo$Builder;
5048: 
5049:     move-result-object v1
5050: 
5051:     iget-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->lastRebufferRealtimeMs:J
5052: 
5053:     .line 3293
5054:     invoke-virtual {v1, v2, v3}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->setLastRebufferRealtimeMs(J)Landroidx/media3/exoplayer/LoadingInfo$Builder;
5055: 
5056:     move-result-object v1
5057: 
5058:     .line 3294
5059:     invoke-virtual {v1}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->build()Landroidx/media3/exoplayer/LoadingInfo;
5060: 
5061:     move-result-object v1
5062: 
5063:     .line 3289
5064:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->continueLoading(Landroidx/media3/exoplayer/LoadingInfo;)V
5065: 
5066:     :cond_4
5067:     :goto_1
5068:     return-void
5069: .end method
5070: 
5071: .method private maybeNotifyPlaybackInfoChanged(I)V
5072:     .locals 5
5073: 
5074:     .line 1041
5075:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
5076: 
5077:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5078: 
5079:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;->setPlaybackInfo(Landroidx/media3/exoplayer/PlaybackInfo;)V
5080: 
5081:     .line 1042
5082:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
5083: 
5084:     invoke-static {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;->access$100(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;)Z
5085: 
5086:     move-result v0
5087: 
5088:     if-eqz v0, :cond_2
5089: 
5090:     .line 1044
5091:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5092: 
5093:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
5094: 
5095:     invoke-virtual {v0}, Landroidx/media3/common/Timeline;->isEmpty()Z
5096: 
5097:     move-result v0
5098: 
5099:     if-nez v0, :cond_1
5100: 
5101:     .line 1045
5102:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5103: 
5104:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
5105: 
5106:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5107: 
5108:     iget-object v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
5109: 
5110:     iget-object v1, v1, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
5111: 
5112:     .line 1046
5113:     invoke-virtual {v0, v1}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I
5114: 
5115:     move-result v0
5116: 
5117:     const/4 v1, -0x1
5118: 
5119:     if-eq v0, v1, :cond_0

... satırlar 5126-5161 ...
5126:     const/4 v0, 0x0
5127: 
5128:     :goto_0
5129:     sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;
5130: 
5131:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5132: 
5133:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
5134: 
5135:     iget-object v2, v2, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
5136: 
5137:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5138: 
5139:     iget-object v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
5140: 
5141:     .line 1052
5142:     invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
5143: 
5144:     move-result-object v3
5145: 
5146:     invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;
5147: 
5148:     move-result-object v3
5149: 
5150:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5151: 
5152:     iget-object v4, v4, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
5153: 
5154:     .line 1053
5155:     invoke-virtual {v4}, Landroidx/media3/common/Timeline;->getWindowCount()I
5156: 
5157:     move-result v4
5158: 
5159:     invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
5160: 
5161:     move-result-object v4

... satırlar 5179-5374 ...
5179:     .line 1045
5180:     invoke-static {v0, p1}, Lcom/google/common/base/Preconditions;->checkState(ZLjava/lang/Object;)V
5181: 
5182:     .line 1056
5183:     :cond_1
5184:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdateListener:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdateListener;
5185: 
5186:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
5187: 
5188:     invoke-interface {p1, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdateListener;->onPlaybackInfoUpdate(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;)V
5189: 
5190:     .line 1057
5191:     new-instance p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
5192: 
5193:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5194: 
5195:     invoke-direct {p1, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;-><init>(Landroidx/media3/exoplayer/PlaybackInfo;)V
5196: 
5197:     iput-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
5198: 
5199:     :cond_2
5200:     return-void
5201: .end method
5202: 
5203: .method private maybePrewarmRenderer(I)V
5204:     .locals 7
5205:     .annotation system Ldalvik/annotation/Throws;
5206:         value = {
5207:             Landroidx/media3/exoplayer/ExoPlaybackException;
5208:         }
5209:     .end annotation
5210: 
5211:     .line 2895
5212:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
5213: 
5214:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPrewarmingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
5215: 
5216:     move-result-object v2
5217: 
5218:     if-nez v2, :cond_0
5219: 
5220:     goto :goto_0
5221: 
5222:     .line 2899
5223:     :cond_0
5224:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
5225: 
5226:     move-result-object v0
5227: 
5228:     .line 2900
5229:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z
5230: 
5231:     move-result v0
5232: 
5233:     if-eqz v0, :cond_1
5234: 
5235:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
5236: 
5237:     aget-object v0, v0, p1
5238: 
5239:     .line 2901
5240:     invoke-virtual {v0}, Landroidx/media3/exoplayer/RendererHolder;->hasSecondary()Z
5241: 
5242:     move-result v0
5243: 
5244:     if-eqz v0, :cond_1
5245: 
5246:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
5247: 
5248:     aget-object v0, v0, p1
5249: 
5250:     .line 2902
5251:     invoke-virtual {v0}, Landroidx/media3/exoplayer/RendererHolder;->isPrewarming()Z
5252: 
5253:     move-result v0
5254: 
5255:     if-nez v0, :cond_1
5256: 
5257:     .line 2903
5258:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
5259: 
5260:     aget-object v0, v0, p1
5261: 
5262:     invoke-virtual {v0}, Landroidx/media3/exoplayer/RendererHolder;->startPrewarming()V
5263: 
5264:     const/4 v4, 0x0
5265: 
5266:     .line 2908
5267:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
5268: 
5269:     move-result-wide v5
5270: 
5271:     move-object v1, p0
5272: 
5273:     move v3, p1
5274: 
5275:     .line 2904
5276:     invoke-direct/range {v1 .. v6}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enableRenderer(Landroidx/media3/exoplayer/MediaPeriodHolder;IZJ)V
5277: 
5278:     :cond_1
5279:     :goto_0
5280:     return-void
5281: .end method
5282: 
5283: .method private maybePrewarmRenderers()V
5284:     .locals 8
5285:     .annotation system Ldalvik/annotation/Throws;
5286:         value = {
5287:             Landroidx/media3/exoplayer/ExoPlaybackException;
5288:         }
5289:     .end annotation
5290: 
5291:     .line 2864
5292:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
5293: 
5294:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestPrewarmingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
5295: 
5296:     move-result-object v2
5297: 
5298:     if-nez v2, :cond_0
5299: 
5300:     move-object v1, p0
5301: 
5302:     goto :goto_2
5303: 
5304:     .line 2868
5305:     :cond_0
5306:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
5307: 
5308:     move-result-object v0
5309: 
5310:     const/4 v7, 0x0
5311: 
5312:     move v3, v7
5313: 
5314:     .line 2869
5315:     :goto_0
5316:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
5317: 
5318:     array-length v1, v1
5319: 
5320:     if-ge v3, v1, :cond_2
5321: 
5322:     .line 2870
5323:     invoke-virtual {v0, v3}, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z
5324: 
5325:     move-result v1
5326: 
5327:     if-eqz v1, :cond_1
5328: 
5329:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
5330: 
5331:     aget-object v1, v1, v3
5332: 
5333:     .line 2871
5334:     invoke-virtual {v1}, Landroidx/media3/exoplayer/RendererHolder;->hasSecondary()Z
5335: 
5336:     move-result v1
5337: 
5338:     if-eqz v1, :cond_1
5339: 
5340:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
5341: 
5342:     aget-object v1, v1, v3
5343: 
5344:     .line 2872
5345:     invoke-virtual {v1}, Landroidx/media3/exoplayer/RendererHolder;->isPrewarming()Z
5346: 
5347:     move-result v1
5348: 
5349:     if-nez v1, :cond_1
5350: 
5351:     .line 2873
5352:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
5353: 
5354:     aget-object v1, v1, v3
5355: 
5356:     invoke-virtual {v1}, Landroidx/media3/exoplayer/RendererHolder;->startPrewarming()V
5357: 
5358:     const/4 v4, 0x0
5359: 
5360:     .line 2878
5361:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
5362: 
5363:     move-result-wide v5
5364: 
5365:     move-object v1, p0
5366: 
5367:     .line 2874
5368:     invoke-direct/range {v1 .. v6}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enableRenderer(Landroidx/media3/exoplayer/MediaPeriodHolder;IZJ)V
5369: 
5370:     goto :goto_1
5371: 
5372:     :cond_1
5373:     move-object v1, p0
5374: 

... satırlar 5379-5456 ...
5379: 
5380:     :cond_2
5381:     move-object v1, p0
5382: 
5383:     .line 2882
5384:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->areRenderersPrewarming()Z
5385: 
5386:     move-result v0
5387: 
5388:     if-eqz v0, :cond_3
5389: 
5390:     .line 2883
5391:     iget-object v0, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;
5392: 
5393:     invoke-interface {v0}, Landroidx/media3/exoplayer/source/MediaPeriod;->readDiscontinuity()J
5394: 
5395:     move-result-wide v3
5396: 
5397:     iput-wide v3, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->prewarmingMediaPeriodDiscontinuity:J
5398: 
5399:     .line 2884
5400:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->isFullyBuffered()Z
5401: 
5402:     move-result v0
5403: 
5404:     if-nez v0, :cond_3
5405: 
5406:     .line 2887
5407:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
5408: 
5409:     invoke-virtual {v0, v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->removeAfter(Landroidx/media3/exoplayer/MediaPeriodHolder;)I
5410: 
5411:     .line 2888
5412:     invoke-direct {p0, v7}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V
5413: 
5414:     .line 2889
5415:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeContinueLoading()V
5416: 
5417:     :cond_3
5418:     :goto_2
5419:     return-void
5420: .end method
5421: 
5422: .method private maybeThrowRendererStreamError(I)V
5423:     .locals 5
5424:     .annotation system Ldalvik/annotation/Throws;
5425:         value = {
5426:             Ljava/io/IOException;,
5427:             Landroidx/media3/exoplayer/ExoPlaybackException;
5428:         }
5429:     .end annotation
5430: 
5431:     .line 3847
5432:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
5433: 
5434:     aget-object v0, v0, p1
5435: 
5436:     .line 3849
5437:     :try_start_0
5438:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
5439: 
5440:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
5441: 
5442:     move-result-object v1
5443: 
5444:     invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
5445: 
5446:     move-result-object v1
5447: 
5448:     check-cast v1, Landroidx/media3/exoplayer/MediaPeriodHolder;
5449: 
5450:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/RendererHolder;->maybeThrowStreamError(Landroidx/media3/exoplayer/MediaPeriodHolder;)V
5451:     :try_end_0
5452:     .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
5453:     .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
5454: 
5455:     return-void
5456: 

... satırlar 5462-5473 ...
5462:     :catch_1
5463:     move-exception v1
5464: 
5465:     .line 3851
5466:     :goto_0
5467:     invoke-virtual {v0}, Landroidx/media3/exoplayer/RendererHolder;->getTrackType()I
5468: 
5469:     move-result v0
5470: 
5471:     const/4 v2, 0x3
5472: 
5473:     if-eq v0, v2, :cond_1

... satırlar 5483-5689 ...
5483:     throw v1
5484: 
5485:     .line 3854
5486:     :cond_1
5487:     :goto_1
5488:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
5489: 
5490:     .line 3855
5491:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
5492: 
5493:     move-result-object v0
5494: 
5495:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
5496: 
5497:     move-result-object v0
5498: 
5499:     .line 3856
5500:     new-instance v2, Ljava/lang/StringBuilder;
5501: 
5502:     const-string v3, "Disabling track due to error: "
5503: 
5504:     invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
5505: 
5506:     iget-object v3, v0, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
5507: 
5508:     aget-object v3, v3, p1
5509: 
5510:     .line 3860
5511:     invoke-interface {v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectedFormat()Landroidx/media3/common/Format;
5512: 
5513:     move-result-object v3
5514: 
5515:     .line 3859
5516:     invoke-static {v3}, Landroidx/media3/common/Format;->toLogString(Landroidx/media3/common/Format;)Ljava/lang/String;
5517: 
5518:     move-result-object v3
5519: 
5520:     invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
5521: 
5522:     invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
5523: 
5524:     move-result-object v2
5525: 
5526:     .line 3856
5527:     const-string v3, "ExoPlayerImplInternal"
5528: 
5529:     invoke-static {v3, v2, v1}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
5530: 
5531:     .line 3863
5532:     new-instance v1, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
5533: 
5534:     iget-object v2, v0, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->rendererConfigurations:[Landroidx/media3/exoplayer/RendererConfiguration;
5535: 
5536:     .line 3865
5537:     invoke-virtual {v2}, [Landroidx/media3/exoplayer/RendererConfiguration;->clone()Ljava/lang/Object;
5538: 
5539:     move-result-object v2
5540: 
5541:     check-cast v2, [Landroidx/media3/exoplayer/RendererConfiguration;
5542: 
5543:     iget-object v3, v0, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
5544: 
5545:     .line 3866
5546:     invoke-virtual {v3}, [Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->clone()Ljava/lang/Object;
5547: 
5548:     move-result-object v3
5549: 
5550:     check-cast v3, [Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
5551: 
5552:     iget-object v4, v0, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->tracks:Landroidx/media3/common/Tracks;
5553: 
5554:     iget-object v0, v0, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->info:Ljava/lang/Object;
5555: 
5556:     invoke-direct {v1, v2, v3, v4, v0}, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;-><init>([Landroidx/media3/exoplayer/RendererConfiguration;[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;Landroidx/media3/common/Tracks;Ljava/lang/Object;)V
5557: 
5558:     .line 3869
5559:     iget-object v0, v1, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->rendererConfigurations:[Landroidx/media3/exoplayer/RendererConfiguration;
5560: 
5561:     const/4 v2, 0x0
5562: 
5563:     aput-object v2, v0, p1
5564: 
5565:     .line 3870
5566:     iget-object v0, v1, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
5567: 
5568:     aput-object v2, v0, p1
5569: 
5570:     .line 3871
5571:     invoke-direct {p0, p1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->disableRenderer(I)V
5572: 
5573:     .line 3872
5574:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
5575: 
5576:     .line 3873
5577:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
5578: 
5579:     move-result-object p1
5580: 
5581:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5582: 
5583:     iget-wide v2, v0, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
5584: 
5585:     const/4 v0, 0x0
5586: 
5587:     .line 3874
5588:     invoke-virtual {p1, v1, v2, v3, v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->applyTrackSelection(Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;JZ)J
5589: 
5590:     return-void
5591: .end method
5592: 
5593: .method private maybeTriggerOnRendererReadyChanged(IZ)V
5594:     .locals 2
5595: 
5596:     .line 1603
5597:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererReportedReady:[Z
5598: 
5599:     aget-boolean v1, v0, p1
5600: 
5601:     if-eq v1, p2, :cond_0
5602: 
5603:     .line 1604
5604:     aput-boolean p2, v0, p1
5605: 
5606:     .line 1605
5607:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->applicationLooperHandler:Landroidx/media3/common/util/HandlerWrapper;
5608: 
5609:     new-instance v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$$ExternalSyntheticLambda1;
5610: 
5611:     invoke-direct {v1, p0, p1, p2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/exoplayer/ExoPlayerImplInternal;IZ)V
5612: 
5613:     invoke-interface {v0, v1}, Landroidx/media3/common/util/HandlerWrapper;->post(Ljava/lang/Runnable;)Z
5614: 
5615:     :cond_0
5616:     return-void
5617: .end method
5618: 
5619: .method private maybeTriggerPendingMessages(JJ)V
5620:     .locals 7
5621:     .annotation system Ldalvik/annotation/Throws;
5622:         value = {
5623:             Landroidx/media3/exoplayer/ExoPlaybackException;
5624:         }
5625:     .end annotation
5626: 
5627:     .line 2296
5628:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5629: 
5630:     invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z
5631: 
5632:     move-result v0
5633: 
5634:     if-nez v0, :cond_f
5635: 
5636:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5637: 
5638:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
5639: 
5640:     invoke-virtual {v0}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->isAd()Z
5641: 
5642:     move-result v0
5643: 
5644:     if-eqz v0, :cond_0
5645: 
5646:     goto/16 :goto_6
5647: 
5648:     .line 2301
5649:     :cond_0
5650:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->deliverPendingMessageAtStartPositionRequired:Z
5651: 
5652:     if-eqz v0, :cond_1
5653: 
5654:     const-wide/16 v0, 0x1
5655: 
5656:     sub-long/2addr p1, v0
5657: 
5658:     const/4 v0, 0x0
5659: 
5660:     .line 2303
5661:     iput-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->deliverPendingMessageAtStartPositionRequired:Z
5662: 
5663:     .line 2307
5664:     :cond_1
5665:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5666: 
5667:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
5668: 
5669:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5670: 
5671:     iget-object v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
5672: 
5673:     iget-object v1, v1, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
5674: 
5675:     .line 2308
5676:     invoke-virtual {v0, v1}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I
5677: 
5678:     move-result v0
5679: 
5680:     .line 2309
5681:     iget v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->nextPendingMessageIndexHint:I
5682: 
5683:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5684: 
5685:     invoke-virtual {v2}, Ljava/util/ArrayList;->size()I
5686: 
5687:     move-result v2
5688: 
5689:     invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

... satırlar 5693-5751 ...
5693:     const/4 v2, 0x0
5694: 
5695:     if-lez v1, :cond_2
5696: 
5697:     .line 2311
5698:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5699: 
5700:     add-int/lit8 v4, v1, -0x1
5701: 
5702:     invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
5703: 
5704:     move-result-object v3
5705: 
5706:     check-cast v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;
5707: 
5708:     goto :goto_0
5709: 
5710:     :cond_2
5711:     move-object v3, v2
5712: 
5713:     :goto_0
5714:     if-eqz v3, :cond_5
5715: 
5716:     .line 2312
5717:     iget v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I
5718: 
5719:     if-gt v4, v0, :cond_3
5720: 
5721:     iget v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I
5722: 
5723:     if-ne v4, v0, :cond_5
5724: 
5725:     iget-wide v3, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J
5726: 
5727:     cmp-long v3, v3, p1
5728: 
5729:     if-lez v3, :cond_5
5730: 
5731:     :cond_3
5732:     add-int/lit8 v3, v1, -0x1
5733: 
5734:     if-lez v3, :cond_4
5735: 
5736:     .line 2318
5737:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5738: 
5739:     add-int/lit8 v1, v1, -0x2
5740: 
5741:     invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
5742: 
5743:     move-result-object v1
5744: 
5745:     check-cast v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;
5746: 
5747:     goto :goto_1
5748: 
5749:     :cond_4
5750:     move-object v1, v2
5751: 

... satırlar 5758-5880 ...
5758: 
5759:     goto :goto_0
5760: 
5761:     .line 2321
5762:     :cond_5
5763:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5764: 
5765:     invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
5766: 
5767:     move-result v3
5768: 
5769:     if-ge v1, v3, :cond_6
5770: 
5771:     .line 2322
5772:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5773: 
5774:     invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
5775: 
5776:     move-result-object v3
5777: 
5778:     check-cast v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;
5779: 
5780:     goto :goto_2
5781: 
5782:     :cond_6
5783:     move-object v3, v2
5784: 
5785:     :goto_2
5786:     if-eqz v3, :cond_8
5787: 
5788:     .line 2324
5789:     iget-object v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;
5790: 
5791:     if-eqz v4, :cond_8
5792: 
5793:     iget v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I
5794: 
5795:     if-lt v4, v0, :cond_7
5796: 
5797:     iget v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I
5798: 
5799:     if-ne v4, v0, :cond_8
5800: 
5801:     iget-wide v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J
5802: 
5803:     cmp-long v4, v4, p1
5804: 
5805:     if-gtz v4, :cond_8
5806: 
5807:     :cond_7
5808:     add-int/lit8 v1, v1, 0x1
5809: 
5810:     .line 2331
5811:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5812: 
5813:     invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
5814: 
5815:     move-result v3
5816: 
5817:     if-ge v1, v3, :cond_6
5818: 
5819:     .line 2332
5820:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5821: 
5822:     invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
5823: 
5824:     move-result-object v3
5825: 
5826:     check-cast v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;
5827: 
5828:     goto :goto_2
5829: 
5830:     :cond_8
5831:     :goto_3
5832:     if-eqz v3, :cond_e
5833: 
5834:     .line 2336
5835:     iget-object v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;
5836: 
5837:     if-eqz v4, :cond_e
5838: 
5839:     iget v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I
5840: 
5841:     if-ne v4, v0, :cond_e
5842: 
5843:     iget-wide v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J
5844: 
5845:     cmp-long v4, v4, p1
5846: 
5847:     if-lez v4, :cond_e
5848: 
5849:     iget-wide v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J
5850: 
5851:     cmp-long v4, v4, p3
5852: 
5853:     if-gtz v4, :cond_e
5854: 
5855:     .line 2342
5856:     :try_start_0
5857:     iget-object v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
5858: 
5859:     invoke-direct {p0, v4}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->sendMessageToTarget(Landroidx/media3/exoplayer/PlayerMessage;)V
5860:     :try_end_0
5861:     .catchall {:try_start_0 .. :try_end_0} :catchall_0
5862: 
5863:     .line 2344
5864:     iget-object v4, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
5865: 
5866:     invoke-virtual {v4}, Landroidx/media3/exoplayer/PlayerMessage;->getDeleteAfterDelivery()Z
5867: 
5868:     move-result v4
5869: 
5870:     if-nez v4, :cond_a
5871: 
5872:     iget-object v3, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
5873: 
5874:     invoke-virtual {v3}, Landroidx/media3/exoplayer/PlayerMessage;->isCanceled()Z
5875: 
5876:     move-result v3
5877: 
5878:     if-eqz v3, :cond_9
5879: 
5880:     goto :goto_4

... satırlar 5885-5917 ...
5885:     goto :goto_5
5886: 
5887:     .line 2345
5888:     :cond_a
5889:     :goto_4
5890:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5891: 
5892:     invoke-virtual {v3, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
5893: 
5894:     .line 2351
5895:     :goto_5
5896:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5897: 
5898:     invoke-virtual {v3}, Ljava/util/ArrayList;->size()I
5899: 
5900:     move-result v3
5901: 
5902:     if-ge v1, v3, :cond_b
5903: 
5904:     .line 2352
5905:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5906: 
5907:     invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
5908: 
5909:     move-result-object v3
5910: 
5911:     check-cast v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;
5912: 
5913:     goto :goto_3
5914: 
5915:     :cond_b
5916:     move-object v3, v2
5917: 

... satırlar 5919-6168 ...
5919: 
5920:     :catchall_0
5921:     move-exception p1
5922: 
5923:     .line 2344
5924:     iget-object p2, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
5925: 
5926:     invoke-virtual {p2}, Landroidx/media3/exoplayer/PlayerMessage;->getDeleteAfterDelivery()Z
5927: 
5928:     move-result p2
5929: 
5930:     if-nez p2, :cond_c
5931: 
5932:     iget-object p2, v3, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
5933: 
5934:     invoke-virtual {p2}, Landroidx/media3/exoplayer/PlayerMessage;->isCanceled()Z
5935: 
5936:     move-result p2
5937: 
5938:     if-eqz p2, :cond_d
5939: 
5940:     .line 2345
5941:     :cond_c
5942:     iget-object p2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
5943: 
5944:     invoke-virtual {p2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
5945: 
5946:     .line 2349
5947:     :cond_d
5948:     throw p1
5949: 
5950:     .line 2355
5951:     :cond_e
5952:     iput v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->nextPendingMessageIndexHint:I
5953: 
5954:     :cond_f
5955:     :goto_6
5956:     return-void
5957: .end method
5958: 
5959: .method private maybeUpdateLoadingPeriod()Z
5960:     .locals 6
5961:     .annotation system Ldalvik/annotation/Throws;
5962:         value = {
5963:             Landroidx/media3/exoplayer/ExoPlaybackException;
5964:         }
5965:     .end annotation
5966: 
5967:     .line 2771
5968:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
5969: 
5970:     iget-wide v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
5971: 
5972:     invoke-virtual {v0, v1, v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->reevaluateBuffer(J)V
5973: 
5974:     .line 2772
5975:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
5976: 
5977:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->shouldLoadNextMediaPeriod()Z
5978: 
5979:     move-result v0
5980: 
5981:     const/4 v1, 0x0
5982: 
5983:     if-eqz v0, :cond_3
5984: 
5985:     .line 2774
5986:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
5987: 
5988:     iget-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
5989: 
5990:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
5991: 
5992:     invoke-virtual {v0, v2, v3, v4}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getNextMediaPeriodInfo(JLandroidx/media3/exoplayer/PlaybackInfo;)Landroidx/media3/exoplayer/MediaPeriodInfo;
5993: 
5994:     move-result-object v0
5995: 
5996:     if-eqz v0, :cond_3
5997: 
5998:     .line 2776
5999:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6000: 
6001:     invoke-virtual {v2, v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->enqueueNextMediaPeriodHolder(Landroidx/media3/exoplayer/MediaPeriodInfo;)Landroidx/media3/exoplayer/MediaPeriodHolder;
6002: 
6003:     move-result-object v2
6004: 
6005:     .line 2777
6006:     iget-boolean v3, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepareCalled:Z
6007: 
6008:     if-nez v3, :cond_0
6009: 
6010:     .line 2778
6011:     iget-wide v3, v0, Landroidx/media3/exoplayer/MediaPeriodInfo;->startPositionUs:J
6012: 
6013:     invoke-virtual {v2, p0, v3, v4}, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepare(Landroidx/media3/exoplayer/source/MediaPeriod$Callback;J)V
6014: 
6015:     goto :goto_0
6016: 
6017:     .line 2779
6018:     :cond_0
6019:     iget-boolean v3, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
6020: 
6021:     if-eqz v3, :cond_1
6022: 
6023:     .line 2780
6024:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
6025: 
6026:     const/16 v4, 0x8
6027: 
6028:     iget-object v5, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;
6029: 
6030:     invoke-interface {v3, v4, v5}, Landroidx/media3/common/util/HandlerWrapper;->obtainMessage(ILjava/lang/Object;)Landroidx/media3/common/util/HandlerWrapper$Message;
6031: 
6032:     move-result-object v3
6033: 
6034:     invoke-interface {v3}, Landroidx/media3/common/util/HandlerWrapper$Message;->sendToTarget()V
6035: 
6036:     .line 2782
6037:     :cond_1
6038:     :goto_0
6039:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6040: 
6041:     invoke-virtual {v3}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6042: 
6043:     move-result-object v3
6044: 
6045:     const/4 v4, 0x1
6046: 
6047:     if-ne v3, v2, :cond_2
6048: 
6049:     .line 2783
6050:     iget-wide v2, v0, Landroidx/media3/exoplayer/MediaPeriodInfo;->startPositionUs:J
6051: 
6052:     invoke-direct {p0, v2, v3, v4}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetRendererPosition(JZ)V
6053: 
6054:     .line 2785
6055:     :cond_2
6056:     invoke-direct {p0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V
6057: 
6058:     move v1, v4
6059: 
6060:     .line 2789
6061:     :cond_3
6062:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldContinueLoading:Z
6063: 
6064:     if-eqz v0, :cond_4
6065: 
6066:     .line 2792
6067:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6068: 
6069:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getLoadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6070: 
6071:     move-result-object v0
6072: 
6073:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isLoadingPossible(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
6074: 
6075:     move-result v0
6076: 
6077:     iput-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldContinueLoading:Z
6078: 
6079:     .line 2793
6080:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateIsLoading()V
6081: 
6082:     return v1
6083: 
6084:     .line 2795
6085:     :cond_4
6086:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeContinueLoading()V
6087: 
6088:     return v1
6089: .end method
6090: 
6091: .method private maybeUpdateOffloadScheduling()V
6092:     .locals 6
6093: 
6094:     .line 3349
6095:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isReadingAhead()Z
6096: 
6097:     move-result v0
6098: 
6099:     if-eqz v0, :cond_0
6100: 
6101:     goto :goto_2
6102: 
6103:     .line 3353
6104:     :cond_0
6105:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6106: 
6107:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6108: 
6109:     move-result-object v0
6110: 
6111:     if-eqz v0, :cond_5
6112: 
6113:     .line 3355
6114:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
6115: 
6116:     move-result-object v0
6117: 
6118:     const/4 v1, 0x0
6119: 
6120:     move v2, v1
6121: 
6122:     move v3, v2
6123: 
6124:     .line 3358
6125:     :goto_0
6126:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
6127: 
6128:     array-length v4, v4
6129: 
6130:     const/4 v5, 0x1
6131: 
6132:     if-ge v2, v4, :cond_3
6133: 
6134:     .line 3359
6135:     invoke-virtual {v0, v2}, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z
6136: 
6137:     move-result v4
6138: 
6139:     if-eqz v4, :cond_2
6140: 
6141:     .line 3360
6142:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
6143: 
6144:     aget-object v4, v4, v2
6145: 
6146:     invoke-virtual {v4}, Landroidx/media3/exoplayer/RendererHolder;->getTrackType()I
6147: 
6148:     move-result v4
6149: 
6150:     if-eq v4, v5, :cond_1
6151: 
6152:     move v0, v1
6153: 
6154:     goto :goto_1
6155: 
6156:     .line 3364
6157:     :cond_1
6158:     iget-object v4, v0, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->rendererConfigurations:[Landroidx/media3/exoplayer/RendererConfiguration;
6159: 
6160:     aget-object v4, v4, v2
6161: 
6162:     iget v4, v4, Landroidx/media3/exoplayer/RendererConfiguration;->offloadModePreferred:I
6163: 
6164:     if-eqz v4, :cond_2
6165: 
6166:     move v3, v5
6167: 
6168:     :cond_2

... satırlar 6180-6290 ...
6180: 
6181:     move v1, v5
6182: 
6183:     .line 3370
6184:     :cond_4
6185:     invoke-direct {p0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setOffloadSchedulingEnabled(Z)V
6186: 
6187:     :cond_5
6188:     :goto_2
6189:     return-void
6190: .end method
6191: 
6192: .method private maybeUpdatePlayingPeriod()V
6193:     .locals 15
6194:     .annotation system Ldalvik/annotation/Throws;
6195:         value = {
6196:             Landroidx/media3/exoplayer/ExoPlaybackException;
6197:         }
6198:     .end annotation
6199: 
6200:     const/4 v0, 0x0
6201: 
6202:     move v1, v0
6203: 
6204:     .line 3300
6205:     :goto_0
6206:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldAdvancePlayingPeriod()Z
6207: 
6208:     move-result v2
6209: 
6210:     if-eqz v2, :cond_5
6211: 
6212:     const/4 v2, -0x1
6213: 
6214:     if-eqz v1, :cond_0
6215: 
6216:     .line 3303
6217:     invoke-direct {p0, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeNotifyPlaybackInfoChanged(I)V
6218: 
6219:     .line 3305
6220:     :cond_0
6221:     iput-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isPrewarmingDisabledUntilNextTransition:Z
6222: 
6223:     .line 3306
6224:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6225: 
6226:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->advancePlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6227: 
6228:     move-result-object v1
6229: 
6230:     invoke-static {v1}, Lcom/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
6231: 
6232:     move-result-object v1
6233: 
6234:     check-cast v1, Landroidx/media3/exoplayer/MediaPeriodHolder;
6235: 
6236:     .line 3307
6237:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6238: 
6239:     iget-object v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
6240: 
6241:     iget-object v3, v3, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
6242: 
6243:     iget-object v4, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
6244: 
6245:     iget-object v4, v4, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
6246: 
6247:     iget-object v4, v4, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
6248: 
6249:     .line 3308
6250:     invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
6251: 
6252:     move-result v3
6253: 
6254:     const/4 v4, 0x1
6255: 
6256:     if-eqz v3, :cond_1
6257: 
6258:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6259: 
6260:     iget-object v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
6261: 
6262:     iget v3, v3, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adGroupIndex:I
6263: 
6264:     if-ne v3, v2, :cond_1
6265: 
6266:     iget-object v3, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
6267: 
6268:     iget-object v3, v3, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
6269: 
6270:     iget v3, v3, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adGroupIndex:I
6271: 
6272:     if-ne v3, v2, :cond_1
6273: 
6274:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6275: 
6276:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
6277: 
6278:     iget v2, v2, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->nextAdGroupIndex:I
6279: 
6280:     iget-object v3, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
6281: 
6282:     iget-object v3, v3, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
6283: 
6284:     iget v3, v3, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->nextAdGroupIndex:I
6285: 
6286:     if-eq v2, v3, :cond_1
6287: 
6288:     move v2, v4
6289: 
6290:     goto :goto_1

... satırlar 6292-6395 ...
6292:     :cond_1
6293:     move v2, v0
6294: 
6295:     .line 3313
6296:     :goto_1
6297:     iget-object v3, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
6298: 
6299:     iget-object v6, v3, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
6300: 
6301:     iget-object v3, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
6302: 
6303:     iget-wide v7, v3, Landroidx/media3/exoplayer/MediaPeriodInfo;->startPositionUs:J
6304: 
6305:     iget-object v3, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
6306: 
6307:     iget-wide v9, v3, Landroidx/media3/exoplayer/MediaPeriodInfo;->requestedContentPositionUs:J
6308: 
6309:     iget-object v3, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
6310: 
6311:     iget-wide v11, v3, Landroidx/media3/exoplayer/MediaPeriodInfo;->startPositionUs:J
6312: 
6313:     xor-int/lit8 v13, v2, 0x1
6314: 
6315:     const/4 v14, 0x0
6316: 
6317:     move-object v5, p0
6318: 
6319:     .line 3314
6320:     invoke-direct/range {v5 .. v14}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handlePositionDiscontinuity(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JJJZI)Landroidx/media3/exoplayer/PlaybackInfo;
6321: 
6322:     move-result-object v2
6323: 
6324:     iput-object v2, v5, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6325: 
6326:     .line 3321
6327:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetPendingPauseAtEndOfPeriod()V
6328: 
6329:     .line 3322
6330:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePlaybackPositions()V
6331: 
6332:     move v2, v0
6333: 
6334:     .line 3323
6335:     :goto_2
6336:     iget-object v3, v5, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
6337: 
6338:     array-length v3, v3
6339: 
6340:     if-ge v2, v3, :cond_3
6341: 
6342:     .line 3324
6343:     invoke-direct {p0, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isRendererPrewarming(I)Z
6344: 
6345:     move-result v3
6346: 
6347:     if-eqz v3, :cond_2
6348: 
6349:     iget-object v3, v5, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6350: 
6351:     .line 3325
6352:     invoke-virtual {v3, v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPrewarmingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
6353: 
6354:     move-result-object v3
6355: 
6356:     invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
6357: 
6358:     move-result v3
6359: 
6360:     if-eqz v3, :cond_2
6361: 
6362:     .line 3326
6363:     iget-object v3, v5, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
6364: 
6365:     aget-object v3, v3, v2
6366: 
6367:     invoke-virtual {v3}, Landroidx/media3/exoplayer/RendererHolder;->maybeHandlePrewarmingTransition()V
6368: 
6369:     :cond_2
6370:     add-int/lit8 v2, v2, 0x1
6371: 
6372:     goto :goto_2
6373: 
6374:     .line 3329
6375:     :cond_3
6376:     iget-object v1, v5, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6377: 
6378:     iget v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
6379: 
6380:     const/4 v2, 0x3
6381: 
6382:     if-ne v1, v2, :cond_4
6383: 
6384:     .line 3330
6385:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->startRenderers()V
6386: 
6387:     .line 3332
6388:     :cond_4
6389:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->allowRenderersToRenderStartOfStreams()V
6390: 
6391:     move v1, v4
6392: 
6393:     goto/16 :goto_0
6394: 
6395:     :cond_5

... satırlar 6400-6413 ...
6400: 
6401: .method private maybeUpdatePreloadPeriods(Z)V
6402:     .locals 4
6403: 
6404:     .line 3260
6405:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->preloadConfiguration:Landroidx/media3/exoplayer/ExoPlayer$PreloadConfiguration;
6406: 
6407:     iget-wide v0, v0, Landroidx/media3/exoplayer/ExoPlayer$PreloadConfiguration;->targetPreloadDurationUs:J
6408: 
6409:     const-wide v2, -0x7fffffffffffffffL    # -4.9E-324
6410: 
6411:     cmp-long v0, v0, v2
6412: 
6413:     if-nez v0, :cond_0

... satırlar 6416-6542 ...
6416: 
6417:     :cond_0
6418:     if-nez p1, :cond_1
6419: 
6420:     .line 3264
6421:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6422: 
6423:     iget-object p1, p1, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
6424: 
6425:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->lastPreloadPoolInvalidationTimeline:Landroidx/media3/common/Timeline;
6426: 
6427:     .line 3265
6428:     invoke-virtual {p1, v0}, Landroidx/media3/common/Timeline;->equals(Ljava/lang/Object;)Z
6429: 
6430:     move-result p1
6431: 
6432:     if-nez p1, :cond_2
6433: 
6434:     .line 3267
6435:     :cond_1
6436:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6437: 
6438:     iget-object p1, p1, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
6439: 
6440:     iput-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->lastPreloadPoolInvalidationTimeline:Landroidx/media3/common/Timeline;
6441: 
6442:     .line 3268
6443:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6444: 
6445:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6446: 
6447:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
6448: 
6449:     invoke-virtual {p1, v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->invalidatePreloadPool(Landroidx/media3/common/Timeline;)V
6450: 
6451:     .line 3270
6452:     :cond_2
6453:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeContinuePreloading()V
6454: 
6455:     return-void
6456: .end method
6457: 
6458: .method private maybeUpdatePrewarmingPeriod()V
6459:     .locals 4
6460:     .annotation system Ldalvik/annotation/Throws;
6461:         value = {
6462:             Landroidx/media3/exoplayer/ExoPlaybackException;
6463:         }
6464:     .end annotation
6465: 
6466:     .line 2816
6467:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingPauseAtEndOfPeriod:Z
6468: 
6469:     if-nez v0, :cond_3
6470: 
6471:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->hasSecondaryRenderers:Z
6472: 
6473:     if-eqz v0, :cond_3
6474: 
6475:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isPrewarmingDisabledUntilNextTransition:Z
6476: 
6477:     if-nez v0, :cond_3
6478: 
6479:     .line 2819
6480:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->areRenderersPrewarming()Z
6481: 
6482:     move-result v0
6483: 
6484:     if-eqz v0, :cond_0
6485: 
6486:     goto :goto_0
6487: 
6488:     .line 2822
6489:     :cond_0
6490:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6491: 
6492:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestPrewarmingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6493: 
6494:     move-result-object v0
6495: 
6496:     if-eqz v0, :cond_3
6497: 
6498:     .line 2823
6499:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6500: 
6501:     .line 2824
6502:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6503: 
6504:     move-result-object v1
6505: 
6506:     invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
6507: 
6508:     move-result v1
6509: 
6510:     if-eqz v1, :cond_3
6511: 
6512:     .line 2825
6513:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6514: 
6515:     move-result-object v1
6516: 
6517:     if-eqz v1, :cond_3
6518: 
6519:     .line 2826
6520:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6521: 
6522:     move-result-object v1
6523: 
6524:     iget-boolean v1, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
6525: 
6526:     if-nez v1, :cond_1
6527: 
6528:     goto :goto_0
6529: 
6530:     .line 2831
6531:     :cond_1
6532:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6533: 
6534:     move-result-object v0
6535: 
6536:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getDurationToMediaPeriodUs(Landroidx/media3/exoplayer/MediaPeriodHolder;)J
6537: 
6538:     move-result-wide v0
6539: 
6540:     const-wide/32 v2, 0x989680
6541: 
6542:     cmp-long v0, v0, v2

... satırlar 6545-6637 ...
6545: 
6546:     goto :goto_0
6547: 
6548:     .line 2836
6549:     :cond_2
6550:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6551: 
6552:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->advancePrewarmingPeriod()V
6553: 
6554:     .line 2837
6555:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybePrewarmRenderers()V
6556: 
6557:     :cond_3
6558:     :goto_0
6559:     return-void
6560: .end method
6561: 
6562: .method private maybeUpdatePrewarmingPeriod(I)V
6563:     .locals 4
6564:     .annotation system Ldalvik/annotation/Throws;
6565:         value = {
6566:             Landroidx/media3/exoplayer/ExoPlaybackException;
6567:         }
6568:     .end annotation
6569: 
6570:     .line 2842
6571:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
6572: 
6573:     aget-object v0, v0, p1
6574: 
6575:     invoke-virtual {v0}, Landroidx/media3/exoplayer/RendererHolder;->isPrewarming()Z
6576: 
6577:     move-result v0
6578: 
6579:     if-eqz v0, :cond_0
6580: 
6581:     goto :goto_0
6582: 
6583:     .line 2845
6584:     :cond_0
6585:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6586: 
6587:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPrewarmingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
6588: 
6589:     move-result-object v0
6590: 
6591:     if-eqz v0, :cond_3
6592: 
6593:     .line 2846
6594:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6595: 
6596:     .line 2847
6597:     invoke-virtual {v1, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getReadingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
6598: 
6599:     move-result-object v1
6600: 
6601:     invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
6602: 
6603:     move-result v1
6604: 
6605:     if-eqz v1, :cond_3
6606: 
6607:     .line 2848
6608:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6609: 
6610:     move-result-object v1
6611: 
6612:     if-eqz v1, :cond_3
6613: 
6614:     .line 2849
6615:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6616: 
6617:     move-result-object v1
6618: 
6619:     iget-boolean v1, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
6620: 
6621:     if-nez v1, :cond_1
6622: 
6623:     goto :goto_0
6624: 
6625:     .line 2854
6626:     :cond_1
6627:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6628: 
6629:     move-result-object v0
6630: 
6631:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getDurationToMediaPeriodUs(Landroidx/media3/exoplayer/MediaPeriodHolder;)J
6632: 
6633:     move-result-wide v0
6634: 
6635:     const-wide/32 v2, 0x989680
6636: 
6637:     cmp-long v0, v0, v2

... satırlar 6640-6710 ...
6640: 
6641:     goto :goto_0
6642: 
6643:     .line 2859
6644:     :cond_2
6645:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6646: 
6647:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->advancePrewarmingPeriod(I)V
6648: 
6649:     .line 2860
6650:     invoke-direct {p0, p1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybePrewarmRenderer(I)V
6651: 
6652:     :cond_3
6653:     :goto_0
6654:     return-void
6655: .end method
6656: 
6657: .method private maybeUpdatePrewarmingPeriods()V
6658:     .locals 3
6659:     .annotation system Ldalvik/annotation/Throws;
6660:         value = {
6661:             Landroidx/media3/exoplayer/ExoPlaybackException;
6662:         }
6663:     .end annotation
6664: 
6665:     .line 2801
6666:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingPauseAtEndOfPeriod:Z
6667: 
6668:     if-nez v0, :cond_2
6669: 
6670:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->hasSecondaryRenderers:Z
6671: 
6672:     if-eqz v0, :cond_2
6673: 
6674:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isPrewarmingDisabledUntilNextTransition:Z
6675: 
6676:     if-eqz v0, :cond_0
6677: 
6678:     goto :goto_2
6679: 
6680:     :cond_0
6681:     const/4 v0, 0x0
6682: 
6683:     .line 2806
6684:     :goto_0
6685:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
6686: 
6687:     array-length v2, v1
6688: 
6689:     if-ge v0, v2, :cond_2
6690: 
6691:     .line 2807
6692:     aget-object v1, v1, v0
6693: 
6694:     invoke-virtual {v1}, Landroidx/media3/exoplayer/RendererHolder;->hasSecondary()Z
6695: 
6696:     move-result v1
6697: 
6698:     if-nez v1, :cond_1
6699: 
6700:     goto :goto_1
6701: 
6702:     .line 2810
6703:     :cond_1
6704:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeUpdatePrewarmingPeriod(I)V
6705: 
6706:     :goto_1
6707:     add-int/lit8 v0, v0, 0x1
6708: 
6709:     goto :goto_0
6710: 

... satırlar 6715-6792 ...
6715: 
6716: .method private maybeUpdateReadingPeriod()V
6717:     .locals 14
6718:     .annotation system Ldalvik/annotation/Throws;
6719:         value = {
6720:             Landroidx/media3/exoplayer/ExoPlaybackException;
6721:         }
6722:     .end annotation
6723: 
6724:     .line 3011
6725:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6726: 
6727:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6728: 
6729:     move-result-object v1
6730: 
6731:     if-nez v1, :cond_0
6732: 
6733:     goto/16 :goto_9
6734: 
6735:     .line 3016
6736:     :cond_0
6737:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6738: 
6739:     move-result-object v2
6740: 
6741:     const-wide v8, -0x7fffffffffffffffL    # -4.9E-324
6742: 
6743:     const/4 v10, 0x0
6744: 
6745:     if-eqz v2, :cond_d
6746: 
6747:     iget-boolean v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingPauseAtEndOfPeriod:Z
6748: 
6749:     if-eqz v2, :cond_1
6750: 
6751:     goto/16 :goto_5
6752: 
6753:     .line 3039
6754:     :cond_1
6755:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6756: 
6757:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6758: 
6759:     move-result-object v2
6760: 
6761:     invoke-direct {p0, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->haveAllRenderersFinishedReading(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
6762: 
6763:     move-result v2
6764: 
6765:     if-nez v2, :cond_2
6766: 
6767:     goto/16 :goto_9
6768: 
6769:     .line 3043
6770:     :cond_2
6771:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->areRenderersPrewarming()Z
6772: 
6773:     move-result v2
6774: 
6775:     if-eqz v2, :cond_3
6776: 
6777:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6778: 
6779:     .line 3044
6780:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestPrewarmingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6781: 
6782:     move-result-object v2
6783: 
6784:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6785: 
6786:     invoke-virtual {v3}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6787: 
6788:     move-result-object v3
6789: 
6790:     invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
6791: 
6792:     move-result v2

... satırlar 6795-6846 ...
6795: 
6796:     goto/16 :goto_9
6797: 
6798:     .line 3049
6799:     :cond_3
6800:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6801: 
6802:     move-result-object v2
6803: 
6804:     iget-boolean v2, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
6805: 
6806:     if-nez v2, :cond_4
6807: 
6808:     iget-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
6809: 
6810:     .line 3050
6811:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6812: 
6813:     move-result-object v4
6814: 
6815:     invoke-virtual {v4}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
6816: 
6817:     move-result-wide v4
6818: 
6819:     cmp-long v2, v2, v4
6820: 
6821:     if-gez v2, :cond_4
6822: 
6823:     goto/16 :goto_9
6824: 
6825:     .line 3055
6826:     :cond_4
6827:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6828: 
6829:     move-result-object v2
6830: 
6831:     iget-boolean v2, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
6832: 
6833:     if-eqz v2, :cond_5
6834: 
6835:     .line 3056
6836:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
6837: 
6838:     move-result-object v2
6839: 
6840:     invoke-direct {p0, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getDurationToMediaPeriodUs(Landroidx/media3/exoplayer/MediaPeriodHolder;)J
6841: 
6842:     move-result-wide v2
6843: 
6844:     const-wide/32 v4, 0x989680
6845: 
6846:     cmp-long v2, v2, v4

... satırlar 6849-6891 ...
6849: 
6850:     goto/16 :goto_9
6851: 
6852:     .line 3062
6853:     :cond_5
6854:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
6855: 
6856:     move-result-object v11
6857: 
6858:     .line 3063
6859:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
6860: 
6861:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->advanceReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
6862: 
6863:     move-result-object v12
6864: 
6865:     .line 3064
6866:     invoke-virtual {v12}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
6867: 
6868:     move-result-object v13
6869: 
6870:     .line 3066
6871:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6872: 
6873:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
6874: 
6875:     iget-object v3, v12, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
6876: 
6877:     iget-object v3, v3, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
6878: 
6879:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
6880: 
6881:     iget-object v4, v4, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
6882: 
6883:     iget-object v1, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
6884: 
6885:     iget-object v1, v1, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
6886: 
6887:     const-wide v5, -0x7fffffffffffffffL    # -4.9E-324
6888: 
6889:     const/4 v7, 0x0
6890: 
6891:     move-object v0, v4

... satırlar 6898-6947 ...
6898: 
6899:     move-object v3, v0
6900: 
6901:     move-object v0, p0
6902: 
6903:     invoke-direct/range {v0 .. v7}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePlaybackSpeedSettingsForNewPeriod(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JZ)V
6904: 
6905:     .line 3074
6906:     iget-boolean v1, v12, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
6907: 
6908:     if-eqz v1, :cond_c
6909: 
6910:     iget-boolean v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->hasSecondaryRenderers:Z
6911: 
6912:     if-eqz v1, :cond_6
6913: 
6914:     iget-wide v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->prewarmingMediaPeriodDiscontinuity:J
6915: 
6916:     cmp-long v1, v1, v8
6917: 
6918:     if-nez v1, :cond_7
6919: 
6920:     :cond_6
6921:     iget-object v1, v12, Landroidx/media3/exoplayer/MediaPeriodHolder;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;
6922: 
6923:     .line 3076
6924:     invoke-interface {v1}, Landroidx/media3/exoplayer/source/MediaPeriod;->readDiscontinuity()J
6925: 
6926:     move-result-wide v1
6927: 
6928:     cmp-long v1, v1, v8
6929: 
6930:     if-eqz v1, :cond_c
6931: 
6932:     .line 3077
6933:     :cond_7
6934:     iput-wide v8, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->prewarmingMediaPeriodDiscontinuity:J
6935: 
6936:     .line 3081
6937:     iget-boolean v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->hasSecondaryRenderers:Z
6938: 
6939:     if-eqz v1, :cond_8
6940: 
6941:     iget-boolean v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isPrewarmingDisabledUntilNextTransition:Z
6942: 
6943:     if-nez v1, :cond_8
6944: 
6945:     const/4 v1, 0x1
6946: 
6947:     goto :goto_0

... satırlar 6954-7029 ...
6954: 
6955:     move v2, v10
6956: 
6957:     .line 3084
6958:     :goto_1
6959:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
6960: 
6961:     array-length v3, v3
6962: 
6963:     if-ge v2, v3, :cond_b
6964: 
6965:     .line 3085
6966:     invoke-virtual {v13, v2}, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->isRendererEnabled(I)Z
6967: 
6968:     move-result v3
6969: 
6970:     if-eqz v3, :cond_a
6971: 
6972:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
6973: 
6974:     aget-object v3, v3, v2
6975: 
6976:     .line 3086
6977:     invoke-virtual {v3}, Landroidx/media3/exoplayer/RendererHolder;->getTrackType()I
6978: 
6979:     move-result v3
6980: 
6981:     const/4 v4, -0x2
6982: 
6983:     if-ne v3, v4, :cond_9
6984: 
6985:     goto :goto_2
6986: 
6987:     .line 3091
6988:     :cond_9
6989:     iget-object v3, v13, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
6990: 
6991:     aget-object v3, v3, v2
6992: 
6993:     .line 3092
6994:     invoke-interface {v3}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectedFormat()Landroidx/media3/common/Format;
6995: 
6996:     move-result-object v3
6997: 
6998:     iget-object v3, v3, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;
6999: 
7000:     iget-object v4, v13, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
7001: 
7002:     aget-object v4, v4, v2
7003: 
7004:     .line 3093
7005:     invoke-interface {v4}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->getSelectedFormat()Landroidx/media3/common/Format;
7006: 
7007:     move-result-object v4
7008: 
7009:     iget-object v4, v4, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;
7010: 
7011:     .line 3091
7012:     invoke-static {v3, v4}, Landroidx/media3/common/MimeTypes;->allSamplesAreSyncSamples(Ljava/lang/String;Ljava/lang/String;)Z
7013: 
7014:     move-result v3
7015: 
7016:     if-nez v3, :cond_a
7017: 
7018:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
7019: 
7020:     aget-object v3, v3, v2
7021: 
7022:     .line 3094
7023:     invoke-virtual {v3}, Landroidx/media3/exoplayer/RendererHolder;->isPrewarming()Z
7024: 
7025:     move-result v3
7026: 
7027:     if-nez v3, :cond_a
7028: 
7029:     move v1, v10

... satırlar 7039-7178 ...
7039:     :cond_b
7040:     :goto_3
7041:     if-nez v1, :cond_c
7042: 
7043:     .line 3102
7044:     invoke-virtual {v12}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
7045: 
7046:     move-result-wide v1
7047: 
7048:     .line 3101
7049:     invoke-direct {p0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setAllNonPrewarmingRendererStreamsFinal(J)V
7050: 
7051:     .line 3103
7052:     invoke-virtual {v12}, Landroidx/media3/exoplayer/MediaPeriodHolder;->isFullyBuffered()Z
7053: 
7054:     move-result v1
7055: 
7056:     if-nez v1, :cond_12
7057: 
7058:     .line 3106
7059:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7060: 
7061:     invoke-virtual {v1, v12}, Landroidx/media3/exoplayer/MediaPeriodQueue;->removeAfter(Landroidx/media3/exoplayer/MediaPeriodHolder;)I
7062: 
7063:     .line 3107
7064:     invoke-direct {p0, v10}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V
7065: 
7066:     .line 3108
7067:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeContinueLoading()V
7068: 
7069:     return-void
7070: 
7071:     .line 3114
7072:     :cond_c
7073:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
7074: 
7075:     array-length v2, v1
7076: 
7077:     :goto_4
7078:     if-ge v10, v2, :cond_12
7079: 
7080:     aget-object v3, v1, v10
7081: 
7082:     .line 3118
7083:     invoke-virtual {v12}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
7084: 
7085:     move-result-wide v4
7086: 
7087:     .line 3115
7088:     invoke-virtual {v3, v11, v13, v4, v5}, Landroidx/media3/exoplayer/RendererHolder;->maybeSetOldStreamToFinal(Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;J)V
7089: 
7090:     add-int/lit8 v10, v10, 0x1
7091: 
7092:     goto :goto_4
7093: 
7094:     .line 3019
7095:     :cond_d
7096:     :goto_5
7097:     iget-object v2, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7098: 
7099:     iget-boolean v2, v2, Landroidx/media3/exoplayer/MediaPeriodInfo;->isFinal:Z
7100: 
7101:     if-nez v2, :cond_e
7102: 
7103:     iget-boolean v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingPauseAtEndOfPeriod:Z
7104: 
7105:     if-eqz v2, :cond_12
7106: 
7107:     .line 3020
7108:     :cond_e
7109:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
7110: 
7111:     array-length v3, v2
7112: 
7113:     :goto_6
7114:     if-ge v10, v3, :cond_12
7115: 
7116:     aget-object v4, v2, v10
7117: 
7118:     .line 3021
7119:     invoke-virtual {v4, v1}, Landroidx/media3/exoplayer/RendererHolder;->isReadingFromPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7120: 
7121:     move-result v5
7122: 
7123:     if-nez v5, :cond_f
7124: 
7125:     goto :goto_8
7126: 
7127:     .line 3026
7128:     :cond_f
7129:     invoke-virtual {v4, v1}, Landroidx/media3/exoplayer/RendererHolder;->hasReadPeriodToEnd(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7130: 
7131:     move-result v5
7132: 
7133:     if-eqz v5, :cond_11
7134: 
7135:     .line 3029
7136:     iget-object v5, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7137: 
7138:     iget-wide v5, v5, Landroidx/media3/exoplayer/MediaPeriodInfo;->durationUs:J
7139: 
7140:     cmp-long v5, v5, v8
7141: 
7142:     if-eqz v5, :cond_10
7143: 
7144:     iget-object v5, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7145: 
7146:     iget-wide v5, v5, Landroidx/media3/exoplayer/MediaPeriodInfo;->durationUs:J
7147: 
7148:     const-wide/high16 v11, -0x8000000000000000L
7149: 
7150:     cmp-long v5, v5, v11
7151: 
7152:     if-eqz v5, :cond_10
7153: 
7154:     .line 3030
7155:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getRendererOffset()J
7156: 
7157:     move-result-wide v5
7158: 
7159:     iget-object v7, v1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7160: 
7161:     iget-wide v11, v7, Landroidx/media3/exoplayer/MediaPeriodInfo;->durationUs:J
7162: 
7163:     add-long/2addr v5, v11
7164: 
7165:     goto :goto_7
7166: 
7167:     :cond_10
7168:     move-wide v5, v8
7169: 
7170:     .line 3032
7171:     :goto_7
7172:     invoke-virtual {v4, v1, v5, v6}, Landroidx/media3/exoplayer/RendererHolder;->setCurrentStreamFinal(Landroidx/media3/exoplayer/MediaPeriodHolder;J)V
7173: 
7174:     :cond_11
7175:     :goto_8
7176:     add-int/lit8 v10, v10, 0x1
7177: 
7178:     goto :goto_6

... satırlar 7184-7289 ...
7184: 
7185: .method private maybeUpdateReadingPeriod(I)V
7186:     .locals 13
7187:     .annotation system Ldalvik/annotation/Throws;
7188:         value = {
7189:             Landroidx/media3/exoplayer/ExoPlaybackException;
7190:         }
7191:     .end annotation
7192: 
7193:     .line 2919
7194:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7195: 
7196:     invoke-virtual {v0, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getReadingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
7197: 
7198:     move-result-object v0
7199: 
7200:     .line 2920
7201:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
7202: 
7203:     aget-object v1, v1, p1
7204: 
7205:     if-eqz v0, :cond_d
7206: 
7207:     .line 2921
7208:     iget-boolean v2, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
7209: 
7210:     if-nez v2, :cond_0
7211: 
7212:     goto/16 :goto_2
7213: 
7214:     .line 2925
7215:     :cond_0
7216:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
7217: 
7218:     move-result-object v2
7219: 
7220:     if-eqz v2, :cond_a
7221: 
7222:     iget-boolean v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingPauseAtEndOfPeriod:Z
7223: 
7224:     if-eqz v2, :cond_1
7225: 
7226:     goto/16 :goto_1
7227: 
7228:     .line 2945
7229:     :cond_1
7230:     invoke-direct {p0, p1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isRendererPrewarming(I)Z
7231: 
7232:     move-result v2
7233: 
7234:     if-nez v2, :cond_2
7235: 
7236:     .line 2946
7237:     invoke-virtual {v1, v0}, Landroidx/media3/exoplayer/RendererHolder;->isReadingFromPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7238: 
7239:     move-result v2
7240: 
7241:     if-nez v2, :cond_2
7242: 
7243:     .line 2947
7244:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->haveAllRenderersFinishedReading(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7245: 
7246:     move-result v2
7247: 
7248:     if-nez v2, :cond_2
7249: 
7250:     goto/16 :goto_2
7251: 
7252:     .line 2953
7253:     :cond_2
7254:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
7255: 
7256:     aget-object v2, v2, p1
7257: 
7258:     invoke-virtual {v2, v0}, Landroidx/media3/exoplayer/RendererHolder;->hasFinishedReadingFromPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7259: 
7260:     move-result v2
7261: 
7262:     if-nez v2, :cond_3
7263: 
7264:     goto/16 :goto_2
7265: 
7266:     .line 2957
7267:     :cond_3
7268:     invoke-direct {p0, p1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isRendererPrewarming(I)Z
7269: 
7270:     move-result v2
7271: 
7272:     if-eqz v2, :cond_4
7273: 
7274:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7275: 
7276:     .line 2958
7277:     invoke-virtual {v2, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPrewarmingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
7278: 
7279:     move-result-object v2
7280: 
7281:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7282: 
7283:     invoke-virtual {v3, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getReadingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
7284: 
7285:     move-result-object v3
7286: 
7287:     invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
7288: 
7289:     move-result v2

... satırlar 7292-7370 ...
7292: 
7293:     goto/16 :goto_2
7294: 
7295:     .line 2963
7296:     :cond_4
7297:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
7298: 
7299:     move-result-object v2
7300: 
7301:     iget-boolean v2, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
7302: 
7303:     if-nez v2, :cond_6
7304: 
7305:     .line 2964
7306:     iget-wide v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
7307: 
7308:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
7309: 
7310:     move-result-object v4
7311: 
7312:     invoke-virtual {v4}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
7313: 
7314:     move-result-wide v4
7315: 
7316:     cmp-long v2, v2, v4
7317: 
7318:     if-gez v2, :cond_5
7319: 
7320:     goto/16 :goto_2
7321: 
7322:     .line 2968
7323:     :cond_5
7324:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->haveAllRenderersFinishedReading(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7325: 
7326:     move-result v2
7327: 
7328:     if-nez v2, :cond_6
7329: 
7330:     goto/16 :goto_2
7331: 
7332:     .line 2975
7333:     :cond_6
7334:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->haveAllRenderersFinishedReading(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7335: 
7336:     move-result v2
7337: 
7338:     if-nez v2, :cond_7
7339: 
7340:     .line 2976
7341:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isSafeToAdvancePerStream(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7342: 
7343:     move-result v2
7344: 
7345:     if-nez v2, :cond_7
7346: 
7347:     goto/16 :goto_2
7348: 
7349:     .line 2980
7350:     :cond_7
7351:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
7352: 
7353:     move-result-object v2
7354: 
7355:     iget-boolean v2, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
7356: 
7357:     if-eqz v2, :cond_8
7358: 
7359:     .line 2981
7360:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
7361: 
7362:     move-result-object v2
7363: 
7364:     invoke-direct {p0, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getDurationToMediaPeriodUs(Landroidx/media3/exoplayer/MediaPeriodHolder;)J
7365: 
7366:     move-result-wide v2
7367: 
7368:     const-wide/32 v4, 0x989680
7369: 
7370:     cmp-long v2, v2, v4

... satırlar 7373-7519 ...
7373: 
7374:     goto/16 :goto_2
7375: 
7376:     .line 2986
7377:     :cond_8
7378:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7379: 
7380:     .line 2987
7381:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getLatestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
7382: 
7383:     move-result-object v2
7384: 
7385:     invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
7386: 
7387:     move-result v2
7388: 
7389:     .line 2989
7390:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
7391: 
7392:     move-result-object v3
7393: 
7394:     .line 2990
7395:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7396: 
7397:     invoke-virtual {v4, p1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->advanceReadingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
7398: 
7399:     move-result-object p1
7400: 
7401:     .line 2991
7402:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
7403: 
7404:     move-result-object v4
7405: 
7406:     if-eqz v2, :cond_9
7407: 
7408:     .line 2995
7409:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
7410: 
7411:     iget-object v6, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
7412: 
7413:     iget-object v2, p1, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7414: 
7415:     iget-object v7, v2, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
7416: 
7417:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
7418: 
7419:     iget-object v8, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
7420: 
7421:     iget-object v0, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7422: 
7423:     iget-object v9, v0, Landroidx/media3/exoplayer/MediaPeriodInfo;->id:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
7424: 
7425:     const-wide v10, -0x7fffffffffffffffL    # -4.9E-324
7426: 
7427:     const/4 v12, 0x0
7428: 
7429:     move-object v5, p0
7430: 
7431:     invoke-direct/range {v5 .. v12}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePlaybackSpeedSettingsForNewPeriod(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JZ)V
7432: 
7433:     goto :goto_0
7434: 
7435:     :cond_9
7436:     move-object v5, p0
7437: 
7438:     .line 3007
7439:     :goto_0
7440:     invoke-virtual {p1}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getStartPositionRendererTime()J
7441: 
7442:     move-result-wide v6
7443: 
7444:     .line 3004
7445:     invoke-virtual {v1, v3, v4, v6, v7}, Landroidx/media3/exoplayer/RendererHolder;->maybeSetOldStreamToFinal(Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;J)V
7446: 
7447:     return-void
7448: 
7449:     :cond_a
7450:     :goto_1
7451:     move-object v5, p0
7452: 
7453:     .line 2928
7454:     iget-object p1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7455: 
7456:     iget-boolean p1, p1, Landroidx/media3/exoplayer/MediaPeriodInfo;->isFinal:Z
7457: 
7458:     if-nez p1, :cond_b
7459: 
7460:     iget-boolean p1, v5, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingPauseAtEndOfPeriod:Z
7461: 
7462:     if-eqz p1, :cond_e
7463: 
7464:     .line 2929
7465:     :cond_b
7466:     invoke-virtual {v1, v0}, Landroidx/media3/exoplayer/RendererHolder;->isReadingFromPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7467: 
7468:     move-result p1
7469: 
7470:     if-eqz p1, :cond_e
7471: 
7472:     .line 2932
7473:     invoke-virtual {v1, v0}, Landroidx/media3/exoplayer/RendererHolder;->hasReadPeriodToEnd(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7474: 
7475:     move-result p1
7476: 
7477:     if-eqz p1, :cond_e
7478: 
7479:     .line 2935
7480:     iget-object p1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7481: 
7482:     iget-wide v2, p1, Landroidx/media3/exoplayer/MediaPeriodInfo;->durationUs:J
7483: 
7484:     const-wide v6, -0x7fffffffffffffffL    # -4.9E-324
7485: 
7486:     cmp-long p1, v2, v6
7487: 
7488:     if-eqz p1, :cond_c
7489: 
7490:     iget-object p1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7491: 
7492:     iget-wide v2, p1, Landroidx/media3/exoplayer/MediaPeriodInfo;->durationUs:J
7493: 
7494:     const-wide/high16 v8, -0x8000000000000000L
7495: 
7496:     cmp-long p1, v2, v8
7497: 
7498:     if-eqz p1, :cond_c
7499: 
7500:     .line 2936
7501:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getRendererOffset()J
7502: 
7503:     move-result-wide v2
7504: 
7505:     iget-object p1, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
7506: 
7507:     iget-wide v6, p1, Landroidx/media3/exoplayer/MediaPeriodInfo;->durationUs:J
7508: 
7509:     add-long/2addr v6, v2
7510: 
7511:     .line 2938
7512:     :cond_c
7513:     invoke-virtual {v1, v0, v6, v7}, Landroidx/media3/exoplayer/RendererHolder;->setCurrentStreamFinal(Landroidx/media3/exoplayer/MediaPeriodHolder;J)V
7514: 
7515:     return-void
7516: 
7517:     :cond_d
7518:     :goto_2
7519:     move-object v5, p0

... satırlar 7524-7550 ...
7524: 
7525: .method private maybeUpdateReadingPeriods()V
7526:     .locals 2
7527:     .annotation system Ldalvik/annotation/Throws;
7528:         value = {
7529:             Landroidx/media3/exoplayer/ExoPlaybackException;
7530:         }
7531:     .end annotation
7532: 
7533:     const/4 v0, 0x0
7534: 
7535:     .line 2913
7536:     :goto_0
7537:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
7538: 
7539:     array-length v1, v1
7540: 
7541:     if-ge v0, v1, :cond_0
7542: 
7543:     .line 2914
7544:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeUpdateReadingPeriod(I)V
7545: 
7546:     add-int/lit8 v0, v0, 0x1
7547: 
7548:     goto :goto_0
7549: 
7550:     :cond_0

... satırlar 7553-7776 ...
7553: 
7554: .method private maybeUpdateReadingRenderers()V
7555:     .locals 2
7556:     .annotation system Ldalvik/annotation/Throws;
7557:         value = {
7558:             Landroidx/media3/exoplayer/ExoPlaybackException;
7559:         }
7560:     .end annotation
7561: 
7562:     .line 3146
7563:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7564: 
7565:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
7566: 
7567:     move-result-object v0
7568: 
7569:     if-eqz v0, :cond_1
7570: 
7571:     .line 3147
7572:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7573: 
7574:     .line 3148
7575:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
7576: 
7577:     move-result-object v1
7578: 
7579:     if-eq v1, v0, :cond_1
7580: 
7581:     .line 3149
7582:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->areAllRenderersInCorrectState(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
7583: 
7584:     move-result v0
7585: 
7586:     if-eqz v0, :cond_0
7587: 
7588:     goto :goto_0
7589: 
7590:     .line 3153
7591:     :cond_0
7592:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateRenderersForTransition()Z
7593: 
7594:     move-result v0
7595: 
7596:     if-eqz v0, :cond_1
7597: 
7598:     .line 3156
7599:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7600: 
7601:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getEarliestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
7602: 
7603:     move-result-object v0
7604: 
7605:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setAllRenderersToCorrectState(Landroidx/media3/exoplayer/MediaPeriodHolder;)V
7606: 
7607:     :cond_1
7608:     :goto_0
7609:     return-void
7610: .end method
7611: 
7612: .method private maybeUpdateReadingRenderersPerStream()V
7613:     .locals 3
7614:     .annotation system Ldalvik/annotation/Throws;
7615:         value = {
7616:             Landroidx/media3/exoplayer/ExoPlaybackException;
7617:         }
7618:     .end annotation
7619: 
7620:     const/4 v0, 0x0
7621: 
7622:     .line 3161
7623:     :goto_0
7624:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
7625: 
7626:     array-length v1, v1
7627: 
7628:     if-ge v0, v1, :cond_2
7629: 
7630:     .line 3162
7631:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7632: 
7633:     invoke-virtual {v1, v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getReadingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
7634: 
7635:     move-result-object v1
7636: 
7637:     if-eqz v1, :cond_1
7638: 
7639:     .line 3163
7640:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7641: 
7642:     .line 3164
7643:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
7644: 
7645:     move-result-object v2
7646: 
7647:     invoke-static {v2, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
7648: 
7649:     move-result v2
7650: 
7651:     if-nez v2, :cond_1
7652: 
7653:     .line 3165
7654:     invoke-virtual {v1, v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->isRendererInCorrectState(I)Z
7655: 
7656:     move-result v1
7657: 
7658:     if-eqz v1, :cond_0
7659: 
7660:     goto :goto_1
7661: 
7662:     .line 3170
7663:     :cond_0
7664:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateRendererForTransition(I)Z
7665: 
7666:     move-result v1
7667: 
7668:     if-eqz v1, :cond_1
7669: 
7670:     .line 3172
7671:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7672: 
7673:     invoke-virtual {v1, v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getReadingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
7674: 
7675:     move-result-object v1
7676: 
7677:     invoke-virtual {v1, v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->setRendererToCorrectState(I)V
7678: 
7679:     :cond_1
7680:     :goto_1
7681:     add-int/lit8 v0, v0, 0x1
7682: 
7683:     goto :goto_0
7684: 
7685:     :cond_2
7686:     return-void
7687: .end method
7688: 
7689: .method private mediaSourceListUpdateRequestedInternal()V
7690:     .locals 2
7691:     .annotation system Ldalvik/annotation/Throws;
7692:         value = {
7693:             Landroidx/media3/exoplayer/ExoPlaybackException;
7694:         }
7695:     .end annotation
7696: 
7697:     .line 1125
7698:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
7699: 
7700:     .line 1126
7701:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaSourceList;->createTimeline()Landroidx/media3/common/Timeline;
7702: 
7703:     move-result-object v0
7704: 
7705:     const/4 v1, 0x1
7706: 
7707:     .line 1125
7708:     invoke-direct {p0, v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleMediaSourceListInfoRefreshed(Landroidx/media3/common/Timeline;Z)V
7709: 
7710:     return-void
7711: .end method
7712: 
7713: .method private moveMediaItemsInternal(Landroidx/media3/exoplayer/ExoPlayerImplInternal$MoveMediaItemsMessage;)V
7714:     .locals 4
7715:     .annotation system Ldalvik/annotation/Throws;
7716:         value = {
7717:             Landroidx/media3/exoplayer/ExoPlaybackException;
7718:         }
7719:     .end annotation
7720: 
7721:     .line 1107
7722:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
7723: 
7724:     const/4 v1, 0x1
7725: 
7726:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;->incrementPendingOperationAcks(I)V
7727: 
7728:     .line 1108
7729:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
7730: 
7731:     iget v1, p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$MoveMediaItemsMessage;->fromIndex:I
7732: 
7733:     iget v2, p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$MoveMediaItemsMessage;->toIndex:I
7734: 
7735:     iget v3, p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$MoveMediaItemsMessage;->newFromIndex:I
7736: 
7737:     iget-object p1, p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$MoveMediaItemsMessage;->shuffleOrder:Landroidx/media3/exoplayer/source/ShuffleOrder;
7738: 
7739:     .line 1109
7740:     invoke-virtual {v0, v1, v2, v3, p1}, Landroidx/media3/exoplayer/MediaSourceList;->moveMediaSourceRange(IIILandroidx/media3/exoplayer/source/ShuffleOrder;)Landroidx/media3/common/Timeline;
7741: 
7742:     move-result-object p1
7743: 
7744:     const/4 v0, 0x0
7745: 
7746:     .line 1114
7747:     invoke-direct {p0, p1, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleMediaSourceListInfoRefreshed(Landroidx/media3/common/Timeline;Z)V
7748: 
7749:     return-void
7750: .end method
7751: 
7752: .method private notifyTrackSelectionDiscontinuity()V
7753:     .locals 5
7754: 
7755:     .line 2525
7756:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7757: 
7758:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
7759: 
7760:     move-result-object v0
7761: 
7762:     :goto_0
7763:     if-eqz v0, :cond_2
7764: 
7765:     .line 2527
7766:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
7767: 
7768:     move-result-object v1
7769: 
7770:     iget-object v1, v1, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
7771: 
7772:     array-length v2, v1
7773: 
7774:     const/4 v3, 0x0
7775: 
7776:     :goto_1

... satırlar 7779-7799 ...
7779:     aget-object v4, v1, v3
7780: 
7781:     if-eqz v4, :cond_0
7782: 
7783:     .line 2529
7784:     invoke-interface {v4}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->onDiscontinuity()V
7785: 
7786:     :cond_0
7787:     add-int/lit8 v3, v3, 0x1
7788: 
7789:     goto :goto_1
7790: 
7791:     .line 2532
7792:     :cond_1
7793:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
7794: 
7795:     move-result-object v0
7796: 
7797:     goto :goto_0
7798: 
7799:     :cond_2

... satırlar 7802-7827 ...
7802: 
7803: .method private notifyTrackSelectionPlayWhenReadyChanged(Z)V
7804:     .locals 5
7805: 
7806:     .line 1165
7807:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7808: 
7809:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
7810: 
7811:     move-result-object v0
7812: 
7813:     :goto_0
7814:     if-eqz v0, :cond_2
7815: 
7816:     .line 1167
7817:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
7818: 
7819:     move-result-object v1
7820: 
7821:     iget-object v1, v1, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
7822: 
7823:     array-length v2, v1
7824: 
7825:     const/4 v3, 0x0
7826: 
7827:     :goto_1

... satırlar 7830-7878 ...
7830:     aget-object v4, v1, v3
7831: 
7832:     if-eqz v4, :cond_0
7833: 
7834:     .line 1169
7835:     invoke-interface {v4, p1}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->onPlayWhenReadyChanged(Z)V
7836: 
7837:     :cond_0
7838:     add-int/lit8 v3, v3, 0x1
7839: 
7840:     goto :goto_1
7841: 
7842:     .line 1172
7843:     :cond_1
7844:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
7845: 
7846:     move-result-object v0
7847: 
7848:     goto :goto_0
7849: 
7850:     :cond_2
7851:     return-void
7852: .end method
7853: 
7854: .method private notifyTrackSelectionRebuffer()V
7855:     .locals 5
7856: 
7857:     .line 1436
7858:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
7859: 
7860:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
7861: 
7862:     move-result-object v0
7863: 
7864:     :goto_0
7865:     if-eqz v0, :cond_2
7866: 
7867:     .line 1438
7868:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
7869: 
7870:     move-result-object v1
7871: 
7872:     iget-object v1, v1, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->selections:[Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;
7873: 
7874:     array-length v2, v1
7875: 
7876:     const/4 v3, 0x0
7877: 
7878:     :goto_1

... satırlar 7881-7901 ...
7881:     aget-object v4, v1, v3
7882: 
7883:     if-eqz v4, :cond_0
7884: 
7885:     .line 1440
7886:     invoke-interface {v4}, Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;->onRebuffer()V
7887: 
7888:     :cond_0
7889:     add-int/lit8 v3, v3, 0x1
7890: 
7891:     goto :goto_1
7892: 
7893:     .line 1443
7894:     :cond_1
7895:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
7896: 
7897:     move-result-object v0
7898: 
7899:     goto :goto_0
7900: 
7901:     :cond_2

... satırlar 7904-7943 ...
7904: 
7905: .method private prepareInternal()V
7906:     .locals 2
7907:     .annotation system Ldalvik/annotation/Throws;
7908:         value = {
7909:             Landroidx/media3/exoplayer/ExoPlaybackException;
7910:         }
7911:     .end annotation
7912: 
7913:     .line 1062
7914:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
7915: 
7916:     const/4 v1, 0x1
7917: 
7918:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;->incrementPendingOperationAcks(I)V
7919: 
7920:     const/4 v0, 0x0
7921: 
7922:     .line 1063
7923:     invoke-direct {p0, v0, v0, v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetInternal(ZZZZ)V
7924: 
7925:     .line 1068
7926:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->loadControl:Landroidx/media3/exoplayer/LoadControl;
7927: 
7928:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;
7929: 
7930:     invoke-interface {v0, v1}, Landroidx/media3/exoplayer/LoadControl;->onPrepared(Landroidx/media3/exoplayer/analytics/PlayerId;)V
7931: 
7932:     .line 1069
7933:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
7934: 
7935:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
7936: 
7937:     invoke-virtual {v0}, Landroidx/media3/common/Timeline;->isEmpty()Z
7938: 
7939:     move-result v0
7940: 
7941:     const/4 v1, 0x2
7942: 
7943:     if-eqz v0, :cond_0

... satırlar 7948-8044 ...
7948: 
7949:     :cond_0
7950:     move v0, v1
7951: 
7952:     :goto_0
7953:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setState(I)V
7954: 
7955:     .line 1070
7956:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePlayWhenReadyWithAudioFocus()V
7957: 
7958:     .line 1071
7959:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
7960: 
7961:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaSourceList;->prepare()V
7962: 
7963:     .line 1072
7964:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
7965: 
7966:     invoke-interface {v0, v1}, Landroidx/media3/common/util/HandlerWrapper;->sendEmptyMessage(I)Z
7967: 
7968:     return-void
7969: .end method
7970: 
7971: .method private releaseInternal(Landroidx/media3/common/util/ConditionVariable;)V
7972:     .locals 4
7973: 
7974:     const/4 v0, 0x0
7975: 
7976:     const/4 v1, 0x0
7977: 
7978:     const/4 v2, 0x1
7979: 
7980:     .line 2055
7981:     :try_start_0
7982:     invoke-direct {p0, v2, v1, v2, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetInternal(ZZZZ)V
7983: 
7984:     .line 2060
7985:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->releaseRenderers()V
7986: 
7987:     .line 2061
7988:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->loadControl:Landroidx/media3/exoplayer/LoadControl;
7989: 
7990:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playerId:Landroidx/media3/exoplayer/analytics/PlayerId;
7991: 
7992:     invoke-interface {v1, v3}, Landroidx/media3/exoplayer/LoadControl;->onReleased(Landroidx/media3/exoplayer/analytics/PlayerId;)V
7993: 
7994:     .line 2062
7995:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->audioFocusManager:Landroidx/media3/common/audio/AudioFocusManager;
7996: 
7997:     invoke-virtual {v1}, Landroidx/media3/common/audio/AudioFocusManager;->release()V
7998: 
7999:     .line 2063
8000:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->trackSelector:Landroidx/media3/exoplayer/trackselection/TrackSelector;
8001: 
8002:     invoke-virtual {v1}, Landroidx/media3/exoplayer/trackselection/TrackSelector;->release()V
8003: 
8004:     .line 2064
8005:     invoke-direct {p0, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setState(I)V
8006:     :try_end_0
8007:     .catchall {:try_start_0 .. :try_end_0} :catchall_0
8008: 
8009:     .line 2066
8010:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
8011: 
8012:     invoke-interface {v1, v0}, Landroidx/media3/common/util/HandlerWrapper;->removeCallbacksAndMessages(Ljava/lang/Object;)V
8013: 
8014:     .line 2067
8015:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackLooperProvider:Landroidx/media3/exoplayer/PlaybackLooperProvider;
8016: 
8017:     invoke-virtual {v0}, Landroidx/media3/exoplayer/PlaybackLooperProvider;->releaseLooper()V
8018: 
8019:     .line 2068
8020:     invoke-virtual {p1}, Landroidx/media3/common/util/ConditionVariable;->open()Z
8021: 
8022:     return-void
8023: 
8024:     :catchall_0
8025:     move-exception v1
8026: 
8027:     .line 2066
8028:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
8029: 
8030:     invoke-interface {v2, v0}, Landroidx/media3/common/util/HandlerWrapper;->removeCallbacksAndMessages(Ljava/lang/Object;)V
8031: 
8032:     .line 2067
8033:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackLooperProvider:Landroidx/media3/exoplayer/PlaybackLooperProvider;
8034: 
8035:     invoke-virtual {v0}, Landroidx/media3/exoplayer/PlaybackLooperProvider;->releaseLooper()V
8036: 
8037:     .line 2068
8038:     invoke-virtual {p1}, Landroidx/media3/common/util/ConditionVariable;->open()Z
8039: 
8040:     .line 2069
8041:     throw v1
8042: .end method
8043: 
8044: .method private releaseRenderers()V

... satırlar 8046-8144 ...
8046: 
8047:     const/4 v0, 0x0
8048: 
8049:     .line 3742
8050:     :goto_0
8051:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8052: 
8053:     array-length v1, v1
8054: 
8055:     if-ge v0, v1, :cond_0
8056: 
8057:     .line 3743
8058:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererCapabilities:[Landroidx/media3/exoplayer/RendererCapabilities;
8059: 
8060:     aget-object v1, v1, v0
8061: 
8062:     invoke-interface {v1}, Landroidx/media3/exoplayer/RendererCapabilities;->clearListener()V
8063: 
8064:     .line 3744
8065:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8066: 
8067:     aget-object v1, v1, v0
8068: 
8069:     invoke-virtual {v1}, Landroidx/media3/exoplayer/RendererHolder;->release()V
8070: 
8071:     add-int/lit8 v0, v0, 0x1
8072: 
8073:     goto :goto_0
8074: 
8075:     :cond_0
8076:     return-void
8077: .end method
8078: 
8079: .method private removeMediaItemsInternal(IILandroidx/media3/exoplayer/source/ShuffleOrder;)V
8080:     .locals 2
8081:     .annotation system Ldalvik/annotation/Throws;
8082:         value = {
8083:             Landroidx/media3/exoplayer/ExoPlaybackException;
8084:         }
8085:     .end annotation
8086: 
8087:     .line 1119
8088:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
8089: 
8090:     const/4 v1, 0x1
8091: 
8092:     invoke-virtual {v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;->incrementPendingOperationAcks(I)V
8093: 
8094:     .line 1120
8095:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
8096: 
8097:     invoke-virtual {v0, p1, p2, p3}, Landroidx/media3/exoplayer/MediaSourceList;->removeMediaSourceRange(IILandroidx/media3/exoplayer/source/ShuffleOrder;)Landroidx/media3/common/Timeline;
8098: 
8099:     move-result-object p1
8100: 
8101:     const/4 p2, 0x0
8102: 
8103:     .line 1121
8104:     invoke-direct {p0, p1, p2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleMediaSourceListInfoRefreshed(Landroidx/media3/common/Timeline;Z)V
8105: 
8106:     return-void
8107: .end method
8108: 
8109: .method private reselectTracksInternal()V
8110:     .locals 25
8111:     .annotation system Ldalvik/annotation/Throws;
8112:         value = {
8113:             Landroidx/media3/exoplayer/ExoPlaybackException;
8114:         }
8115:     .end annotation
8116: 
8117:     move-object/from16 v0, p0
8118: 
8119:     .line 2399
8120:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
8121: 
8122:     invoke-virtual {v1}, Landroidx/media3/exoplayer/DefaultMediaClock;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;
8123: 
8124:     move-result-object v1
8125: 
8126:     iget v1, v1, Landroidx/media3/common/PlaybackParameters;->speed:F
8127: 
8128:     .line 2401
8129:     iget-object v2, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
8130: 
8131:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
8132: 
8133:     move-result-object v2
8134: 
8135:     .line 2402
8136:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
8137: 
8138:     invoke-virtual {v3}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getLatestReadingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
8139: 
8140:     move-result-object v3
8141: 
8142:     const/4 v10, 0x1
8143: 
8144:     const/4 v4, 0x0

... satırlar 8147-8196 ...
8147: 
8148:     :goto_0
8149:     if-eqz v2, :cond_d
8150: 
8151:     .line 2408
8152:     iget-boolean v6, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
8153: 
8154:     if-nez v6, :cond_0
8155: 
8156:     goto/16 :goto_7
8157: 
8158:     .line 2412
8159:     :cond_0
8160:     iget-object v6, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8161: 
8162:     iget-object v6, v6, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
8163: 
8164:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8165: 
8166:     iget-boolean v7, v7, Landroidx/media3/exoplayer/PlaybackInfo;->playWhenReady:Z
8167: 
8168:     .line 2413
8169:     invoke-virtual {v2, v1, v6, v7}, Landroidx/media3/exoplayer/MediaPeriodHolder;->selectTracks(FLandroidx/media3/common/Timeline;Z)Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
8170: 
8171:     move-result-object v6
8172: 
8173:     .line 2415
8174:     iget-object v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
8175: 
8176:     invoke-virtual {v7}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
8177: 
8178:     move-result-object v7
8179: 
8180:     if-ne v2, v7, :cond_1
8181: 
8182:     move-object v4, v6
8183: 
8184:     .line 2418
8185:     :cond_1
8186:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getTrackSelectorResult()Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
8187: 
8188:     move-result-object v7
8189: 
8190:     invoke-virtual {v6, v7}, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;->isEquivalent(Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;)Z
8191: 
8192:     move-result v7
8193: 
8194:     const/4 v11, 0x0
8195: 
8196:     if-nez v7, :cond_b

... satırlar 8198-8218 ...
8198:     const/4 v12, 0x4
8199: 
8200:     if-eqz v5, :cond_7
8201: 
8202:     .line 2431
8203:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
8204: 
8205:     invoke-virtual {v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
8206: 
8207:     move-result-object v13
8208: 
8209:     .line 2433
8210:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
8211: 
8212:     invoke-virtual {v1, v13}, Landroidx/media3/exoplayer/MediaPeriodQueue;->removeAfter(Landroidx/media3/exoplayer/MediaPeriodHolder;)I
8213: 
8214:     move-result v1
8215: 
8216:     and-int/2addr v1, v10
8217: 
8218:     if-eqz v1, :cond_2

... satırlar 8224-8235 ...
8224:     :cond_2
8225:     move/from16 v17, v11
8226: 
8227:     .line 2437
8228:     :goto_1
8229:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8230: 
8231:     array-length v1, v1
8232: 
8233:     new-array v1, v1, [Z
8234: 
8235:     .line 2440

... satırlar 8237-8272 ...
8237: 
8238:     move-result-object v2
8239: 
8240:     move-object v14, v2
8241: 
8242:     check-cast v14, Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
8243: 
8244:     iget-object v2, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8245: 
8246:     iget-wide v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
8247: 
8248:     move-object/from16 v18, v1
8249: 
8250:     move-wide v15, v2
8251: 
8252:     .line 2439
8253:     invoke-virtual/range {v13 .. v18}, Landroidx/media3/exoplayer/MediaPeriodHolder;->applyTrackSelection(Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;JZ[Z)J
8254: 
8255:     move-result-wide v2
8256: 
8257:     .line 2444
8258:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8259: 
8260:     iget v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
8261: 
8262:     if-eq v1, v12, :cond_3
8263: 
8264:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8265: 
8266:     iget-wide v4, v1, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
8267: 
8268:     cmp-long v1, v2, v4
8269: 
8270:     if-eqz v1, :cond_3
8271: 
8272:     move v8, v10

... satırlar 8276-8626 ...
8276:     :cond_3
8277:     move v8, v11
8278: 
8279:     .line 2447
8280:     :goto_2
8281:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8282: 
8283:     iget-object v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
8284: 
8285:     iget-object v4, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8286: 
8287:     iget-wide v4, v4, Landroidx/media3/exoplayer/PlaybackInfo;->requestedContentPositionUs:J
8288: 
8289:     iget-object v6, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8290: 
8291:     iget-wide v6, v6, Landroidx/media3/exoplayer/PlaybackInfo;->discontinuityStartPositionUs:J
8292: 
8293:     const/4 v9, 0x5
8294: 
8295:     .line 2448
8296:     invoke-direct/range {v0 .. v9}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handlePositionDiscontinuity(Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JJJZI)Landroidx/media3/exoplayer/PlaybackInfo;
8297: 
8298:     move-result-object v1
8299: 
8300:     iput-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8301: 
8302:     if-eqz v8, :cond_4
8303: 
8304:     .line 2456
8305:     invoke-direct {v0, v2, v3, v10}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resetRendererPosition(JZ)V
8306: 
8307:     .line 2460
8308:     :cond_4
8309:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->disableAndResetPrewarmingRenderers()V
8310: 
8311:     .line 2462
8312:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8313: 
8314:     array-length v1, v1
8315: 
8316:     new-array v1, v1, [Z
8317: 
8318:     move v2, v11
8319: 
8320:     .line 2463
8321:     :goto_3
8322:     iget-object v3, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8323: 
8324:     array-length v4, v3
8325: 
8326:     if-ge v2, v4, :cond_6
8327: 
8328:     .line 2464
8329:     aget-object v3, v3, v2
8330: 
8331:     invoke-virtual {v3}, Landroidx/media3/exoplayer/RendererHolder;->getEnabledRendererCount()I
8332: 
8333:     move-result v3
8334: 
8335:     .line 2465
8336:     iget-object v4, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8337: 
8338:     aget-object v4, v4, v2
8339: 
8340:     invoke-virtual {v4}, Landroidx/media3/exoplayer/RendererHolder;->isRendererEnabled()Z
8341: 
8342:     move-result v4
8343: 
8344:     aput-boolean v4, v1, v2
8345: 
8346:     .line 2467
8347:     iget-object v4, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8348: 
8349:     aget-object v19, v4, v2
8350: 
8351:     iget-object v4, v13, Landroidx/media3/exoplayer/MediaPeriodHolder;->sampleStreams:[Landroidx/media3/exoplayer/source/SampleStream;
8352: 
8353:     aget-object v20, v4, v2
8354: 
8355:     iget-object v4, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
8356: 
8357:     iget-wide v5, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
8358: 
8359:     aget-boolean v24, v18, v2
8360: 
8361:     move-object/from16 v21, v4
8362: 
8363:     move-wide/from16 v22, v5
8364: 
8365:     invoke-virtual/range {v19 .. v24}, Landroidx/media3/exoplayer/RendererHolder;->maybeDisableOrResetPosition(Landroidx/media3/exoplayer/source/SampleStream;Landroidx/media3/exoplayer/DefaultMediaClock;JZ)V
8366: 
8367:     .line 2472
8368:     iget-object v4, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8369: 
8370:     aget-object v4, v4, v2
8371: 
8372:     invoke-virtual {v4}, Landroidx/media3/exoplayer/RendererHolder;->getEnabledRendererCount()I
8373: 
8374:     move-result v4
8375: 
8376:     sub-int v4, v3, v4
8377: 
8378:     if-lez v4, :cond_5
8379: 
8380:     .line 2473
8381:     invoke-direct {v0, v2, v11}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeTriggerOnRendererReadyChanged(IZ)V
8382: 
8383:     .line 2475
8384:     :cond_5
8385:     iget v4, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
8386: 
8387:     iget-object v5, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8388: 
8389:     aget-object v5, v5, v2
8390: 
8391:     .line 2476
8392:     invoke-virtual {v5}, Landroidx/media3/exoplayer/RendererHolder;->getEnabledRendererCount()I
8393: 
8394:     move-result v5
8395: 
8396:     sub-int/2addr v3, v5
8397: 
8398:     sub-int/2addr v4, v3
8399: 
8400:     iput v4, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
8401: 
8402:     add-int/lit8 v2, v2, 0x1
8403: 
8404:     goto :goto_3
8405: 
8406:     .line 2478
8407:     :cond_6
8408:     iget-wide v2, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
8409: 
8410:     invoke-direct {v0, v1, v2, v3}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enableRenderers([ZJ)V
8411: 
8412:     .line 2479
8413:     invoke-direct {v0, v13}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->setAllRenderersToCorrectState(Landroidx/media3/exoplayer/MediaPeriodHolder;)V
8414: 
8415:     goto :goto_6
8416: 
8417:     .line 2482
8418:     :cond_7
8419:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
8420: 
8421:     invoke-virtual {v1, v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->removeAfter(Landroidx/media3/exoplayer/MediaPeriodHolder;)I
8422: 
8423:     .line 2483
8424:     iget-boolean v1, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->prepared:Z
8425: 
8426:     if-eqz v1, :cond_a
8427: 
8428:     .line 2484
8429:     iget-object v1, v2, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
8430: 
8431:     iget-wide v3, v1, Landroidx/media3/exoplayer/MediaPeriodInfo;->startPositionUs:J
8432: 
8433:     iget-wide v7, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
8434: 
8435:     .line 2485
8436:     invoke-virtual {v2, v7, v8}, Landroidx/media3/exoplayer/MediaPeriodHolder;->toPeriodTime(J)J
8437: 
8438:     move-result-wide v7
8439: 
8440:     invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->max(JJ)J
8441: 
8442:     move-result-wide v3
8443: 
8444:     .line 2486
8445:     iget-boolean v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->hasSecondaryRenderers:Z
8446: 
8447:     if-eqz v1, :cond_9
8448: 
8449:     move v1, v11
8450: 
8451:     .line 2487
8452:     :goto_4
8453:     iget-object v5, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8454: 
8455:     array-length v5, v5
8456: 
8457:     if-ge v1, v5, :cond_9
8458: 
8459:     .line 2488
8460:     iget-object v5, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
8461: 
8462:     invoke-virtual {v5, v1}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPrewarmingPeriod(I)Landroidx/media3/exoplayer/MediaPeriodHolder;
8463: 
8464:     move-result-object v5
8465: 
8466:     invoke-static {v5, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
8467: 
8468:     move-result v5
8469: 
8470:     if-eqz v5, :cond_8
8471: 
8472:     iget-object v5, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8473: 
8474:     aget-object v5, v5, v1
8475: 
8476:     .line 2489
8477:     invoke-virtual {v5, v2}, Landroidx/media3/exoplayer/RendererHolder;->isPrewarmingPeriod(Landroidx/media3/exoplayer/MediaPeriodHolder;)Z
8478: 
8479:     move-result v5
8480: 
8481:     if-eqz v5, :cond_8
8482: 
8483:     .line 2496
8484:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->disableAndResetPrewarmingRenderers()V
8485: 
8486:     goto :goto_5
8487: 
8488:     :cond_8
8489:     add-int/lit8 v1, v1, 0x1
8490: 
8491:     goto :goto_4
8492: 
8493:     .line 2501
8494:     :cond_9
8495:     :goto_5
8496:     invoke-virtual {v2, v6, v3, v4, v11}, Landroidx/media3/exoplayer/MediaPeriodHolder;->applyTrackSelection(Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;JZ)J
8497: 
8498:     .line 2504
8499:     :cond_a
8500:     :goto_6
8501:     invoke-direct {v0, v10}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handleLoadingMediaPeriodChanged(Z)V
8502: 
8503:     .line 2505
8504:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8505: 
8506:     iget v1, v1, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
8507: 
8508:     if-eq v1, v12, :cond_d
8509: 
8510:     .line 2506
8511:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->maybeContinueLoading()V
8512: 
8513:     .line 2507
8514:     invoke-direct {v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updatePlaybackPositions()V
8515: 
8516:     .line 2508
8517:     iget-object v1, v0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
8518: 
8519:     const/4 v2, 0x2
8520: 
8521:     invoke-interface {v1, v2}, Landroidx/media3/common/util/HandlerWrapper;->sendEmptyMessage(I)Z
8522: 
8523:     return-void
8524: 
8525:     :cond_b
8526:     if-ne v2, v3, :cond_c
8527: 
8528:     move v5, v11
8529: 
8530:     .line 2426
8531:     :cond_c
8532:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->getNext()Landroidx/media3/exoplayer/MediaPeriodHolder;
8533: 
8534:     move-result-object v2
8535: 
8536:     goto/16 :goto_0
8537: 
8538:     :cond_d
8539:     :goto_7
8540:     return-void
8541: .end method
8542: 
8543: .method private reselectTracksInternalAndSeek()V
8544:     .locals 1
8545:     .annotation system Ldalvik/annotation/Throws;
8546:         value = {
8547:             Landroidx/media3/exoplayer/ExoPlaybackException;
8548:         }
8549:     .end annotation
8550: 
8551:     .line 2394
8552:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->reselectTracksInternal()V
8553: 
8554:     const/4 v0, 0x1
8555: 
8556:     .line 2395
8557:     invoke-direct {p0, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->seekToCurrentPosition(Z)V
8558: 
8559:     return-void
8560: .end method
8561: 
8562: .method private resetInternal(ZZZZ)V
8563:     .locals 33
8564: 
8565:     move-object/from16 v1, p0
8566: 
8567:     .line 2077
8568:     const-string v2, "ExoPlayerImplInternal"
8569: 
8570:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->handler:Landroidx/media3/common/util/HandlerWrapper;
8571: 
8572:     const/4 v3, 0x2
8573: 
8574:     invoke-interface {v0, v3}, Landroidx/media3/common/util/HandlerWrapper;->removeMessages(I)V
8575: 
8576:     const/4 v3, 0x0
8577: 
8578:     .line 2078
8579:     iput-boolean v3, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->seekIsPendingWhileScrubbing:Z
8580: 
8581:     .line 2079
8582:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queuedSeekWhileScrubbing:Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;
8583: 
8584:     const/4 v4, 0x1
8585: 
8586:     const/4 v5, 0x0
8587: 
8588:     if-eqz v0, :cond_0
8589: 
8590:     .line 2080
8591:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfoUpdate:Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;
8592: 
8593:     invoke-virtual {v0, v4}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PlaybackInfoUpdate;->incrementPendingOperationAcks(I)V
8594: 
8595:     .line 2081
8596:     iput-object v5, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queuedSeekWhileScrubbing:Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;
8597: 
8598:     .line 2083
8599:     :cond_0
8600:     iput-object v5, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingRecoverableRendererError:Landroidx/media3/exoplayer/ExoPlaybackException;
8601: 
8602:     .line 2084
8603:     invoke-direct {v1, v3, v4}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->updateRebufferingState(ZZ)V
8604: 
8605:     .line 2085
8606:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
8607: 
8608:     invoke-virtual {v0}, Landroidx/media3/exoplayer/DefaultMediaClock;->stop()V
8609: 
8610:     const-wide v6, 0xe8d4a51000L
8611: 
8612:     .line 2086
8613:     iput-wide v6, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
8614: 
8615:     .line 2088
8616:     :try_start_0
8617:     invoke-direct {v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->disableRenderers()V
8618:     :try_end_0
8619:     .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
8620:     .catch Landroidx/media3/exoplayer/ExoPlaybackException; {:try_start_0 .. :try_end_0} :catch_0
8621: 
8622:     goto :goto_1
8623: 
8624:     :catch_0
8625:     move-exception v0
8626: 

... satırlar 8631-8648 ...
8631: 
8632:     .line 2091
8633:     :goto_0
8634:     const-string v6, "Disable failed."
8635: 
8636:     invoke-static {v2, v6, v0}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
8637: 
8638:     :goto_1
8639:     if-eqz p1, :cond_1
8640: 
8641:     .line 2094
8642:     iget-object v6, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
8643: 
8644:     array-length v7, v6
8645: 
8646:     move v8, v3
8647: 
8648:     :goto_2

... satırlar 8650-8767 ...
8650: 
8651:     aget-object v0, v6, v8
8652: 
8653:     .line 2096
8654:     :try_start_1
8655:     invoke-virtual {v0}, Landroidx/media3/exoplayer/RendererHolder;->reset()V
8656:     :try_end_1
8657:     .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2
8658: 
8659:     goto :goto_3
8660: 
8661:     :catch_2
8662:     move-exception v0
8663: 
8664:     .line 2099
8665:     const-string v9, "Reset failed."
8666: 
8667:     invoke-static {v2, v9, v0}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
8668: 
8669:     :goto_3
8670:     add-int/lit8 v8, v8, 0x1
8671: 
8672:     goto :goto_2
8673: 
8674:     .line 2103
8675:     :cond_1
8676:     iput v3, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->enabledRendererCount:I
8677: 
8678:     .line 2105
8679:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8680: 
8681:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
8682: 
8683:     .line 2106
8684:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8685: 
8686:     iget-wide v6, v2, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
8687: 
8688:     .line 2108
8689:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8690: 
8691:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
8692: 
8693:     invoke-virtual {v2}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->isAd()Z
8694: 
8695:     move-result v2
8696: 
8697:     if-nez v2, :cond_3
8698: 
8699:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8700: 
8701:     iget-object v8, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
8702: 
8703:     invoke-static {v2, v8}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->isUsingPlaceholderPeriod(Landroidx/media3/exoplayer/PlaybackInfo;Landroidx/media3/common/Timeline$Period;)Z
8704: 
8705:     move-result v2
8706: 
8707:     if-eqz v2, :cond_2
8708: 
8709:     goto :goto_4
8710: 
8711:     .line 2110
8712:     :cond_2
8713:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8714: 
8715:     iget-wide v8, v2, Landroidx/media3/exoplayer/PlaybackInfo;->positionUs:J
8716: 
8717:     goto :goto_5
8718: 
8719:     .line 2109
8720:     :cond_3
8721:     :goto_4
8722:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8723: 
8724:     iget-wide v8, v2, Landroidx/media3/exoplayer/PlaybackInfo;->requestedContentPositionUs:J
8725: 
8726:     :goto_5
8727:     if-eqz p2, :cond_5
8728: 
8729:     .line 2113
8730:     iput-object v5, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingInitialSeekPosition:Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;
8731: 
8732:     .line 2114
8733:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8734: 
8735:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
8736: 
8737:     .line 2115
8738:     invoke-direct {v1, v0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->getPlaceholderFirstMediaPeriodPositionUs(Landroidx/media3/common/Timeline;)Landroid/util/Pair;
8739: 
8740:     move-result-object v0
8741: 
8742:     .line 2116
8743:     iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;
8744: 
8745:     check-cast v2, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
8746: 
8747:     .line 2117
8748:     iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;
8749: 
8750:     check-cast v0, Ljava/lang/Long;
8751: 
8752:     invoke-virtual {v0}, Ljava/lang/Long;->longValue()J
8753: 
8754:     move-result-wide v6
8755: 
8756:     .line 2119
8757:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8758: 
8759:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->periodId:Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
8760: 
8761:     invoke-virtual {v2, v0}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->equals(Ljava/lang/Object;)Z
8762: 
8763:     move-result v0
8764: 
8765:     const-wide v8, -0x7fffffffffffffffL    # -4.9E-324
8766: 
8767:     if-nez v0, :cond_4

... satırlar 8780-8866 ...
8780:     move-wide v11, v6
8781: 
8782:     move-wide v9, v8
8783: 
8784:     .line 2124
8785:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
8786: 
8787:     invoke-virtual {v2}, Landroidx/media3/exoplayer/MediaPeriodQueue;->clear()V
8788: 
8789:     .line 2125
8790:     iput-boolean v3, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shouldContinueLoading:Z
8791: 
8792:     .line 2127
8793:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8794: 
8795:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
8796: 
8797:     if-eqz p3, :cond_6
8798: 
8799:     .line 2128
8800:     instance-of v3, v2, Landroidx/media3/exoplayer/PlaylistTimeline;
8801: 
8802:     if-eqz v3, :cond_6
8803: 
8804:     .line 2131
8805:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8806: 
8807:     iget-object v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->timeline:Landroidx/media3/common/Timeline;
8808: 
8809:     check-cast v2, Landroidx/media3/exoplayer/PlaylistTimeline;
8810: 
8811:     iget-object v3, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
8812: 
8813:     .line 2133
8814:     invoke-virtual {v3}, Landroidx/media3/exoplayer/MediaSourceList;->getShuffleOrder()Landroidx/media3/exoplayer/source/ShuffleOrder;
8815: 
8816:     move-result-object v3
8817: 
8818:     invoke-virtual {v2, v3}, Landroidx/media3/exoplayer/PlaylistTimeline;->copyWithPlaceholderTimeline(Landroidx/media3/exoplayer/source/ShuffleOrder;)Landroidx/media3/exoplayer/PlaylistTimeline;
8819: 
8820:     move-result-object v2
8821: 
8822:     .line 2134
8823:     iget v3, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->adGroupIndex:I
8824: 
8825:     const/4 v6, -0x1
8826: 
8827:     if-eq v3, v6, :cond_6
8828: 
8829:     .line 2135
8830:     iget-object v3, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
8831: 
8832:     iget-object v6, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
8833: 
8834:     invoke-virtual {v2, v3, v6}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
8835: 
8836:     .line 2136
8837:     iget-object v3, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
8838: 
8839:     iget v3, v3, Landroidx/media3/common/Timeline$Period;->windowIndex:I
8840: 
8841:     iget-object v6, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
8842: 
8843:     invoke-virtual {v2, v3, v6}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;
8844: 
8845:     move-result-object v3
8846: 
8847:     invoke-virtual {v3}, Landroidx/media3/common/Timeline$Window;->isLive()Z
8848: 
8849:     move-result v3
8850: 
8851:     if-eqz v3, :cond_6
8852: 
8853:     .line 2140
8854:     new-instance v3, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;
8855: 
8856:     iget-object v6, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;
8857: 
8858:     iget-wide v7, v0, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->windowSequenceNumber:J
8859: 
8860:     invoke-direct {v3, v6, v7, v8}, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;-><init>(Ljava/lang/Object;J)V
8861: 
8862:     move-object v7, v2
8863: 
8864:     move-object v8, v3
8865: 
8866:     goto :goto_7

... satırlar 8870-8925 ...
8870: 
8871:     move-object v7, v2
8872: 
8873:     .line 2145
8874:     :goto_7
8875:     new-instance v6, Landroidx/media3/exoplayer/PlaybackInfo;
8876: 
8877:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8878: 
8879:     iget v13, v0, Landroidx/media3/exoplayer/PlaybackInfo;->playbackState:I
8880: 
8881:     if-eqz p4, :cond_7
8882: 
8883:     goto :goto_8
8884: 
8885:     .line 2152
8886:     :cond_7
8887:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8888: 
8889:     iget-object v5, v0, Landroidx/media3/exoplayer/PlaybackInfo;->playbackError:Landroidx/media3/exoplayer/ExoPlaybackException;
8890: 
8891:     :goto_8
8892:     move-object v14, v5
8893: 
8894:     if-eqz v4, :cond_8
8895: 
8896:     .line 2154
8897:     sget-object v0, Landroidx/media3/exoplayer/source/TrackGroupArray;->EMPTY:Landroidx/media3/exoplayer/source/TrackGroupArray;
8898: 
8899:     goto :goto_9
8900: 
8901:     :cond_8
8902:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8903: 
8904:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->trackGroups:Landroidx/media3/exoplayer/source/TrackGroupArray;
8905: 
8906:     :goto_9
8907:     move-object/from16 v16, v0
8908: 
8909:     if-eqz v4, :cond_9
8910: 
8911:     .line 2155
8912:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->emptyTrackSelectorResult:Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
8913: 
8914:     goto :goto_a
8915: 
8916:     :cond_9
8917:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8918: 
8919:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->trackSelectorResult:Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;
8920: 
8921:     :goto_a
8922:     move-object/from16 v17, v0
8923: 
8924:     if-eqz v4, :cond_a
8925: 

... satırlar 8929-8961 ...
8929:     move-result-object v0
8930: 
8931:     goto :goto_b
8932: 
8933:     :cond_a
8934:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8935: 
8936:     iget-object v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->staticMetadata:Ljava/util/List;
8937: 
8938:     :goto_b
8939:     move-object/from16 v18, v0
8940: 
8941:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8942: 
8943:     iget-boolean v0, v0, Landroidx/media3/exoplayer/PlaybackInfo;->playWhenReady:Z
8944: 
8945:     iget-object v2, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8946: 
8947:     iget v2, v2, Landroidx/media3/exoplayer/PlaybackInfo;->playWhenReadyChangeReason:I
8948: 
8949:     iget-object v3, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8950: 
8951:     iget v3, v3, Landroidx/media3/exoplayer/PlaybackInfo;->playbackSuppressionReason:I
8952: 
8953:     iget-object v4, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8954: 
8955:     iget-object v4, v4, Landroidx/media3/exoplayer/PlaybackInfo;->playbackParameters:Landroidx/media3/common/PlaybackParameters;
8956: 
8957:     const-wide/16 v30, 0x0
8958: 
8959:     const/16 v32, 0x0
8960: 
8961:     const/4 v15, 0x0

... satırlar 8974-9052 ...
8974: 
8975:     move/from16 v22, v3
8976: 
8977:     move-object/from16 v23, v4
8978: 
8979:     invoke-direct/range {v6 .. v32}, Landroidx/media3/exoplayer/PlaybackInfo;-><init>(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;JJILandroidx/media3/exoplayer/ExoPlaybackException;ZLandroidx/media3/exoplayer/source/TrackGroupArray;Landroidx/media3/exoplayer/trackselection/TrackSelectorResult;Ljava/util/List;Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;ZIILandroidx/media3/common/PlaybackParameters;JJJJZ)V
8980: 
8981:     iput-object v6, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->playbackInfo:Landroidx/media3/exoplayer/PlaybackInfo;
8982: 
8983:     if-eqz p3, :cond_b
8984: 
8985:     .line 2168
8986:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
8987: 
8988:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->releasePreloadPool()V
8989: 
8990:     .line 2169
8991:     iget-object v0, v1, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaSourceList:Landroidx/media3/exoplayer/MediaSourceList;
8992: 
8993:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaSourceList;->release()V
8994: 
8995:     :cond_b
8996:     return-void
8997: .end method
8998: 
8999: .method private resetPendingPauseAtEndOfPeriod()V
9000:     .locals 1
9001: 
9002:     .line 3385
9003:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
9004: 
9005:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
9006: 
9007:     move-result-object v0
9008: 
9009:     if-eqz v0, :cond_0
9010: 
9011:     .line 3386
9012:     iget-object v0, v0, Landroidx/media3/exoplayer/MediaPeriodHolder;->info:Landroidx/media3/exoplayer/MediaPeriodInfo;
9013: 
9014:     iget-boolean v0, v0, Landroidx/media3/exoplayer/MediaPeriodInfo;->isLastInTimelineWindow:Z
9015: 
9016:     if-eqz v0, :cond_0
9017: 
9018:     iget-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pauseAtEndOfWindow:Z
9019: 
9020:     if-eqz v0, :cond_0
9021: 
9022:     const/4 v0, 0x1
9023: 
9024:     goto :goto_0
9025: 
9026:     :cond_0
9027:     const/4 v0, 0x0
9028: 
9029:     :goto_0
9030:     iput-boolean v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingPauseAtEndOfPeriod:Z
9031: 
9032:     return-void
9033: .end method
9034: 
9035: .method private resetRendererPosition(JZ)V
9036:     .locals 5
9037:     .annotation system Ldalvik/annotation/Throws;
9038:         value = {
9039:             Landroidx/media3/exoplayer/ExoPlaybackException;
9040:         }
9041:     .end annotation
9042: 
9043:     .line 1947
9044:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->queue:Landroidx/media3/exoplayer/MediaPeriodQueue;
9045: 
9046:     invoke-virtual {v0}, Landroidx/media3/exoplayer/MediaPeriodQueue;->getPlayingPeriod()Landroidx/media3/exoplayer/MediaPeriodHolder;
9047: 
9048:     move-result-object v0
9049: 
9050:     if-nez v0, :cond_0
9051: 
9052:     const-wide v1, 0xe8d4a51000L

... satırlar 9055-9143 ...
9055: 
9056:     goto :goto_0
9057: 
9058:     .line 1951
9059:     :cond_0
9060:     invoke-virtual {v0, p1, p2}, Landroidx/media3/exoplayer/MediaPeriodHolder;->toRendererTime(J)J
9061: 
9062:     move-result-wide p1
9063: 
9064:     :goto_0
9065:     iput-wide p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
9066: 
9067:     .line 1952
9068:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->mediaClock:Landroidx/media3/exoplayer/DefaultMediaClock;
9069: 
9070:     invoke-virtual {v1, p1, p2}, Landroidx/media3/exoplayer/DefaultMediaClock;->resetPosition(J)V
9071: 
9072:     .line 1953
9073:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->renderers:[Landroidx/media3/exoplayer/RendererHolder;
9074: 
9075:     array-length p2, p1
9076: 
9077:     const/4 v1, 0x0
9078: 
9079:     :goto_1
9080:     if-ge v1, p2, :cond_1
9081: 
9082:     aget-object v2, p1, v1
9083: 
9084:     .line 1954
9085:     iget-wide v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->rendererPositionUs:J
9086: 
9087:     invoke-virtual {v2, v0, v3, v4, p3}, Landroidx/media3/exoplayer/RendererHolder;->resetPosition(Landroidx/media3/exoplayer/MediaPeriodHolder;JZ)V
9088: 
9089:     add-int/lit8 v1, v1, 0x1
9090: 
9091:     goto :goto_1
9092: 
9093:     .line 1957
9094:     :cond_1
9095:     invoke-direct {p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->notifyTrackSelectionDiscontinuity()V
9096: 
9097:     return-void
9098: .end method
9099: 
9100: .method private static resolvePendingMessageEndOfStreamPosition(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;Landroidx/media3/common/Timeline$Window;Landroidx/media3/common/Timeline$Period;)V
9101:     .locals 4
9102: 
9103:     .line 4293
9104:     iget-object v0, p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;
9105: 
9106:     invoke-virtual {p0, v0, p3}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
9107: 
9108:     move-result-object v0
9109: 
9110:     iget v0, v0, Landroidx/media3/common/Timeline$Period;->windowIndex:I
9111: 
9112:     .line 4294
9113:     invoke-virtual {p0, v0, p2}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;
9114: 
9115:     move-result-object p2
9116: 
9117:     iget p2, p2, Landroidx/media3/common/Timeline$Window;->lastPeriodIndex:I
9118: 
9119:     const/4 v0, 0x1
9120: 
9121:     .line 4295
9122:     invoke-virtual {p0, p2, p3, v0}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;Z)Landroidx/media3/common/Timeline$Period;
9123: 
9124:     move-result-object p0
9125: 
9126:     iget-object p0, p0, Landroidx/media3/common/Timeline$Period;->uid:Ljava/lang/Object;
9127: 
9128:     .line 4296
9129:     iget-wide v0, p3, Landroidx/media3/common/Timeline$Period;->durationUs:J
9130: 
9131:     const-wide v2, -0x7fffffffffffffffL    # -4.9E-324
9132: 
9133:     cmp-long v0, v0, v2
9134: 
9135:     if-eqz v0, :cond_0
9136: 
9137:     iget-wide v0, p3, Landroidx/media3/common/Timeline$Period;->durationUs:J
9138: 
9139:     const-wide/16 v2, 0x1
9140: 
9141:     sub-long/2addr v0, v2
9142: 
9143:     goto :goto_0

... satırlar 9145-9178 ...
9145:     :cond_0
9146:     const-wide v0, 0x7fffffffffffffffL
9147: 
9148:     .line 4297
9149:     :goto_0
9150:     invoke-virtual {p1, p2, v0, v1, p0}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->setResolvedPosition(IJLjava/lang/Object;)V
9151: 
9152:     return-void
9153: .end method
9154: 
9155: .method private static resolvePendingMessagePosition(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;Landroidx/media3/common/Timeline;Landroidx/media3/common/Timeline;IZLandroidx/media3/common/Timeline$Window;Landroidx/media3/common/Timeline$Period;)Z
9156:     .locals 11
9157: 
9158:     .line 4225
9159:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;
9160: 
9161:     const/4 v7, 0x0
9162: 
9163:     const/4 v8, 0x1
9164: 
9165:     const-wide/high16 v9, -0x8000000000000000L
9166: 
9167:     if-nez v0, :cond_3
9168: 
9169:     .line 4228
9170:     iget-object p2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
9171: 
9172:     invoke-virtual {p2}, Landroidx/media3/exoplayer/PlayerMessage;->getPositionMs()J
9173: 
9174:     move-result-wide v0
9175: 
9176:     cmp-long p2, v0, v9
9177: 
9178:     if-nez p2, :cond_0

... satırlar 9181-9220 ...
9181: 
9182:     goto :goto_0
9183: 
9184:     .line 4230
9185:     :cond_0
9186:     iget-object p2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
9187: 
9188:     invoke-virtual {p2}, Landroidx/media3/exoplayer/PlayerMessage;->getPositionMs()J
9189: 
9190:     move-result-wide v0
9191: 
9192:     invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->msToUs(J)J
9193: 
9194:     move-result-wide v0
9195: 
9196:     .line 4232
9197:     :goto_0
9198:     new-instance p2, Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;
9199: 
9200:     iget-object v2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
9201: 
9202:     .line 4236
9203:     invoke-virtual {v2}, Landroidx/media3/exoplayer/PlayerMessage;->getTimeline()Landroidx/media3/common/Timeline;
9204: 
9205:     move-result-object v2
9206: 
9207:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
9208: 
9209:     .line 4237
9210:     invoke-virtual {v3}, Landroidx/media3/exoplayer/PlayerMessage;->getMediaItemIndex()I
9211: 
9212:     move-result v3
9213: 
9214:     invoke-direct {p2, v2, v3, v0, v1}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;-><init>(Landroidx/media3/common/Timeline;IJ)V
9215: 
9216:     const/4 v2, 0x0
9217: 
9218:     move-object v0, p1
9219: 
9220:     move-object v1, p2

... satırlar 9226-9237 ...
9226:     move-object/from16 v5, p5
9227: 
9228:     move-object/from16 v6, p6
9229: 
9230:     .line 4233
9231:     invoke-static/range {v0 .. v6}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resolveSeekPositionUs(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/ExoPlayerImplInternal$SeekPosition;ZIZLandroidx/media3/common/Timeline$Window;Landroidx/media3/common/Timeline$Period;)Landroid/util/Pair;
9232: 
9233:     move-result-object p2
9234: 
9235:     move-object v1, v5
9236: 
9237:     move-object v2, v6

... satırlar 9243-9254 ...
9243:     .line 4247
9244:     :cond_1
9245:     iget-object v3, p2, Landroid/util/Pair;->first:Ljava/lang/Object;
9246: 
9247:     .line 4248
9248:     invoke-virtual {p1, v3}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I
9249: 
9250:     move-result v3
9251: 
9252:     iget-object v4, p2, Landroid/util/Pair;->second:Ljava/lang/Object;
9253: 
9254:     check-cast v4, Ljava/lang/Long;

... satırlar 9259-9387 ...
9259:     move-result-wide v4
9260: 
9261:     iget-object p2, p2, Landroid/util/Pair;->first:Ljava/lang/Object;
9262: 
9263:     .line 4247
9264:     invoke-virtual {p0, v3, v4, v5, p2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->setResolvedPosition(IJLjava/lang/Object;)V
9265: 
9266:     .line 4251
9267:     iget-object p2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
9268: 
9269:     invoke-virtual {p2}, Landroidx/media3/exoplayer/PlayerMessage;->getPositionMs()J
9270: 
9271:     move-result-wide v3
9272: 
9273:     cmp-long p2, v3, v9
9274: 
9275:     if-nez p2, :cond_2
9276: 
9277:     .line 4252
9278:     invoke-static {p1, p0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resolvePendingMessageEndOfStreamPosition(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;Landroidx/media3/common/Timeline$Window;Landroidx/media3/common/Timeline$Period;)V
9279: 
9280:     :cond_2
9281:     return v8
9282: 
9283:     :cond_3
9284:     move-object/from16 v1, p5
9285: 
9286:     move-object/from16 v2, p6
9287: 
9288:     .line 4257
9289:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;
9290: 
9291:     invoke-virtual {p1, v3}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I
9292: 
9293:     move-result v3
9294: 
9295:     const/4 v4, -0x1
9296: 
9297:     if-ne v3, v4, :cond_4
9298: 
9299:     return v7
9300: 
9301:     .line 4261
9302:     :cond_4
9303:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
9304: 
9305:     invoke-virtual {v4}, Landroidx/media3/exoplayer/PlayerMessage;->getPositionMs()J
9306: 
9307:     move-result-wide v4
9308: 
9309:     cmp-long v4, v4, v9
9310: 
9311:     if-nez v4, :cond_5
9312: 
9313:     .line 4263
9314:     invoke-static {p1, p0, v1, v2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resolvePendingMessageEndOfStreamPosition(Landroidx/media3/common/Timeline;Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;Landroidx/media3/common/Timeline$Window;Landroidx/media3/common/Timeline$Period;)V
9315: 
9316:     return v8
9317: 
9318:     .line 4266
9319:     :cond_5
9320:     iput v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodIndex:I
9321: 
9322:     .line 4267
9323:     iget-object v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;
9324: 
9325:     invoke-virtual {p2, v3, v2}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
9326: 
9327:     .line 4268
9328:     iget-boolean v3, v2, Landroidx/media3/common/Timeline$Period;->isPlaceholder:Z
9329: 
9330:     if-eqz v3, :cond_6
9331: 
9332:     iget v3, v2, Landroidx/media3/common/Timeline$Period;->windowIndex:I
9333: 
9334:     .line 4269
9335:     invoke-virtual {p2, v3, v1}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;
9336: 
9337:     move-result-object v3
9338: 
9339:     iget v3, v3, Landroidx/media3/common/Timeline$Window;->firstPeriodIndex:I
9340: 
9341:     iget-object v4, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;
9342: 
9343:     .line 4270
9344:     invoke-virtual {p2, v4}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I
9345: 
9346:     move-result p2
9347: 
9348:     if-ne v3, p2, :cond_6
9349: 
9350:     .line 4274
9351:     iget-wide v3, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodTimeUs:J
9352: 
9353:     .line 4275
9354:     invoke-virtual {v2}, Landroidx/media3/common/Timeline$Period;->getPositionInWindowUs()J
9355: 
9356:     move-result-wide v5
9357: 
9358:     add-long v4, v3, v5
9359: 
9360:     .line 4276
9361:     iget-object p2, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->resolvedPeriodUid:Ljava/lang/Object;
9362: 
9363:     .line 4277
9364:     invoke-virtual {p1, p2, v2}, Landroidx/media3/common/Timeline;->getPeriodByUid(Ljava/lang/Object;Landroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;
9365: 
9366:     move-result-object p2
9367: 
9368:     iget v3, p2, Landroidx/media3/common/Timeline$Period;->windowIndex:I
9369: 
9370:     move-object v0, p1
9371: 
9372:     .line 4279
9373:     invoke-virtual/range {v0 .. v5}, Landroidx/media3/common/Timeline;->getPeriodPositionUs(Landroidx/media3/common/Timeline$Window;Landroidx/media3/common/Timeline$Period;IJ)Landroid/util/Pair;
9374: 
9375:     move-result-object p2
9376: 
9377:     .line 4280
9378:     iget-object v1, p2, Landroid/util/Pair;->first:Ljava/lang/Object;
9379: 
9380:     .line 4281
9381:     invoke-virtual {p1, v1}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I
9382: 
9383:     move-result p1
9384: 
9385:     iget-object v0, p2, Landroid/util/Pair;->second:Ljava/lang/Object;
9386: 
9387:     check-cast v0, Ljava/lang/Long;

... satırlar 9392-9487 ...
9392:     move-result-wide v0
9393: 
9394:     iget-object p2, p2, Landroid/util/Pair;->first:Ljava/lang/Object;
9395: 
9396:     .line 4280
9397:     invoke-virtual {p0, p1, v0, v1, p2}, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->setResolvedPosition(IJLjava/lang/Object;)V
9398: 
9399:     :cond_6
9400:     return v8
9401: .end method
9402: 
9403: .method private resolvePendingMessagePositions(Landroidx/media3/common/Timeline;Landroidx/media3/common/Timeline;)V
9404:     .locals 9
9405: 
9406:     .line 2272
9407:     invoke-virtual {p1}, Landroidx/media3/common/Timeline;->isEmpty()Z
9408: 
9409:     move-result v0
9410: 
9411:     if-eqz v0, :cond_0
9412: 
9413:     invoke-virtual {p2}, Landroidx/media3/common/Timeline;->isEmpty()Z
9414: 
9415:     move-result v0
9416: 
9417:     if-eqz v0, :cond_0
9418: 
9419:     return-void
9420: 
9421:     .line 2276
9422:     :cond_0
9423:     iget-object v0, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
9424: 
9425:     invoke-virtual {v0}, Ljava/util/ArrayList;->size()I
9426: 
9427:     move-result v0
9428: 
9429:     add-int/lit8 v0, v0, -0x1
9430: 
9431:     :goto_0
9432:     if-ltz v0, :cond_2
9433: 
9434:     .line 2277
9435:     iget-object v1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
9436: 
9437:     .line 2278
9438:     invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
9439: 
9440:     move-result-object v1
9441: 
9442:     move-object v2, v1
9443: 
9444:     check-cast v2, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;
9445: 
9446:     iget v5, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->repeatMode:I
9447: 
9448:     iget-boolean v6, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->shuffleModeEnabled:Z
9449: 
9450:     iget-object v7, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->window:Landroidx/media3/common/Timeline$Window;
9451: 
9452:     iget-object v8, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->period:Landroidx/media3/common/Timeline$Period;
9453: 
9454:     move-object v3, p1
9455: 
9456:     move-object v4, p2
9457: 
9458:     .line 2277
9459:     invoke-static/range {v2 .. v8}, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->resolvePendingMessagePosition(Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;Landroidx/media3/common/Timeline;Landroidx/media3/common/Timeline;IZLandroidx/media3/common/Timeline$Window;Landroidx/media3/common/Timeline$Period;)Z
9460: 
9461:     move-result p1
9462: 
9463:     if-nez p1, :cond_1
9464: 
9465:     .line 2286
9466:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
9467: 
9468:     invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
9469: 
9470:     move-result-object p1
9471: 
9472:     check-cast p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;
9473: 
9474:     iget-object p1, p1, Landroidx/media3/exoplayer/ExoPlayerImplInternal$PendingMessageInfo;->message:Landroidx/media3/exoplayer/PlayerMessage;
9475: 
9476:     const/4 p2, 0x0
9477: 
9478:     invoke-virtual {p1, p2}, Landroidx/media3/exoplayer/PlayerMessage;->markAsProcessed(Z)V
9479: 
9480:     .line 2287
9481:     iget-object p1, p0, Landroidx/media3/exoplayer/ExoPlayerImplInternal;->pendingMessages:Ljava/util/ArrayList;
9482: 
9483:     invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
9484: 
9485:     :cond_1
9486:     add-int/lit8 v0, v0, -0x1
9487: 

... satırlar 9491-9540 ...
9491: 
9492:     goto :goto_0
9493: 
9494:     .line 2291
9495:     :cond_
[Dosya bölümü boyut sınırı nedeniyle kısaltıldı]


## MANIFEST: 03-jadx/split_config.xxhdpi/resources/AndroidManifest.xml
```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    android:versionCode="54"
    android:splitTypes="base__density"
    package="com.gunes.tv"
    split="config.xxhdpi">
    <application
        android:hasCode="false"
        android:extractNativeLibs="false">
        <meta-data
            android:name="com.android.vending.derived.apk.id"
            android:value="3"/>
    </application>
</manifest>

```


## MANIFEST: 03-jadx/split_config.tr/resources/AndroidManifest.xml
```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    android:versionCode="54"
    android:splitTypes=""
    package="com.gunes.tv"
    split="config.tr">
    <application
        android:hasCode="false"
        android:extractNativeLibs="false">
        <meta-data
            android:name="com.android.vending.derived.apk.id"
            android:value="3"/>
    </application>
</manifest>

```


## MANIFEST: 03-jadx/split_config.arm64_v8a/resources/AndroidManifest.xml
```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    android:versionCode="54"
    android:splitTypes="base__abi"
    package="com.gunes.tv"
    split="config.arm64_v8a">
    <application
        android:hasCode="false"
        android:extractNativeLibs="false">
        <meta-data
            android:name="com.android.vending.derived.apk.id"
            android:value="3"/>
    </application>
</manifest>

```


## MANIFEST: 03-jadx/base/resources/AndroidManifest.xml
```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    android:versionCode="54"
    android:versionName="5.4"
    android:compileSdkVersion="36"
    android:compileSdkVersionCodename="16"
    android:requiredSplitTypes="base__abi,base__density"
    android:splitTypes=""
    package="com.gunes.tv"
    platformBuildVersionCode="36"
    platformBuildVersionName="16">
    <uses-sdk
        android:minSdkVersion="24"
        android:targetSdkVersion="36"/>
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
    <uses-permission android:name="android.permission.ACCESS_WIFI_STATE"/>
    <uses-permission android:name="android.permission.CHANGE_WIFI_MULTICAST_STATE"/>
    <uses-permission android:name="android.permission.RECORD_AUDIO"/>
    <uses-permission android:name="com.google.android.gms.permission.AD_ID"/>
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_CONNECTED_DEVICE"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_DATA_SYNC"/>
    <uses-permission android:name="android.permission.CHANGE_NETWORK_STATE"/>
    <uses-permission android:name="android.permission.WAKE_LOCK"/>
    <uses-permission android:name="com.android.providers.tv.permission.READ_EPG_DATA"/>
    <uses-permission android:name="com.android.providers.tv.permission.WRITE_EPG_DATA"/>
    <uses-permission
        android:name="android.permission.READ_EXTERNAL_STORAGE"
        android:maxSdkVersion="32"/>
    <uses-permission
        android:name="android.permission.WRITE_EXTERNAL_STORAGE"
        android:maxSdkVersion="29"/>
    <uses-feature
        android:name="android.hardware.touchscreen"
        android:required="false"/>
    <uses-feature
        android:name="android.software.leanback"
        android:required="false"/>
    <uses-feature
        android:name="android.hardware.microphone"
        android:required="false"/>
    <uses-feature
        android:name="android.hardware.wifi"
        android:required="false"/>
    <queries>
        <package android:name="app.sundnsguard"/>
        <intent>
            <action android:name="android.speech.action.RECOGNIZE_SPEECH"/>
        </intent>
        <package android:name="com.google.android.gms.policy_cast_dynamite"/>
        <intent>
            <action android:name="android.intent.action.VIEW"/>
            <category android:name="android.intent.category.BROWSABLE"/>
            <data android:scheme="https"/>
        </intent>
        <intent>
            <action android:name="android.support.customtabs.action.CustomTabsService"/>
        </intent>
        <intent>
            <action android:name="android.intent.action.INSERT"/>
            <data android:mimeType="vnd.android.cursor.dir/event"/>
        </intent>
        <intent>
            <action android:name="android.intent.action.VIEW"/>
            <data android:scheme="sms"/>
        </intent>
        <intent>
            <action android:name="android.intent.action.DIAL"/>
            <data android:path="tel:"/>
        </intent>
        <intent>
            <action android:name="com.android.vending.billing.InAppBillingService.BIND"/>
        </intent>
        <intent>
            <action android:name="com.google.android.apps.play.billingtestcompanion.BillingOverrideService.BIND"/>
        </intent>
    </queries>
    <uses-permission android:name="android.permission.ACCESS_ADSERVICES_AD_ID"/>
    <uses-permission android:name="android.permission.ACCESS_ADSERVICES_ATTRIBUTION"/>
    <uses-permission android:name="android.permission.ACCESS_ADSERVICES_TOPICS"/>
    <uses-permission android:name="com.google.android.c2dm.permission.RECEIVE"/>
    <uses-permission android:name="android.permission.HIGH_SAMPLING_RATE_SENSORS"/>
    <uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS"/>
    <uses-feature
        android:name="android.hardware.location"
        android:required="false"/>
    <uses-feature
        android:name="android.hardware.location.gps"
        android:required="false"/>
    <uses-feature
        android:name="android.hardware.camera"
        android:required="false"/>
    <uses-feature
        android:name="android.hardware.camera.autofocus"
        android:required="false"/>
    <uses-feature
        android:name="android.hardware.audio.low_latency"
        android:required="false"/>
    <uses-feature
        android:name="android.hardware.camera.any"
        android:required="false"/>
    <uses-feature
        android:glEsVersion="0x20000"
        android:required="true"/>
    <uses-permission android:name="com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE"/>
    <uses-permission android:name="com.android.vending.BILLING"/>
    <permission
        android:name="com.gunes.tv.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"
        android:protectionLevel="signature"/>
    <uses-permission android:name="com.gunes.tv.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"/>
    <application
        android:theme="@style/AppTheme"
        android:label="@string/app_name"
        android:icon="@mipmap/ic_launcher"
        android:name="com.pairip.application.Application"
        android:allowBackup="true"
        android:hardwareAccelerated="true"
        android:largeHeap="true"
        android:supportsRtl="true"
        android:banner="@drawable/tv_banner"
        android:extractNativeLibs="false"
        android:fullBackupContent="@xml/backup_rules"
        android:usesCleartextTraffic="true"
        android:roundIcon="@mipmap/ic_launcher_round"
        android:appComponentFactory="androidx.core.app.CoreComponentFactory"
        android:requestLegacyExternalStorage="true"
        android:dataExtractionRules="@xml/data_extraction_rules">
        <meta-data
            android:name="com.google.android.gms.ads.APPLICATION_ID"
            android:value="ca-app-pub-8301598296331010~1915170753"/>
        <meta-data
            android:name="com.google.android.gms.cast.framework.OPTIONS_PROVIDER_CLASS_NAME"
            android:value="com.gunes.tv.CastOptionsProvider"/>
        <meta-data
            android:name="firebase_analytics_collection_enabled"
            android:value="true"/>
        <meta-data
            android:name="firebase_crashlytics_collection_enabled"
            android:value="false"/>
        <meta-data
            android:name="firebase_performance_collection_enabled"
            android:value="false"/>
        <meta-data
            android:name="com.google.firebase.messaging.default_notification_icon"
            android:resource="@drawable/ic_notif_small"/>
        <meta-data
            android:name="com.google.firebase.messaging.default_notification_channel_id"
            android:value="announcement_channel"/>
        <activity
            android:theme="@style/AppTheme.Splash"
            android:label="@string/app_name"
            android:name="com.gunes.tv.SplashActivity"
            android:exported="true"
            android:configChanges="screenSize|uiMode|orientation">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
                <category android:name="android.intent.category.LEANBACK_LAUNCHER"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <category android:name="android.intent.category.BROWSABLE"/>
                <data android:scheme="gunestv"/>
            </intent-filter>
        </activity>
        <activity
            android:theme="@style/AppTheme.InterstitialAdHost"
            android:name="com.gunes.tv.InterstitialAdHostActivity"
            android:exported="false"
            android:taskAffinity="com.gunes.tv.ad"
            android:excludeFromRecents="true"
            android:launchMode="singleTask"
            android:configChanges="smallestScreenSize|screenSize|uiMode|screenLayout|orientation"
            android:resizeableActivity="true"
            android:supportsPictureInPicture="false"/>
        <activity
            android:label="@string/app_name"
            android:name="com.gunes.tv.MainActivity"
            android:exported="true"
            android:launchMode="singleTask"
            android:configChanges="smallestScreenSize|screenSize|uiMode|screenLayout|orientation"
            android:windowSoftInputMode="adjustResize"
            android:resizeableActivity="true"
            android:supportsPictureInPicture="true">
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data
                    android:mimeType="video/*"
                    android:scheme="content"/>
                <data
                    android:mimeType="video/*"
                    android:scheme="file"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data
                    android:mimeType="application/json"
                    android:scheme="content"/>
                <data
                    android:mimeType="application/json"
                    android:scheme="file"/>
                <data
                    android:mimeType="text/json"
                    android:scheme="content"/>
                <data
                    android:mimeType="text/json"
                    android:scheme="file"/>
                <data
                    android:mimeType="text/plain"
                    android:scheme="content"/>
                <data
                    android:mimeType="text/plain"
                    android:scheme="file"/>
                <data
                    android:mimeType="application/vnd.apple.mpegurl"
                    android:scheme="content"/>
                <data
                    android:mimeType="application/vnd.apple.mpegurl"
                    android:scheme="file"/>
                <data
                    android:mimeType="application/x-mpegurl"
                    android:scheme="content"/>
                <data
                    android:mimeType="application/x-mpegurl"
                    android:scheme="file"/>
                <data
                    android:mimeType="application/mpegurl"
                    android:scheme="content"/>
                <data
                    android:mimeType="application/mpegurl"
                    android:scheme="file"/>
                <data
                    android:mimeType="audio/mpegurl"
                    android:scheme="content"/>
                <data
                    android:mimeType="audio/mpegurl"
                    android:scheme="file"/>
                <data
                    android:mimeType="audio/x-mpegurl"
                    android:scheme="content"/>
                <data
                    android:mimeType="audio/x-mpegurl"
                    android:scheme="file"/>
                <data
                    android:mimeType="audio/m3u"
                    android:scheme="content"/>
                <data
                    android:mimeType="audio/m3u"
                    android:scheme="file"/>
                <data
                    android:mimeType="audio/x-m3u"
                    android:scheme="content"/>
                <data
                    android:mimeType="audio/x-m3u"
    
```


## MANIFEST: 02-apktool/base/AndroidManifest.xml
```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" android:compileSdkVersion="36" android:compileSdkVersionCodename="16" android:requiredSplitTypes="base__abi,base__density" android:splitTypes="" package="com.gunes.tv" platformBuildVersionCode="36" platformBuildVersionName="16">
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
    <uses-permission android:name="android.permission.ACCESS_WIFI_STATE"/>
    <uses-permission android:name="android.permission.CHANGE_WIFI_MULTICAST_STATE"/>
    <uses-permission android:name="android.permission.RECORD_AUDIO"/>
    <uses-permission android:name="com.google.android.gms.permission.AD_ID"/>
    <uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_CONNECTED_DEVICE"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE_DATA_SYNC"/>
    <uses-permission android:name="android.permission.CHANGE_NETWORK_STATE"/>
    <uses-permission android:name="android.permission.WAKE_LOCK"/>
    <uses-permission android:name="com.android.providers.tv.permission.READ_EPG_DATA"/>
    <uses-permission android:name="com.android.providers.tv.permission.WRITE_EPG_DATA"/>
    <uses-permission android:maxSdkVersion="32" android:name="android.permission.READ_EXTERNAL_STORAGE"/>
    <uses-permission android:maxSdkVersion="29" android:name="android.permission.WRITE_EXTERNAL_STORAGE"/>
    <uses-feature android:name="android.hardware.touchscreen" android:required="false"/>
    <uses-feature android:name="android.software.leanback" android:required="false"/>
    <uses-feature android:name="android.hardware.microphone" android:required="false"/>
    <uses-feature android:name="android.hardware.wifi" android:required="false"/>
    <queries>
        <package android:name="app.sundnsguard"/>
        <intent>
            <action android:name="android.speech.action.RECOGNIZE_SPEECH"/>
        </intent>
        <package android:name="com.google.android.gms.policy_cast_dynamite"/>
        <intent>
            <action android:name="android.intent.action.VIEW"/>
            <category android:name="android.intent.category.BROWSABLE"/>
            <data android:scheme="https"/>
        </intent>
        <intent>
            <action android:name="android.support.customtabs.action.CustomTabsService"/>
        </intent>
        <intent>
            <action android:name="android.intent.action.INSERT"/>
            <data android:mimeType="vnd.android.cursor.dir/event"/>
        </intent>
        <intent>
            <action android:name="android.intent.action.VIEW"/>
            <data android:scheme="sms"/>
        </intent>
        <intent>
            <action android:name="android.intent.action.DIAL"/>
            <data android:path="tel:"/>
        </intent>
        <intent>
            <action android:name="com.android.vending.billing.InAppBillingService.BIND"/>
        </intent>
        <intent>
            <action android:name="com.google.android.apps.play.billingtestcompanion.BillingOverrideService.BIND"/>
        </intent>
    </queries>
    <uses-permission android:name="android.permission.ACCESS_ADSERVICES_AD_ID"/>
    <uses-permission android:name="android.permission.ACCESS_ADSERVICES_ATTRIBUTION"/>
    <uses-permission android:name="android.permission.ACCESS_ADSERVICES_TOPICS"/>
    <uses-permission android:name="com.google.android.c2dm.permission.RECEIVE"/>
    <uses-permission android:name="android.permission.HIGH_SAMPLING_RATE_SENSORS"/>
    <uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS"/>
    <uses-feature android:name="android.hardware.location" android:required="false"/>
    <uses-feature android:name="android.hardware.location.gps" android:required="false"/>
    <uses-feature android:name="android.hardware.camera" android:required="false"/>
    <uses-feature android:name="android.hardware.camera.autofocus" android:required="false"/>
    <uses-feature android:name="android.hardware.audio.low_latency" android:required="false"/>
    <uses-feature android:name="android.hardware.camera.any" android:required="false"/>
    <uses-feature android:glEsVersion="0x20000" android:required="true"/>
    <uses-permission android:name="com.google.android.finsky.permission.BIND_GET_INSTALL_REFERRER_SERVICE"/>
    <uses-permission android:name="com.android.vending.BILLING"/>
    <permission android:name="com.gunes.tv.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION" android:protectionLevel="signature"/>
    <uses-permission android:name="com.gunes.tv.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION"/>
    <application android:allowBackup="true" android:appComponentFactory="androidx.core.app.CoreComponentFactory" android:banner="@drawable/tv_banner" android:dataExtractionRules="@xml/data_extraction_rules" android:extractNativeLibs="false" android:fullBackupContent="@xml/backup_rules" android:hardwareAccelerated="true" android:icon="@mipmap/ic_launcher" android:label="@string/app_name" android:largeHeap="true" android:name="com.pairip.application.Application" android:requestLegacyExternalStorage="true" android:roundIcon="@mipmap/ic_launcher_round" android:supportsRtl="true" android:theme="@style/AppTheme" android:usesCleartextTraffic="true">
        <meta-data android:name="com.google.android.gms.ads.APPLICATION_ID" android:value="ca-app-pub-8301598296331010~1915170753"/>
        <meta-data android:name="com.google.android.gms.cast.framework.OPTIONS_PROVIDER_CLASS_NAME" android:value="com.gunes.tv.CastOptionsProvider"/>
        <meta-data android:name="firebase_analytics_collection_enabled" android:value="true"/>
        <meta-data android:name="firebase_crashlytics_collection_enabled" android:value="false"/>
        <meta-data android:name="firebase_performance_collection_enabled" android:value="false"/>
        <meta-data android:name="com.google.firebase.messaging.default_notification_icon" android:resource="@drawable/ic_notif_small"/>
        <meta-data android:name="com.google.firebase.messaging.default_notification_channel_id" android:value="announcement_channel"/>
        <activity android:configChanges="orientation|uiMode|screenSize" android:exported="true" android:label="@string/app_name" android:name="com.gunes.tv.SplashActivity" android:theme="@style/AppTheme.Splash">
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
                <category android:name="android.intent.category.LEANBACK_LAUNCHER"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <category android:name="android.intent.category.BROWSABLE"/>
                <data android:scheme="gunestv"/>
            </intent-filter>
        </activity>
        <activity android:configChanges="orientation|screenLayout|uiMode|screenSize|smallestScreenSize" android:excludeFromRecents="true" android:exported="false" android:launchMode="singleTask" android:name="com.gunes.tv.InterstitialAdHostActivity" android:resizeableActivity="true" android:supportsPictureInPicture="false" android:taskAffinity="com.gunes.tv.ad" android:theme="@style/AppTheme.InterstitialAdHost"/>
        <activity android:configChanges="orientation|screenLayout|uiMode|screenSize|smallestScreenSize" android:exported="true" android:label="@string/app_name" android:launchMode="singleTask" android:name="com.gunes.tv.MainActivity" android:resizeableActivity="true" android:supportsPictureInPicture="true" android:windowSoftInputMode="adjustResize">
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data android:mimeType="video/*" android:scheme="content"/>
                <data android:mimeType="video/*" android:scheme="file"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data android:mimeType="application/json" android:scheme="content"/>
                <data android:mimeType="application/json" android:scheme="file"/>
                <data android:mimeType="text/json" android:scheme="content"/>
                <data android:mimeType="text/json" android:scheme="file"/>
                <data android:mimeType="text/plain" android:scheme="content"/>
                <data android:mimeType="text/plain" android:scheme="file"/>
                <data android:mimeType="application/vnd.apple.mpegurl" android:scheme="content"/>
                <data android:mimeType="application/vnd.apple.mpegurl" android:scheme="file"/>
                <data android:mimeType="application/x-mpegurl" android:scheme="content"/>
                <data android:mimeType="application/x-mpegurl" android:scheme="file"/>
                <data android:mimeType="application/mpegurl" android:scheme="content"/>
                <data android:mimeType="application/mpegurl" android:scheme="file"/>
                <data android:mimeType="audio/mpegurl" android:scheme="content"/>
                <data android:mimeType="audio/mpegurl" android:scheme="file"/>
                <data android:mimeType="audio/x-mpegurl" android:scheme="content"/>
                <data android:mimeType="audio/x-mpegurl" android:scheme="file"/>
                <data android:mimeType="audio/m3u" android:scheme="content"/>
                <data android:mimeType="audio/m3u" android:scheme="file"/>
                <data android:mimeType="audio/x-m3u" android:scheme="content"/>
                <data android:mimeType="audio/x-m3u" android:scheme="file"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <data android:pathPattern=".*\\.m3u" android:scheme="content"/>
                <data android:pathPattern=".*\\.m3u8" android:scheme="content"/>
                <data android:pathPattern=".*\\.json" android:scheme="content"/>
                <data android:pathPattern=".*\\.m3u" android:scheme="file"/>
                <data android:pathPattern=".*\\.m3u8" android:scheme="file"/>
                <data android:pathPattern=".*\\.json" android:scheme="file"/>
            </intent-filter>
            <intent-filter>
                <action android:name="android.intent.action.VIEW"/>
                <category android:name="android.intent.category.DEFAULT"/>
                <category android:name="android.intent.category.BROWSABLE"/>
                <data android:pathPattern=".*\\.gunesbackup" android:scheme="content"/>
                <data android:pathPattern=".*\\.gunesbackup" android:scheme="file"/>
                <data android:mimeType="*/*" android:pathPattern=".*\\.gunesbackup" android:scheme="content"/>
                <data android:mimeType="*/*" android:pathPattern=".*\\.gunesbackup" android:scheme="file"/>
                <data android:mimeType="application/octet-stream" android:pathPattern=".*\\.gunesbackup" android:scheme="content"/>
                <data android:mimeType="application/zip" android:pathPattern=".*\\.gunesbackup" android:scheme="content"/>
            </intent-filter>
        </activity>
        <service android:exported="false" android:name="com.gunes.tv.VpnLifecycleService"/>
        <service android:exported="false" android:foreground
```


## MANIFEST: 02-apktool/split_config.arm64_v8a/AndroidManifest.xml
```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" android:splitTypes="base__abi" package="com.gunes.tv" split="config.arm64_v8a">
    <application android:extractNativeLibs="false" android:hasCode="false">
        <meta-data android:name="com.android.vending.derived.apk.id" android:value="3"/>
    </application>
</manifest>

```


## MANIFEST: 02-apktool/split_config.tr/AndroidManifest.xml
```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" android:splitTypes="" package="com.gunes.tv" split="config.tr">
    <application android:extractNativeLibs="false" android:hasCode="false">
        <meta-data android:name="com.android.vending.derived.apk.id" android:value="3"/>
    </application>
</manifest>

```


## MANIFEST: 02-apktool/split_config.xxhdpi/AndroidManifest.xml
```xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" android:splitTypes="base__density" package="com.gunes.tv" split="config.xxhdpi">
    <application android:extractNativeLibs="false" android:hasCode="false">
        <meta-data android:name="com.android.vending.derived.apk.id" android:value="3"/>
    </application>
</manifest>

```


## MANIFEST: 02-apktool/split_config.xxhdpi/original/AndroidManifest.xml
```xml
       T             `                 ,   F   l                 2  P           n a m e    h a s C o d e    v a l u e    v e r s i o n C o d e    e x t r a c t N a t i v e L i b s   
 s p l i t T y p e s    a n d r o i d    a p p l i c a t i o n   
 b a s e _ _ d e n s i t y   " c o m . a n d r o i d . v e n d i n g . d e r i v e d . a p k . i d    c o m . g u n e s . t v   
 c o n f i g . x x h d p i   * h t t p : / / s c h e m a s . a n d r o i d . c o m / a p k / r e s / a n d r o i d    m a n i f e s t   	 m e t a - d a t a    p a c k a g e    s p l i t            $ O                t       
                    6                    
     
               L                                            L                          	     	                                            
                 
```


## MANIFEST: 02-apktool/split_config.tr/original/AndroidManifest.xml
```xml
      0             `                 ,   F   l                    .           n a m e    h a s C o d e    v a l u e    v e r s i o n C o d e    e x t r a c t N a t i v e L i b s   
 s p l i t T y p e s        a n d r o i d    a p p l i c a t i o n   " c o m . a n d r o i d . v e n d i n g . d e r i v e d . a p k . i d    c o m . g u n e s . t v   	 c o n f i g . t r   * h t t p : / / s c h e m a s . a n d r o i d . c o m / a p k / r e s / a n d r o i d    m a n i f e s t   	 m e t a - d a t a    p a c k a g e    s p l i t          $ O                t       
                    6                    
     
               L                                            L                          	     	                                            
                 
```

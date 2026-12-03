package com.gunes.tv;

import android.media.MediaCodec;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaMuxer;
import android.util.Log;
import java.io.File;
import java.io.FileDescriptor;
import java.nio.ByteBuffer;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: MediaMuxerHelper.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u001e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\u000b\u001a\u00020\fJ\u001e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\tJ'\u0010\u000e\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\t2\f\u0010\u000f\u001a\b\u0012\u0004\u0012\u00020\u00110\u0010H\u0082\bJ\u0018\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0007H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lcom/gunes/tv/MediaMuxerHelper;", "", "<init>", "()V", "TAG", "", "muxVideoAndAudio", "", "videoFile", "Ljava/io/File;", "audioFile", "outputFd", "Ljava/io/FileDescriptor;", "outputFile", "muxInternal", "muxerFactory", "Lkotlin/Function0;", "Landroid/media/MediaMuxer;", "findTrackIndex", "", "extractor", "Landroid/media/MediaExtractor;", "isVideo", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class MediaMuxerHelper {
    public static final int $stable = 0;
    public static final MediaMuxerHelper INSTANCE = new MediaMuxerHelper();
    private static final String TAG = "MediaMuxerHelper";

    private MediaMuxerHelper() {
    }

    /* JADX WARN: Code duplicated, block: B:121:0x01f1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:131:0x0209 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:135:0x020e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:137:0x01fb A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:143:0x01f6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:145:0x0204 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:163:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:165:? A[RETURN, SYNTHETIC] */
    private final boolean muxInternal(File videoFile, File audioFile, Function0<MediaMuxer> muxerFactory) throws Throwable {
        MediaExtractor mediaExtractor;
        MediaExtractor mediaExtractor2;
        int i;
        ByteBuffer byteBuffer;
        long j;
        int i2 = 0;
        if (videoFile.exists()) {
            long j2 = 0;
            if (videoFile.length() != 0) {
                if (!audioFile.exists() || audioFile.length() == 0) {
                    Log.e(TAG, "Ses dosyası geçersiz veya boş: " + audioFile.getAbsolutePath());
                    return false;
                }
                MediaMuxer mediaMuxer = null;
                try {
                    MediaExtractor mediaExtractor3 = new MediaExtractor();
                    mediaExtractor3.setDataSource(videoFile.getAbsolutePath());
                    try {
                        mediaExtractor = new MediaExtractor();
                        mediaExtractor.setDataSource(audioFile.getAbsolutePath());
                        try {
                            int iFindTrackIndex = findTrackIndex(mediaExtractor3, true);
                            int iFindTrackIndex2 = findTrackIndex(mediaExtractor, false);
                            if (iFindTrackIndex < 0) {
                                Log.e(TAG, "Video track bulunamadı!");
                                try {
                                    mediaExtractor3.release();
                                } catch (Exception unused) {
                                }
                                try {
                                    mediaExtractor.release();
                                } catch (Exception unused2) {
                                }
                                return false;
                            }
                            if (iFindTrackIndex2 < 0) {
                                Log.e(TAG, "Ses track bulunamadı!");
                                try {
                                    mediaExtractor3.release();
                                } catch (Exception unused3) {
                                }
                                try {
                                    mediaExtractor.release();
                                } catch (Exception unused4) {
                                }
                                return false;
                            }
                            mediaExtractor3.selectTrack(iFindTrackIndex);
                            MediaFormat trackFormat = mediaExtractor3.getTrackFormat(iFindTrackIndex);
                            Intrinsics.checkNotNullExpressionValue(trackFormat, "getTrackFormat(...)");
                            mediaExtractor.selectTrack(iFindTrackIndex2);
                            MediaFormat trackFormat2 = mediaExtractor.getTrackFormat(iFindTrackIndex2);
                            Intrinsics.checkNotNullExpressionValue(trackFormat2, "getTrackFormat(...)");
                            Log.d(TAG, "Muxing başlatılıyor: Video Format = " + trackFormat + " | Audio Format = " + trackFormat2);
                            MediaMuxer mediaMuxerInvoke = muxerFactory.invoke();
                            try {
                                int iAddTrack = mediaMuxerInvoke.addTrack(trackFormat);
                                int iAddTrack2 = mediaMuxerInvoke.addTrack(trackFormat2);
                                mediaMuxerInvoke.start();
                                ByteBuffer byteBufferAllocateDirect = ByteBuffer.allocateDirect(1048576);
                                MediaCodec.BufferInfo bufferInfo = new MediaCodec.BufferInfo();
                                ByteBuffer byteBuffer2 = byteBufferAllocateDirect;
                                long jMin = Math.min(RangesKt.coerceAtLeast(mediaExtractor3.getSampleTime(), 0L), RangesKt.coerceAtLeast(mediaExtractor.getSampleTime(), 0L));
                                boolean z = true;
                                boolean z2 = true;
                                long j3 = 0;
                                long j4 = 0;
                                long j5 = 0;
                                while (true) {
                                    if (!z && !z2) {
                                        try {
                                            break;
                                        } catch (Exception e) {
                                            e = e;
                                            mediaMuxer = mediaMuxerInvoke;
                                            mediaExtractor2 = mediaExtractor3;
                                            Log.e(TAG, "MediaMuxer işlemi sırasında hata: " + e.getMessage(), e);
                                            if (mediaMuxer != null) {
                                                try {
                                                    mediaMuxer.release();
                                                } catch (Exception unused5) {
                                                }
                                            }
                                            if (mediaExtractor2 != null) {
                                                try {
                                                    mediaExtractor2.release();
                                                } catch (Exception unused6) {
                                                }
                                            }
                                            if (mediaExtractor != null) {
                                                return false;
                                            }
                                            try {
                                                mediaExtractor.release();
                                                return false;
                                            } catch (Exception unused7) {
                                                return false;
                                            }
                                        } catch (Throwable th) {
                                            th = th;
                                            mediaMuxer = mediaMuxerInvoke;
                                            mediaExtractor2 = mediaExtractor3;
                                            if (mediaMuxer != null) {
                                                mediaMuxer.release();
                                            }
                                            if (mediaExtractor2 != null) {
                                                mediaExtractor2.release();
                                            }
                                            if (mediaExtractor == null) {
                                                throw th;
                                            }
                                            mediaExtractor.release();
                                            throw th;
                                        }
                                    }
                                    try {
                                        if (!z) {
                                            i = i2;
                                        } else if (z2 && mediaExtractor3.getSampleTime() > mediaExtractor.getSampleTime()) {
                                            i = 0;
                                        } else {
                                            bufferInfo.offset = i2;
                                            ByteBuffer byteBuffer3 = byteBuffer2;
                                            long j6 = j2;
                                            bufferInfo.size = mediaExtractor3.readSampleData(byteBuffer3, i2);
                                            if (bufferInfo.size > 0) {
                                                mediaExtractor2 = mediaExtractor3;
                                                long jCoerceAtLeast = RangesKt.coerceAtLeast(mediaExtractor3.getSampleTime() - jMin, j5);
                                                bufferInfo.presentationTimeUs = jCoerceAtLeast;
                                                bufferInfo.flags = mediaExtractor2.getSampleFlags();
                                                mediaMuxerInvoke.writeSampleData(iAddTrack, byteBuffer3, bufferInfo);
                                                j2 = j6 + 1;
                                                mediaExtractor2.advance();
                                                byteBuffer2 = byteBuffer3;
                                                j5 = jCoerceAtLeast;
                                                mediaExtractor3 = mediaExtractor2;
                                                i2 = 0;
                                            } else {
                                                byteBuffer2 = byteBuffer3;
                                                j2 = j6;
                                                mediaExtractor3 = mediaExtractor3;
                                                i2 = 0;
                                                z = false;
                                            }
                                        }
                                        bufferInfo.offset = i;
                                        bufferInfo.size = mediaExtractor.readSampleData(byteBuffer, i);
                                        if (bufferInfo.size > 0) {
                                            j5 = j;
                                            long jCoerceAtLeast2 = RangesKt.coerceAtLeast(mediaExtractor.getSampleTime() - jMin, j4);
                                            bufferInfo.presentationTimeUs = jCoerceAtLeast2;
                                            bufferInfo.flags = mediaExtractor.getSampleFlags();
                                            mediaMuxerInvoke.writeSampleData(iAddTrack2, byteBuffer, bufferInfo);
                                            j3++;
                                            mediaExtractor.advance();
                                            byteBuffer2 = byteBuffer;
                                            j4 = jCoerceAtLeast2;
                                            j2 = j2;
                                            mediaExtractor3 = mediaExtractor2;
                                            i2 = 0;
                                        } else {
                                            j5 = j;
                                            byteBuffer2 = byteBuffer;
                                            j2 = j2;
                                            mediaExtractor3 = mediaExtractor2;
                                            i2 = 0;
                                            z2 = false;
                                        }
                                    } catch (Exception e2) {
                                        e = e2;
                                    } catch (Throwable th2) {
                                        th = th2;
                                        mediaMuxer = mediaMuxerInvoke;
                                        if (mediaMuxer != null) {
                                            try {
                                                mediaMuxer.release();
                                            } catch (Exception unused8) {
                                            }
                                        }
                                        if (mediaExtractor2 != null) {
                                            try {
                                                mediaExtractor2.release();
                                            } catch (Exception unused9) {
                                            }
                                        }
                                        if (mediaExtractor == null) {
                                            throw th;
                                        }
                                        try {
                                            mediaExtractor.release();
                                            throw th;
                                        } catch (Exception unused10) {
                                            throw th;
                                        }
                                    }
                                    byteBuffer = byteBuffer2;
                                    mediaExtractor2 = mediaExtractor3;
                                    j = j5;
                                    mediaMuxer = mediaMuxerInvoke;
                                    try {
                                        Log.e(TAG, "MediaMuxer işlemi sırasında hata: " + e.getMessage(), e);
                                        if (mediaMuxer != null) {
                                            mediaMuxer.release();
                                        }
                                        if (mediaExtractor2 != null) {
                                            mediaExtractor2.release();
                                        }
                                        if (mediaExtractor != null) {
                                            return false;
                                        }
                                        mediaExtractor.release();
                                        return false;
                                    } catch (Throwable th3) {
                                        th = th3;
                                        if (mediaMuxer != null) {
                                            mediaMuxer.release();
                                        }
                                        if (mediaExtractor2 != null) {
                                            mediaExtractor2.release();
                                        }
                                        if (mediaExtractor == null) {
                                            throw th;
                                        }
                                        mediaExtractor.release();
                                        throw th;
                                    }
                                }
                                mediaMuxerInvoke.stop();
                                Log.i(TAG, "🎉 Muxing başarıyla tamamlandı! Video kareleri: " + j2 + ", Ses kareleri: " + j3);
                                if (mediaMuxerInvoke != null) {
                                    try {
                                        mediaMuxerInvoke.release();
                                    } catch (Exception unused11) {
                                    }
                                }
                                try {
                                    mediaExtractor3.release();
                                } catch (Exception unused12) {
                                }
                                try {
                                    mediaExtractor.release();
                                } catch (Exception unused13) {
                                }
                                return true;
                            } catch (Exception e3) {
                                e = e3;
                                mediaExtractor2 = mediaExtractor3;
                            } catch (Throwable th4) {
                                th = th4;
                                mediaExtractor2 = mediaExtractor3;
                            }
                        } catch (Exception e4) {
                            e = e4;
                        } catch (Throwable th5) {
                            th = th5;
                        }
                    } catch (Exception e5) {
                        e = e5;
                        mediaExtractor2 = mediaExtractor3;
                        mediaExtractor = null;
                    } catch (Throwable th6) {
                        th = th6;
                        mediaExtractor2 = mediaExtractor3;
                        mediaExtractor = null;
                    }
                } catch (Exception e6) {
                    e = e6;
                    mediaExtractor = null;
                    mediaExtractor2 = null;
                } catch (Throwable th7) {
                    th = th7;
                    mediaExtractor = null;
                    mediaExtractor2 = null;
                }
            }
        }
        Log.e(TAG, "Video dosyası geçersiz veya boş: " + videoFile.getAbsolutePath());
        return false;
    }

    private final int findTrackIndex(MediaExtractor extractor, boolean isVideo) {
        int trackCount = extractor.getTrackCount();
        for (int i = 0; i < trackCount; i++) {
            MediaFormat trackFormat = extractor.getTrackFormat(i);
            Intrinsics.checkNotNullExpressionValue(trackFormat, "getTrackFormat(...)");
            String string = trackFormat.getString("mime");
            if (string != null && ((isVideo && StringsKt.startsWith$default(string, "video/", false, 2, (Object) null)) || (!isVideo && StringsKt.startsWith$default(string, "audio/", false, 2, (Object) null)))) {
                return i;
            }
        }
        return -1;
    }

    /* JADX WARN: Code duplicated, block: B:115:0x01fa A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:120:0x0204 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:122:0x01ff A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:143:? A[SYNTHETIC] */
    public final boolean muxVideoAndAudio(File videoFile, File audioFile, FileDescriptor outputFd) throws Throwable {
        MediaExtractor mediaExtractor;
        MediaExtractor mediaExtractor2;
        Intrinsics.checkNotNullParameter(videoFile, "videoFile");
        Intrinsics.checkNotNullParameter(audioFile, "audioFile");
        Intrinsics.checkNotNullParameter(outputFd, "outputFd");
        if (videoFile.exists()) {
            long j = 0;
            if (videoFile.length() != 0) {
                if (!audioFile.exists() || audioFile.length() == 0) {
                    Log.e(TAG, "Ses dosyası geçersiz veya boş: " + audioFile.getAbsolutePath());
                    return false;
                }
                MediaMuxer mediaMuxerM = null;
                try {
                    MediaExtractor mediaExtractor3 = new MediaExtractor();
                    mediaExtractor3.setDataSource(videoFile.getAbsolutePath());
                    try {
                        mediaExtractor = new MediaExtractor();
                        mediaExtractor.setDataSource(audioFile.getAbsolutePath());
                        boolean z = true;
                        try {
                            int iFindTrackIndex = findTrackIndex(mediaExtractor3, true);
                            int iFindTrackIndex2 = findTrackIndex(mediaExtractor, false);
                            if (iFindTrackIndex < 0) {
                                Log.e(TAG, "Video track bulunamadı!");
                            } else {
                                if (iFindTrackIndex2 >= 0) {
                                    mediaExtractor3.selectTrack(iFindTrackIndex);
                                    MediaFormat trackFormat = mediaExtractor3.getTrackFormat(iFindTrackIndex);
                                    Intrinsics.checkNotNullExpressionValue(trackFormat, "getTrackFormat(...)");
                                    mediaExtractor.selectTrack(iFindTrackIndex2);
                                    MediaFormat trackFormat2 = mediaExtractor.getTrackFormat(iFindTrackIndex2);
                                    Intrinsics.checkNotNullExpressionValue(trackFormat2, "getTrackFormat(...)");
                                    Log.d(TAG, "Muxing başlatılıyor: Video Format = " + trackFormat + " | Audio Format = " + trackFormat2);
                                    GunesTvApp$$ExternalSyntheticApiModelOutline0.m$1();
                                    mediaMuxerM = GunesTvApp$$ExternalSyntheticApiModelOutline0.m(outputFd, 0);
                                    int iAddTrack = mediaMuxerM.addTrack(trackFormat);
                                    int iAddTrack2 = mediaMuxerM.addTrack(trackFormat2);
                                    mediaMuxerM.start();
                                    ByteBuffer byteBufferAllocateDirect = ByteBuffer.allocateDirect(1048576);
                                    MediaCodec.BufferInfo bufferInfo = new MediaCodec.BufferInfo();
                                    mediaExtractor2 = mediaExtractor3;
                                    try {
                                        try {
                                            long jMin = Math.min(RangesKt.coerceAtLeast(mediaExtractor3.getSampleTime(), 0L), RangesKt.coerceAtLeast(mediaExtractor.getSampleTime(), 0L));
                                            boolean z2 = true;
                                            boolean z3 = true;
                                            long j2 = 0;
                                            long j3 = 0;
                                            long j4 = 0;
                                            while (true) {
                                                if (!z2 && !z3) {
                                                    break;
                                                }
                                                if (z2 && (!z3 || mediaExtractor2.getSampleTime() <= mediaExtractor.getSampleTime())) {
                                                    bufferInfo.offset = 0;
                                                    bufferInfo.size = mediaExtractor2.readSampleData(byteBufferAllocateDirect, 0);
                                                    if (bufferInfo.size > 0) {
                                                        long j5 = jMin;
                                                        long jCoerceAtLeast = RangesKt.coerceAtLeast(mediaExtractor2.getSampleTime() - j5, j4);
                                                        bufferInfo.presentationTimeUs = jCoerceAtLeast;
                                                        bufferInfo.flags = mediaExtractor2.getSampleFlags();
                                                        mediaMuxerM.writeSampleData(iAddTrack, byteBufferAllocateDirect, bufferInfo);
                                                        j++;
                                                        mediaExtractor2.advance();
                                                        j4 = jCoerceAtLeast;
                                                        z = true;
                                                        jMin = j5;
                                                    } else {
                                                        j = j;
                                                        z = true;
                                                        z2 = false;
                                                    }
                                                } else {
                                                    jMin = jMin;
                                                    j = j;
                                                    j4 = j4;
                                                    bufferInfo.offset = 0;
                                                    bufferInfo.size = mediaExtractor.readSampleData(byteBufferAllocateDirect, 0);
                                                    if (bufferInfo.size > 0) {
                                                        int i = iAddTrack;
                                                        long jCoerceAtLeast2 = RangesKt.coerceAtLeast(mediaExtractor.getSampleTime() - jMin, j3);
                                                        bufferInfo.presentationTimeUs = jCoerceAtLeast2;
                                                        bufferInfo.flags = mediaExtractor.getSampleFlags();
                                                        mediaMuxerM.writeSampleData(iAddTrack2, byteBufferAllocateDirect, bufferInfo);
                                                        j2++;
                                                        mediaExtractor.advance();
                                                        j3 = jCoerceAtLeast2;
                                                        iAddTrack = i;
                                                        z = true;
                                                    } else {
                                                        iAddTrack = iAddTrack;
                                                        z = true;
                                                        z3 = false;
                                                    }
                                                }
                                            }
                                            mediaMuxerM.stop();
                                            Log.i(TAG, "🎉 Muxing başarıyla tamamlandı! Video kareleri: " + j + ", Ses kareleri: " + j2);
                                            try {
                                                mediaMuxerM.release();
                                            } catch (Exception unused) {
                                            }
                                            try {
                                                mediaExtractor2.release();
                                            } catch (Exception unused2) {
                                            }
                                            try {
                                                mediaExtractor.release();
                                            } catch (Exception unused3) {
                                            }
                                            return z;
                                        } catch (Exception e) {
                                            e = e;
                                            Log.e(TAG, "MediaMuxer işlemi sırasında hata: " + e.getMessage(), e);
                                            if (mediaMuxerM != null) {
                                                try {
                                                    mediaMuxerM.release();
                                                } catch (Exception unused4) {
                                                }
                                            }
                                            if (mediaExtractor2 != null) {
                                                try {
                                                    mediaExtractor2.release();
                                                } catch (Exception unused5) {
                                                }
                                            }
                                            if (mediaExtractor != null) {
                                                try {
                                                    mediaExtractor.release();
                                                } catch (Exception unused6) {
                                                }
                                            }
                                            return false;
                                        }
                                    } catch (Throwable th) {
                                        th = th;
                                        if (mediaMuxerM != null) {
                                            try {
                                                mediaMuxerM.release();
                                            } catch (Exception unused7) {
                                            }
                                        }
                                        if (mediaExtractor2 != null) {
                                            try {
                                                mediaExtractor2.release();
                                            } catch (Exception unused8) {
                                            }
                                        }
                                        if (mediaExtractor != null) {
                                            throw th;
                                        }
                                        try {
                                            mediaExtractor.release();
                                            throw th;
                                        } catch (Exception unused9) {
                                            throw th;
                                        }
                                    }
                                }
                                Log.e(TAG, "Ses track bulunamadı!");
                            }
                            try {
                                mediaExtractor3.release();
                            } catch (Exception unused10) {
                            }
                            try {
                                mediaExtractor.release();
                                return false;
                            } catch (Exception unused11) {
                                return false;
                            }
                        } catch (Exception e2) {
                            e = e2;
                            mediaExtractor2 = mediaExtractor3;
                        } catch (Throwable th2) {
                            th = th2;
                            mediaExtractor2 = mediaExtractor3;
                            if (mediaMuxerM != null) {
                                mediaMuxerM.release();
                            }
                            if (mediaExtractor2 != null) {
                                mediaExtractor2.release();
                            }
                            if (mediaExtractor != null) {
                                throw th;
                            }
                            mediaExtractor.release();
                            throw th;
                        }
                    } catch (Exception e3) {
                        e = e3;
                        mediaExtractor2 = mediaExtractor3;
                        mediaExtractor = null;
                    } catch (Throwable th3) {
                        th = th3;
                        mediaExtractor2 = mediaExtractor3;
                        mediaExtractor = null;
                    }
                } catch (Exception e4) {
                    e = e4;
                    mediaExtractor = null;
                    mediaExtractor2 = null;
                } catch (Throwable th4) {
                    th = th4;
                    mediaExtractor = null;
                    mediaExtractor2 = null;
                }
            }
        }
        Log.e(TAG, "Video dosyası geçersiz veya boş: " + videoFile.getAbsolutePath());
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:118:0x020d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:122:0x0229 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:126:0x0212 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:132:0x0217 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:136:0x0224 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:140:0x021f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:159:? A[SYNTHETIC] */
    public final boolean muxVideoAndAudio(File videoFile, File audioFile, File outputFile) throws Throwable {
        MediaExtractor mediaExtractor;
        MediaExtractor mediaExtractor2;
        int i;
        long j;
        Intrinsics.checkNotNullParameter(videoFile, "videoFile");
        Intrinsics.checkNotNullParameter(audioFile, "audioFile");
        Intrinsics.checkNotNullParameter(outputFile, "outputFile");
        int i2 = 0;
        if (videoFile.exists()) {
            long j2 = 0;
            if (videoFile.length() != 0) {
                if (!audioFile.exists() || audioFile.length() == 0) {
                    Log.e(TAG, "Ses dosyası geçersiz veya boş: " + audioFile.getAbsolutePath());
                    return false;
                }
                MediaMuxer mediaMuxer = null;
                try {
                    MediaExtractor mediaExtractor3 = new MediaExtractor();
                    mediaExtractor3.setDataSource(videoFile.getAbsolutePath());
                    try {
                        mediaExtractor = new MediaExtractor();
                        mediaExtractor.setDataSource(audioFile.getAbsolutePath());
                        try {
                            int iFindTrackIndex = findTrackIndex(mediaExtractor3, true);
                            int iFindTrackIndex2 = findTrackIndex(mediaExtractor, false);
                            if (iFindTrackIndex < 0) {
                                Log.e(TAG, "Video track bulunamadı!");
                            } else if (iFindTrackIndex2 < 0) {
                                Log.e(TAG, "Ses track bulunamadı!");
                            } else {
                                mediaExtractor3.selectTrack(iFindTrackIndex);
                                MediaFormat trackFormat = mediaExtractor3.getTrackFormat(iFindTrackIndex);
                                Intrinsics.checkNotNullExpressionValue(trackFormat, "getTrackFormat(...)");
                                mediaExtractor.selectTrack(iFindTrackIndex2);
                                MediaFormat trackFormat2 = mediaExtractor.getTrackFormat(iFindTrackIndex2);
                                Intrinsics.checkNotNullExpressionValue(trackFormat2, "getTrackFormat(...)");
                                Log.d(TAG, "Muxing başlatılıyor: Video Format = " + trackFormat + " | Audio Format = " + trackFormat2);
                                if (outputFile.exists()) {
                                    outputFile.delete();
                                }
                                MediaMuxer mediaMuxer2 = new MediaMuxer(outputFile.getAbsolutePath(), 0);
                                try {
                                    int iAddTrack = mediaMuxer2.addTrack(trackFormat);
                                    int iAddTrack2 = mediaMuxer2.addTrack(trackFormat2);
                                    mediaMuxer2.start();
                                    ByteBuffer byteBufferAllocateDirect = ByteBuffer.allocateDirect(1048576);
                                    MediaCodec.BufferInfo bufferInfo = new MediaCodec.BufferInfo();
                                    ByteBuffer byteBuffer = byteBufferAllocateDirect;
                                    long jMin = Math.min(RangesKt.coerceAtLeast(mediaExtractor3.getSampleTime(), 0L), RangesKt.coerceAtLeast(mediaExtractor.getSampleTime(), 0L));
                                    long j3 = 0;
                                    long j4 = 0;
                                    long j5 = 0;
                                    boolean z = true;
                                    boolean z2 = true;
                                    while (true) {
                                        if (!z && !z2) {
                                            try {
                                                break;
                                            } catch (Exception e) {
                                                e = e;
                                                mediaMuxer = mediaMuxer2;
                                                mediaExtractor2 = mediaExtractor3;
                                                Log.e(TAG, "MediaMuxer işlemi sırasında hata: " + e.getMessage(), e);
                                                if (mediaMuxer != null) {
                                                    try {
                                                        mediaMuxer.release();
                                                    } catch (Exception unused) {
                                                    }
                                                }
                                                if (mediaExtractor2 != null) {
                                                    try {
                                                        mediaExtractor2.release();
                                                    } catch (Exception unused2) {
                                                    }
                                                }
                                                if (mediaExtractor != null) {
                                                    try {
                                                        mediaExtractor.release();
                                                    } catch (Exception unused3) {
                                                    }
                                                }
                                                return false;
                                            } catch (Throwable th) {
                                                th = th;
                                                mediaMuxer = mediaMuxer2;
                                                mediaExtractor2 = mediaExtractor3;
                                                if (mediaMuxer != null) {
                                                    mediaMuxer.release();
                                                }
                                                if (mediaExtractor2 != null) {
                                                    mediaExtractor2.release();
                                                }
                                                if (mediaExtractor == null) {
                                                    throw th;
                                                }
                                                mediaExtractor.release();
                                                throw th;
                                            }
                                        }
                                        try {
                                            if (!z) {
                                                i = i2;
                                            } else if (z2 && mediaExtractor3.getSampleTime() > mediaExtractor.getSampleTime()) {
                                                i = 0;
                                            } else {
                                                bufferInfo.offset = i2;
                                                byteBuffer = byteBuffer;
                                                jMin = jMin;
                                                bufferInfo.size = mediaExtractor3.readSampleData(byteBuffer, i2);
                                                if (bufferInfo.size > 0) {
                                                    mediaExtractor2 = mediaExtractor3;
                                                    long jCoerceAtLeast = RangesKt.coerceAtLeast(mediaExtractor3.getSampleTime() - jMin, j5);
                                                    bufferInfo.presentationTimeUs = jCoerceAtLeast;
                                                    bufferInfo.flags = mediaExtractor2.getSampleFlags();
                                                    mediaMuxer2.writeSampleData(iAddTrack, byteBuffer, bufferInfo);
                                                    j2++;
                                                    mediaExtractor2.advance();
                                                    j5 = jCoerceAtLeast;
                                                    mediaExtractor3 = mediaExtractor2;
                                                    i2 = 0;
                                                    jMin = jMin;
                                                    byteBuffer = byteBuffer;
                                                } else {
                                                    jMin = jMin;
                                                    byteBuffer = byteBuffer;
                                                    mediaExtractor3 = mediaExtractor3;
                                                    i2 = 0;
                                                    z = false;
                                                }
                                            }
                                            bufferInfo.offset = i;
                                            bufferInfo.size = mediaExtractor.readSampleData(byteBuffer, i);
                                            if (bufferInfo.size > 0) {
                                                j5 = j;
                                                long jCoerceAtLeast2 = RangesKt.coerceAtLeast(mediaExtractor.getSampleTime() - jMin, j4);
                                                bufferInfo.presentationTimeUs = jCoerceAtLeast2;
                                                bufferInfo.flags = mediaExtractor.getSampleFlags();
                                                mediaMuxer2.writeSampleData(iAddTrack2, byteBuffer, bufferInfo);
                                                j3++;
                                                mediaExtractor.advance();
                                                j4 = jCoerceAtLeast2;
                                                mediaExtractor3 = mediaExtractor2;
                                                i2 = 0;
                                                jMin = jMin;
                                                byteBuffer = byteBuffer;
                                            } else {
                                                j5 = j;
                                                jMin = jMin;
                                                byteBuffer = byteBuffer;
                                                mediaExtractor3 = mediaExtractor2;
                                                i2 = 0;
                                                z2 = false;
                                            }
                                        } catch (Exception e2) {
                                            e = e2;
                                        } catch (Throwable th2) {
                                            th = th2;
                                            mediaMuxer = mediaMuxer2;
                                            if (mediaMuxer != null) {
                                                try {
                                                    mediaMuxer.release();
                                                } catch (Exception unused4) {
                                                }
                                            }
                                            if (mediaExtractor2 != null) {
                                                try {
                                                    mediaExtractor2.release();
                                                } catch (Exception unused5) {
                                                }
                                            }
                                            if (mediaExtractor == null) {
                                                throw th;
                                            }
                                            try {
                                                mediaExtractor.release();
                                                throw th;
                                            } catch (Exception unused6) {
                                                throw th;
                                            }
                                        }
                                        mediaExtractor2 = mediaExtractor3;
                                        j = j5;
                                        mediaMuxer = mediaMuxer2;
                                        try {
                                            Log.e(TAG, "MediaMuxer işlemi sırasında hata: " + e.getMessage(), e);
                                            if (mediaMuxer != null) {
                                                mediaMuxer.release();
                                            }
                                            if (mediaExtractor2 != null) {
                                                mediaExtractor2.release();
                                            }
                                            if (mediaExtractor != null) {
                                                mediaExtractor.release();
                                            }
                                            return false;
                                        } catch (Throwable th3) {
                                            th = th3;
                                            if (mediaMuxer != null) {
                                                mediaMuxer.release();
                                            }
                                            if (mediaExtractor2 != null) {
                                                mediaExtractor2.release();
                                            }
                                            if (mediaExtractor == null) {
                                                throw th;
                                            }
                                            mediaExtractor.release();
                                            throw th;
                                        }
                                    }
                                    mediaMuxer2.stop();
                                    Log.i(TAG, "🎉 Muxing başarıyla tamamlandı! Video kareleri: " + j2 + ", Ses kareleri: " + j3);
                                    try {
                                        mediaMuxer2.release();
                                    } catch (Exception unused7) {
                                    }
                                    try {
                                        mediaExtractor3.release();
                                    } catch (Exception unused8) {
                                    }
                                    try {
                                        mediaExtractor.release();
                                    } catch (Exception unused9) {
                                    }
                                    return true;
                                } catch (Exception e3) {
                                    e = e3;
                                    mediaExtractor2 = mediaExtractor3;
                                } catch (Throwable th4) {
                                    th = th4;
                                    mediaExtractor2 = mediaExtractor3;
                                }
                            }
                            try {
                                mediaExtractor3.release();
                            } catch (Exception unused10) {
                            }
                            try {
                                mediaExtractor.release();
                                return false;
                            } catch (Exception unused11) {
                                return false;
                            }
                        } catch (Exception e4) {
                            e = e4;
                        } catch (Throwable th5) {
                            th = th5;
                        }
                    } catch (Exception e5) {
                        e = e5;
                        mediaExtractor2 = mediaExtractor3;
                        mediaExtractor = null;
                    } catch (Throwable th6) {
                        th = th6;
                        mediaExtractor2 = mediaExtractor3;
                        mediaExtractor = null;
                    }
                } catch (Exception e6) {
                    e = e6;
                    mediaExtractor = null;
                    mediaExtractor2 = null;
                } catch (Throwable th7) {
                    th = th7;
                    mediaExtractor = null;
                    mediaExtractor2 = null;
                }
            }
        }
        Log.e(TAG, "Video dosyası geçersiz veya boş: " + videoFile.getAbsolutePath());
        return false;
    }
}

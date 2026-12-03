package com.gunes.tv;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.view.PixelCopy;
import android.view.Surface;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import androidx.media3.exoplayer.upstream.CmcdData;
import androidx.media3.ui.PlayerView;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.IntProgression;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: AmbilightCinemaController.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000r\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0015\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010\u0014\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\b\u0003\n\u0002\b\u0006\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0007\n\u0002\b\u0012*\u0002,/\b\u0007\u0018\u0000 H2\u00020\u0001:\u0002HIB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u0006\u0010!\u001a\u00020\u0014J\u000e\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020\u0014J\u0006\u0010%\u001a\u00020#J\u0006\u0010&\u001a\u00020#J\u0006\u0010'\u001a\u00020#J\b\u0010(\u001a\u00020#H\u0002J\b\u0010)\u001a\u00020#H\u0002J\b\u0010*\u001a\u00020#H\u0002J\b\u00101\u001a\u00020#H\u0002J \u00102\u001a\u00020#2\u0006\u00103\u001a\u00020\u00112\u0006\u00104\u001a\u0002052\u0006\u00106\u001a\u000205H\u0002J \u00107\u001a\u0002082\u0006\u00103\u001a\u00020\u00112\u0006\u00104\u001a\u0002052\u0006\u00109\u001a\u000205H\u0002J@\u0010:\u001a\u00020#2\u0006\u00103\u001a\u00020\u00112\u0006\u0010;\u001a\u0002052\u0006\u0010<\u001a\u0002052\u0006\u0010=\u001a\u0002052\u0006\u0010>\u001a\u0002052\u0006\u0010?\u001a\u0002052\u0006\u0010@\u001a\u000205H\u0002J\u001a\u0010A\u001a\u0002052\u0006\u0010B\u001a\u0002052\b\b\u0002\u0010C\u001a\u000208H\u0002J\u0018\u0010D\u001a\u0002052\u0006\u0010E\u001a\u0002052\u0006\u0010F\u001a\u000205H\u0002J\b\u0010G\u001a\u00020#H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\f\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u0012\u0010\u001f\u001a\u00060 R\u00020\u0000X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010+\u001a\u00020,X\u0082\u0004¢\u0006\u0004\n\u0002\u0010-R\u0010\u0010.\u001a\u00020/X\u0082\u0004¢\u0006\u0004\n\u0002\u00100¨\u0006J"}, d2 = {"Lcom/gunes/tv/AmbilightCinemaController;", "", "rootLayout", "Landroid/view/ViewGroup;", "playerView", "Landroidx/media3/ui/PlayerView;", "<init>", "(Landroid/view/ViewGroup;Landroidx/media3/ui/PlayerView;)V", "mainHandler", "Landroid/os/Handler;", "sampleThread", "Landroid/os/HandlerThread;", "sampleHandler", "sampleBitmap", "Landroid/graphics/Bitmap;", "glowBitmap", "samplePixels", "", "gridPixels", "isEnabled", "", "isResumed", "isCopyInFlight", "hasRenderedInitialGlow", "currentR", "", "currentG", "currentB", "targetR", "targetG", "targetB", "glowView", "Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;", "isActive", "setEnabled", "", "enabled", "onResume", "onPause", "release", "applyTransparentPlayerBackgroundOnce", "startLoopIfReady", "stopLoop", "sampleTickRunnable", "com/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1", "Lcom/gunes/tv/AmbilightCinemaController$sampleTickRunnable$1;", "animTickRunnable", "com/gunes/tv/AmbilightCinemaController$animTickRunnable$1", "Lcom/gunes/tv/AmbilightCinemaController$animTickRunnable$1;", "captureTinyEdgeSample", "extractEightZoneColorsFromPixels", "pixels", "w", "", CmcdData.STREAMING_FORMAT_HLS, "rowAverageLuma", "", "y", "sampleRegionBoosted", "stride", "x0", "x1", "y0", "y1", "zoneIdx", "packZoneRgb", "idx", "scale", "blendRgb", "c1", "c2", "updateTiny4x4GlowGrid", "Companion", "AmbilightGlowView", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class AmbilightCinemaController {
    private static final int GRID_H = 4;
    private static final int GRID_W = 4;
    private static final int SAMPLE_H = 10;
    private static final int SAMPLE_W = 16;
    private final AmbilightCinemaController$animTickRunnable$1 animTickRunnable;
    private final float[] currentB;
    private final float[] currentG;
    private final float[] currentR;
    private Bitmap glowBitmap;
    private final AmbilightGlowView glowView;
    private final int[] gridPixels;
    private boolean hasRenderedInitialGlow;
    private boolean isCopyInFlight;
    private boolean isEnabled;
    private boolean isResumed;
    private final Handler mainHandler;
    private final PlayerView playerView;
    private final ViewGroup rootLayout;
    private Bitmap sampleBitmap;
    private Handler sampleHandler;
    private final int[] samplePixels;
    private HandlerThread sampleThread;
    private final AmbilightCinemaController$sampleTickRunnable$1 sampleTickRunnable;
    private final float[] targetB;
    private final float[] targetG;
    private final float[] targetR;
    public static final int $stable = 8;

    private final int blendRgb(int c1, int c2) {
        return (((c1 & 255) + (c2 & 255)) >>> 1) | (-16777216) | (((((c1 >>> 16) & 255) + ((c2 >>> 16) & 255)) >>> 1) << 16) | (((((c1 >>> 8) & 255) + ((c2 >>> 8) & 255)) >>> 1) << 8);
    }

    /* JADX WARN: Type inference failed for: r6v11, types: [com.gunes.tv.AmbilightCinemaController$sampleTickRunnable$1] */
    /* JADX WARN: Type inference failed for: r6v12, types: [com.gunes.tv.AmbilightCinemaController$animTickRunnable$1] */
    public AmbilightCinemaController(ViewGroup rootLayout, PlayerView playerView) {
        Intrinsics.checkNotNullParameter(rootLayout, "rootLayout");
        Intrinsics.checkNotNullParameter(playerView, "playerView");
        this.rootLayout = rootLayout;
        this.playerView = playerView;
        this.mainHandler = new Handler(Looper.getMainLooper());
        this.samplePixels = new int[160];
        this.gridPixels = new int[16];
        this.isResumed = true;
        float[] fArr = new float[8];
        for (int i = 0; i < 8; i++) {
            fArr[i] = 14.0f;
        }
        this.currentR = fArr;
        float[] fArr2 = new float[8];
        for (int i2 = 0; i2 < 8; i2++) {
            fArr2[i2] = 18.0f;
        }
        this.currentG = fArr2;
        float[] fArr3 = new float[8];
        for (int i3 = 0; i3 < 8; i3++) {
            fArr3[i3] = 28.0f;
        }
        this.currentB = fArr3;
        float[] fArr4 = new float[8];
        for (int i4 = 0; i4 < 8; i4++) {
            fArr4[i4] = 14.0f;
        }
        this.targetR = fArr4;
        float[] fArr5 = new float[8];
        for (int i5 = 0; i5 < 8; i5++) {
            fArr5[i5] = 18.0f;
        }
        this.targetG = fArr5;
        float[] fArr6 = new float[8];
        for (int i6 = 0; i6 < 8; i6++) {
            fArr6[i6] = 28.0f;
        }
        this.targetB = fArr6;
        Context context = this.rootLayout.getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        AmbilightGlowView ambilightGlowView = new AmbilightGlowView(this, context);
        ambilightGlowView.setVisibility(8);
        ambilightGlowView.setClickable(false);
        ambilightGlowView.setFocusable(false);
        this.glowView = ambilightGlowView;
        int iIndexOfChild = this.rootLayout.indexOfChild(this.playerView);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, -1);
        if (iIndexOfChild >= 0) {
            this.rootLayout.addView(ambilightGlowView, iIndexOfChild, layoutParams);
        } else {
            this.rootLayout.addView(ambilightGlowView, 0, layoutParams);
        }
        this.sampleTickRunnable = new Runnable() { // from class: com.gunes.tv.AmbilightCinemaController$sampleTickRunnable$1
            @Override // java.lang.Runnable
            public void run() {
                if (this.this$0.isEnabled && this.this$0.isResumed) {
                    this.this$0.captureTinyEdgeSample();
                    this.this$0.mainHandler.postDelayed(this, 520L);
                }
            }
        };
        this.animTickRunnable = new Runnable() { // from class: com.gunes.tv.AmbilightCinemaController$animTickRunnable$1
            @Override // java.lang.Runnable
            public void run() {
                if (this.this$0.isEnabled && this.this$0.isResumed) {
                    boolean z = !this.this$0.hasRenderedInitialGlow;
                    for (int i7 = 0; i7 < 8; i7++) {
                        float f = this.this$0.currentR[i7] + ((this.this$0.targetR[i7] - this.this$0.currentR[i7]) * 0.16f);
                        float f2 = this.this$0.currentG[i7] + ((this.this$0.targetG[i7] - this.this$0.currentG[i7]) * 0.16f);
                        float f3 = this.this$0.currentB[i7] + ((this.this$0.targetB[i7] - this.this$0.currentB[i7]) * 0.16f);
                        if (Math.abs(f - this.this$0.currentR[i7]) > 0.75f || Math.abs(f2 - this.this$0.currentG[i7]) > 0.75f || Math.abs(f3 - this.this$0.currentB[i7]) > 0.75f) {
                            z = true;
                        }
                        this.this$0.currentR[i7] = f;
                        this.this$0.currentG[i7] = f2;
                        this.this$0.currentB[i7] = f3;
                    }
                    if (z) {
                        this.this$0.hasRenderedInitialGlow = true;
                        this.this$0.updateTiny4x4GlowGrid();
                        this.this$0.glowView.invalidate();
                    }
                    this.this$0.mainHandler.postDelayed(this, 66L);
                }
            }
        };
    }

    /* JADX INFO: renamed from: isActive, reason: from getter */
    public final boolean getIsEnabled() {
        return this.isEnabled;
    }

    public final void setEnabled(boolean enabled) {
        if (this.isEnabled == enabled) {
            return;
        }
        this.isEnabled = enabled;
        if (enabled) {
            this.hasRenderedInitialGlow = false;
            applyTransparentPlayerBackgroundOnce();
            this.glowView.setVisibility(0);
            updateTiny4x4GlowGrid();
            this.glowView.invalidate();
            startLoopIfReady();
            return;
        }
        stopLoop();
        this.glowView.setVisibility(8);
        this.playerView.setBackgroundColor(-16777216);
    }

    public final void onResume() {
        this.isResumed = true;
        if (this.isEnabled) {
            applyTransparentPlayerBackgroundOnce();
            startLoopIfReady();
        }
    }

    public final void onPause() {
        this.isResumed = false;
        stopLoop();
    }

    public final void release() {
        this.isEnabled = false;
        stopLoop();
        Bitmap bitmap = this.sampleBitmap;
        if (bitmap != null) {
            bitmap.recycle();
        }
        this.sampleBitmap = null;
        Bitmap bitmap2 = this.glowBitmap;
        if (bitmap2 != null) {
            bitmap2.recycle();
        }
        this.glowBitmap = null;
        try {
            Result.Companion companion = Result.INSTANCE;
            AmbilightCinemaController ambilightCinemaController = this;
            this.playerView.setBackgroundColor(-16777216);
            Result.m11376constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m11376constructorimpl(ResultKt.createFailure(th));
        }
    }

    private final void applyTransparentPlayerBackgroundOnce() {
        this.playerView.setBackgroundColor(0);
        View viewFindViewById = this.playerView.findViewById(androidx.media3.ui.R.id.exo_content_frame);
        if (viewFindViewById != null) {
            viewFindViewById.setBackgroundColor(0);
        }
    }

    private final void startLoopIfReady() {
        if (this.isEnabled && this.isResumed) {
            if (this.sampleThread == null) {
                HandlerThread handlerThread = new HandlerThread("GunesAmbilightSampler", 3);
                handlerThread.start();
                this.sampleThread = handlerThread;
                this.sampleHandler = new Handler(handlerThread.getLooper());
            }
            this.mainHandler.removeCallbacks(this.sampleTickRunnable);
            this.mainHandler.removeCallbacks(this.animTickRunnable);
            this.mainHandler.post(this.sampleTickRunnable);
            this.mainHandler.post(this.animTickRunnable);
        }
    }

    private final void stopLoop() {
        this.mainHandler.removeCallbacks(this.sampleTickRunnable);
        this.mainHandler.removeCallbacks(this.animTickRunnable);
        this.isCopyInFlight = false;
        HandlerThread handlerThread = this.sampleThread;
        if (handlerThread != null) {
            handlerThread.quitSafely();
        }
        this.sampleThread = null;
        this.sampleHandler = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void captureTinyEdgeSample() {
        View videoSurfaceView;
        SurfaceHolder holder;
        Surface surface;
        Handler handler;
        if (!this.isCopyInFlight && (videoSurfaceView = this.playerView.getVideoSurfaceView()) != null && videoSurfaceView.getWidth() >= 16 && videoSurfaceView.getHeight() >= 16) {
            if (this.rootLayout.getWidth() <= 0 || this.rootLayout.getHeight() <= 0 || videoSurfaceView.getWidth() < this.rootLayout.getWidth() - 8 || videoSurfaceView.getHeight() < this.rootLayout.getHeight() - 8) {
                Bitmap bitmapCreateBitmap = this.sampleBitmap;
                if (bitmapCreateBitmap == null) {
                    bitmapCreateBitmap = Bitmap.createBitmap(16, 10, Bitmap.Config.ARGB_8888);
                    this.sampleBitmap = bitmapCreateBitmap;
                    Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "also(...)");
                }
                final Bitmap bitmap = bitmapCreateBitmap;
                if (videoSurfaceView instanceof TextureView) {
                    try {
                        Result.Companion companion = Result.INSTANCE;
                        AmbilightCinemaController ambilightCinemaController = this;
                        ((TextureView) videoSurfaceView).getBitmap(bitmap);
                        bitmap.getPixels(this.samplePixels, 0, 16, 0, 0, 16, 10);
                        extractEightZoneColorsFromPixels(this.samplePixels, 16, 10);
                        Result.m11376constructorimpl(Unit.INSTANCE);
                        return;
                    } catch (Throwable th) {
                        Result.Companion companion2 = Result.INSTANCE;
                        Result.m11376constructorimpl(ResultKt.createFailure(th));
                        return;
                    }
                }
                if (!(videoSurfaceView instanceof SurfaceView) || (holder = ((SurfaceView) videoSurfaceView).getHolder()) == null || (surface = holder.getSurface()) == null || !surface.isValid() || (handler = this.sampleHandler) == null) {
                    return;
                }
                this.isCopyInFlight = true;
                try {
                    PixelCopy.request((SurfaceView) videoSurfaceView, bitmap, new PixelCopy.OnPixelCopyFinishedListener() { // from class: com.gunes.tv.AmbilightCinemaController$$ExternalSyntheticLambda0
                        @Override // android.view.PixelCopy.OnPixelCopyFinishedListener
                        public final void onPixelCopyFinished(int i) {
                            AmbilightCinemaController.captureTinyEdgeSample$lambda$2(bitmap, this, i);
                        }
                    }, handler);
                } catch (Throwable unused) {
                    this.isCopyInFlight = false;
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void captureTinyEdgeSample$lambda$2(Bitmap bitmap, AmbilightCinemaController ambilightCinemaController, int i) {
        if (i == 0) {
            try {
                bitmap.getPixels(ambilightCinemaController.samplePixels, 0, 16, 0, 0, 16, 10);
                ambilightCinemaController.extractEightZoneColorsFromPixels(ambilightCinemaController.samplePixels, 16, 10);
            } finally {
                ambilightCinemaController.isCopyInFlight = false;
            }
        }
    }

    private final void extractEightZoneColorsFromPixels(int[] pixels, int w, int h) {
        int i;
        if (w < 6 || h < 6 || pixels.length < w * h) {
            return;
        }
        int i2 = 1;
        while (true) {
            i = h / 2;
            if (i2 >= i - 1 || rowAverageLuma(pixels, w, i2) >= 15.0f) {
                break;
            } else {
                i2++;
            }
        }
        int i3 = h - 2;
        while (i3 > i + 1 && rowAverageLuma(pixels, w, i3) < 15.0f) {
            i3--;
        }
        int i4 = w / 3;
        int i5 = i2 + 2;
        sampleRegionBoosted(pixels, w, 0, i4, i2, Math.min(i5, h), 0);
        int i6 = (w * 2) / 3;
        sampleRegionBoosted(pixels, w, i4, i6, i2, Math.min(i5, h), 1);
        sampleRegionBoosted(pixels, w, i6, w, i2, Math.min(i5, h), 2);
        int iMax = Math.max(i2, h / 3);
        int i7 = i3 + 1;
        int iCoerceAtLeast = RangesKt.coerceAtLeast(Math.min(i7, ((h * 2) / 3) + 1), iMax + 1);
        sampleRegionBoosted(pixels, w, 0, Math.max(2, w / 4), iMax, iCoerceAtLeast, 3);
        sampleRegionBoosted(pixels, w, Math.min(w - 2, (w * 3) / 4), w, iMax, iCoerceAtLeast, 4);
        int i8 = i3 - 1;
        sampleRegionBoosted(pixels, w, 0, i4, Math.max(0, i8), Math.min(i7, h), 5);
        sampleRegionBoosted(pixels, w, i4, i6, Math.max(0, i8), Math.min(i7, h), 6);
        sampleRegionBoosted(pixels, w, i6, w, Math.max(0, i8), Math.min(i7, h), 7);
    }

    private final float rowAverageLuma(int[] pixels, int w, int y) {
        float f;
        int i = y * w;
        IntProgression intProgressionStep = RangesKt.step(RangesKt.until(1, w - 1), 2);
        int first = intProgressionStep.getFirst();
        int last = intProgressionStep.getLast();
        int step = intProgressionStep.getStep();
        int i2 = 0;
        if ((step > 0 && first <= last) || (step < 0 && last <= first)) {
            f = 0.0f;
            while (true) {
                int i3 = pixels[i + first];
                f += (((i3 >>> 16) & 255) * 0.299f) + (((i3 >>> 8) & 255) * 0.587f) + ((i3 & 255) * 0.114f);
                i2++;
                if (first == last) {
                    break;
                }
                first += step;
            }
        } else {
            f = 0.0f;
        }
        if (i2 > 0) {
            return f / i2;
        }
        return 0.0f;
    }

    private final void sampleRegionBoosted(int[] pixels, int stride, int x0, int x1, int y0, int y1, int zoneIdx) {
        float f = 0.0f;
        float f2 = 0.0f;
        int i = 0;
        float f3 = 0.0f;
        while (y0 < y1) {
            int i2 = y0 * stride;
            for (int i3 = x0; i3 < x1; i3++) {
                int i4 = pixels[i2 + i3];
                f += (i4 >>> 16) & 255;
                f3 += (i4 >>> 8) & 255;
                f2 += i4 & 255;
                i++;
            }
            y0++;
        }
        if (i == 0) {
            return;
        }
        float f4 = i;
        float f5 = f / f4;
        float f6 = f3 / f4;
        float f7 = f2 / f4;
        float f8 = ((f5 + f6) + f7) / 3.0f;
        float fCoerceIn = RangesKt.coerceIn(((f5 - f8) * 1.55f) + f8, 10.0f, 240.0f);
        float fCoerceIn2 = RangesKt.coerceIn(((f6 - f8) * 1.55f) + f8, 10.0f, 240.0f);
        float fCoerceIn3 = RangesKt.coerceIn(f8 + ((f7 - f8) * 1.55f), 10.0f, 240.0f);
        this.targetR[zoneIdx] = fCoerceIn;
        this.targetG[zoneIdx] = fCoerceIn2;
        this.targetB[zoneIdx] = fCoerceIn3;
    }

    static /* synthetic */ int packZoneRgb$default(AmbilightCinemaController ambilightCinemaController, int i, float f, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            f = 0.84f;
        }
        return ambilightCinemaController.packZoneRgb(i, f);
    }

    private final int packZoneRgb(int idx, float scale) {
        return RangesKt.coerceIn((int) (this.currentB[idx] * scale), 6, 245) | (RangesKt.coerceIn((int) (this.currentR[idx] * scale), 4, 245) << 16) | (-16777216) | (RangesKt.coerceIn((int) (this.currentG[idx] * scale), 4, 245) << 8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void updateTiny4x4GlowGrid() {
        Bitmap bitmapCreateBitmap = this.glowBitmap;
        if (bitmapCreateBitmap == null) {
            bitmapCreateBitmap = Bitmap.createBitmap(4, 4, Bitmap.Config.ARGB_8888);
            this.glowBitmap = bitmapCreateBitmap;
            Intrinsics.checkNotNullExpressionValue(bitmapCreateBitmap, "also(...)");
        }
        int iPackZoneRgb = packZoneRgb(0, 0.78f);
        int iPackZoneRgb2 = packZoneRgb(1, 0.86f);
        int iPackZoneRgb3 = packZoneRgb(2, 0.78f);
        int iPackZoneRgb4 = packZoneRgb(3, 0.86f);
        int iPackZoneRgb5 = packZoneRgb(4, 0.86f);
        int iPackZoneRgb6 = packZoneRgb(5, 0.78f);
        int iPackZoneRgb7 = packZoneRgb(6, 0.86f);
        int iPackZoneRgb8 = packZoneRgb(7, 0.78f);
        int iBlendRgb = blendRgb(iPackZoneRgb2, iPackZoneRgb4);
        int iBlendRgb2 = blendRgb(iPackZoneRgb2, iPackZoneRgb5);
        int iBlendRgb3 = blendRgb(iPackZoneRgb7, iPackZoneRgb4);
        int iBlendRgb4 = blendRgb(iPackZoneRgb7, iPackZoneRgb5);
        int[] iArr = this.gridPixels;
        iArr[0] = iPackZoneRgb;
        iArr[1] = iPackZoneRgb2;
        iArr[2] = iPackZoneRgb2;
        iArr[3] = iPackZoneRgb3;
        iArr[4] = iPackZoneRgb4;
        iArr[5] = iBlendRgb;
        iArr[6] = iBlendRgb2;
        iArr[7] = iPackZoneRgb5;
        iArr[8] = iPackZoneRgb4;
        iArr[9] = iBlendRgb3;
        iArr[10] = iBlendRgb4;
        iArr[11] = iPackZoneRgb5;
        iArr[12] = iPackZoneRgb6;
        iArr[13] = iPackZoneRgb7;
        iArr[14] = iPackZoneRgb7;
        iArr[15] = iPackZoneRgb8;
        bitmapCreateBitmap.setPixels(iArr, 0, 4, 0, 0, 4, 4);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: AmbilightCinemaController.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0082\u0004\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0010\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\rH\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Lcom/gunes/tv/AmbilightCinemaController$AmbilightGlowView;", "Landroid/view/View;", "context", "Landroid/content/Context;", "<init>", "(Lcom/gunes/tv/AmbilightCinemaController;Landroid/content/Context;)V", "upscalePaint", "Landroid/graphics/Paint;", "dstRect", "Landroid/graphics/RectF;", "onDraw", "", "canvas", "Landroid/graphics/Canvas;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    final class AmbilightGlowView extends View {
        private final RectF dstRect;
        final /* synthetic */ AmbilightCinemaController this$0;
        private final Paint upscalePaint;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AmbilightGlowView(AmbilightCinemaController ambilightCinemaController, Context context) {
            super(context);
            Intrinsics.checkNotNullParameter(context, "context");
            this.this$0 = ambilightCinemaController;
            this.upscalePaint = new Paint(6);
            this.dstRect = new RectF();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            Intrinsics.checkNotNullParameter(canvas, "canvas");
            super.onDraw(canvas);
            float width = getWidth();
            float height = getHeight();
            if (width <= 0.0f || height <= 0.0f) {
                return;
            }
            Bitmap bitmap = this.this$0.glowBitmap;
            if (bitmap == null || bitmap.isRecycled()) {
                canvas.drawColor(Color.parseColor("#04060A"));
            } else {
                this.dstRect.set(0.0f, 0.0f, width, height);
                canvas.drawBitmap(bitmap, (Rect) null, this.dstRect, this.upscalePaint);
            }
        }
    }
}

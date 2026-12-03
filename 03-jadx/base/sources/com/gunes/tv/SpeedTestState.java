package com.gunes.tv;

import androidx.core.app.FrameMetricsAggregator;
import com.google.firebase.remoteconfig.FirebaseRemoteConfig;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SpeedTestManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u001c\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001Bc\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b\u0012\b\b\u0002\u0010\t\u001a\u00020\b\u0012\b\b\u0002\u0010\n\u001a\u00020\b\u0012\b\b\u0002\u0010\u000b\u001a\u00020\f\u0012\b\b\u0002\u0010\r\u001a\u00020\u000e\u0012\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010¢\u0006\u0004\b\u0011\u0010\u0012J\t\u0010\"\u001a\u00020\u0003HÆ\u0003J\t\u0010#\u001a\u00020\u0005HÆ\u0003J\t\u0010$\u001a\u00020\u0005HÆ\u0003J\t\u0010%\u001a\u00020\bHÆ\u0003J\t\u0010&\u001a\u00020\bHÆ\u0003J\t\u0010'\u001a\u00020\bHÆ\u0003J\t\u0010(\u001a\u00020\fHÆ\u0003J\t\u0010)\u001a\u00020\u000eHÆ\u0003J\u000b\u0010*\u001a\u0004\u0018\u00010\u0010HÆ\u0003Je\u0010+\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\b2\b\b\u0002\u0010\n\u001a\u00020\b2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\u000e2\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010HÆ\u0001J\u0013\u0010,\u001a\u00020-2\b\u0010.\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010/\u001a\u00020\fHÖ\u0001J\t\u00100\u001a\u00020\u0010HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0016R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0019R\u0011\u0010\n\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0019R\u0011\u0010\u000b\u001a\u00020\f¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001dR\u0011\u0010\r\u001a\u00020\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001fR\u0013\u0010\u000f\u001a\u0004\u0018\u00010\u0010¢\u0006\b\n\u0000\u001a\u0004\b \u0010!¨\u00061"}, d2 = {"Lcom/gunes/tv/SpeedTestState;", "", "stage", "Lcom/gunes/tv/SpeedTestStage;", "pingMs", "", "jitterMs", "currentSpeedMbps", "", "currentSpeedMbs", "peakSpeedMbps", "progressPercent", "", "verdict", "Lcom/gunes/tv/StreamQualityVerdict;", "errorMessage", "", "<init>", "(Lcom/gunes/tv/SpeedTestStage;JJDDDILcom/gunes/tv/StreamQualityVerdict;Ljava/lang/String;)V", "getStage", "()Lcom/gunes/tv/SpeedTestStage;", "getPingMs", "()J", "getJitterMs", "getCurrentSpeedMbps", "()D", "getCurrentSpeedMbs", "getPeakSpeedMbps", "getProgressPercent", "()I", "getVerdict", "()Lcom/gunes/tv/StreamQualityVerdict;", "getErrorMessage", "()Ljava/lang/String;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class SpeedTestState {
    public static final int $stable = 0;
    private final double currentSpeedMbps;
    private final double currentSpeedMbs;
    private final String errorMessage;
    private final long jitterMs;
    private final double peakSpeedMbps;
    private final long pingMs;
    private final int progressPercent;
    private final SpeedTestStage stage;
    private final StreamQualityVerdict verdict;

    public SpeedTestState() {
        this(null, 0L, 0L, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, 0, null, null, FrameMetricsAggregator.EVERY_DURATION, null);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final SpeedTestStage getStage() {
        return this.stage;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getPingMs() {
        return this.pingMs;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getJitterMs() {
        return this.jitterMs;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final double getCurrentSpeedMbps() {
        return this.currentSpeedMbps;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final double getCurrentSpeedMbs() {
        return this.currentSpeedMbs;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final double getPeakSpeedMbps() {
        return this.peakSpeedMbps;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final int getProgressPercent() {
        return this.progressPercent;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final StreamQualityVerdict getVerdict() {
        return this.verdict;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getErrorMessage() {
        return this.errorMessage;
    }

    public final SpeedTestState copy(SpeedTestStage stage, long pingMs, long jitterMs, double currentSpeedMbps, double currentSpeedMbs, double peakSpeedMbps, int progressPercent, StreamQualityVerdict verdict, String errorMessage) {
        Intrinsics.checkNotNullParameter(stage, "stage");
        Intrinsics.checkNotNullParameter(verdict, "verdict");
        return new SpeedTestState(stage, pingMs, jitterMs, currentSpeedMbps, currentSpeedMbs, peakSpeedMbps, progressPercent, verdict, errorMessage);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof SpeedTestState)) {
            return false;
        }
        SpeedTestState speedTestState = (SpeedTestState) other;
        return this.stage == speedTestState.stage && this.pingMs == speedTestState.pingMs && this.jitterMs == speedTestState.jitterMs && Double.compare(this.currentSpeedMbps, speedTestState.currentSpeedMbps) == 0 && Double.compare(this.currentSpeedMbs, speedTestState.currentSpeedMbs) == 0 && Double.compare(this.peakSpeedMbps, speedTestState.peakSpeedMbps) == 0 && this.progressPercent == speedTestState.progressPercent && this.verdict == speedTestState.verdict && Intrinsics.areEqual(this.errorMessage, speedTestState.errorMessage);
    }

    public int hashCode() {
        int iHashCode = ((((((((((((((this.stage.hashCode() * 31) + Long.hashCode(this.pingMs)) * 31) + Long.hashCode(this.jitterMs)) * 31) + Double.hashCode(this.currentSpeedMbps)) * 31) + Double.hashCode(this.currentSpeedMbs)) * 31) + Double.hashCode(this.peakSpeedMbps)) * 31) + Integer.hashCode(this.progressPercent)) * 31) + this.verdict.hashCode()) * 31;
        String str = this.errorMessage;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    public String toString() {
        return "SpeedTestState(stage=" + this.stage + ", pingMs=" + this.pingMs + ", jitterMs=" + this.jitterMs + ", currentSpeedMbps=" + this.currentSpeedMbps + ", currentSpeedMbs=" + this.currentSpeedMbs + ", peakSpeedMbps=" + this.peakSpeedMbps + ", progressPercent=" + this.progressPercent + ", verdict=" + this.verdict + ", errorMessage=" + this.errorMessage + ")";
    }

    public SpeedTestState(SpeedTestStage stage, long j, long j2, double d, double d2, double d3, int i, StreamQualityVerdict verdict, String str) {
        Intrinsics.checkNotNullParameter(stage, "stage");
        Intrinsics.checkNotNullParameter(verdict, "verdict");
        this.stage = stage;
        this.pingMs = j;
        this.jitterMs = j2;
        this.currentSpeedMbps = d;
        this.currentSpeedMbs = d2;
        this.peakSpeedMbps = d3;
        this.progressPercent = i;
        this.verdict = verdict;
        this.errorMessage = str;
    }

    public /* synthetic */ SpeedTestState(SpeedTestStage speedTestStage, long j, long j2, double d, double d2, double d3, int i, StreamQualityVerdict streamQualityVerdict, String str, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this((i2 & 1) != 0 ? SpeedTestStage.IDLE : speedTestStage, (i2 & 2) != 0 ? 0L : j, (i2 & 4) == 0 ? j2 : 0L, (i2 & 8) != 0 ? 0.0d : d, (i2 & 16) != 0 ? 0.0d : d2, (i2 & 32) == 0 ? d3 : FirebaseRemoteConfig.DEFAULT_VALUE_FOR_DOUBLE, (i2 & 64) != 0 ? 0 : i, (i2 & 128) != 0 ? StreamQualityVerdict.GOOD : streamQualityVerdict, (i2 & 256) != 0 ? null : str);
    }

    public final SpeedTestStage getStage() {
        return this.stage;
    }

    public final long getPingMs() {
        return this.pingMs;
    }

    public final long getJitterMs() {
        return this.jitterMs;
    }

    public final double getCurrentSpeedMbps() {
        return this.currentSpeedMbps;
    }

    public final double getCurrentSpeedMbs() {
        return this.currentSpeedMbs;
    }

    public final double getPeakSpeedMbps() {
        return this.peakSpeedMbps;
    }

    public final int getProgressPercent() {
        return this.progressPercent;
    }

    public final StreamQualityVerdict getVerdict() {
        return this.verdict;
    }

    public final String getErrorMessage() {
        return this.errorMessage;
    }
}

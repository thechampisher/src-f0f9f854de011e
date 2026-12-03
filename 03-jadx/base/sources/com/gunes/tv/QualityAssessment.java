package com.gunes.tv;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LiveStreamQualityMonitor.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0015\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0087\b\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u0007\u0012\u0006\u0010\u000b\u001a\u00020\f¢\u0006\u0004\b\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001c\u001a\u00020\u0007HÆ\u0003J\t\u0010\u001d\u001a\u00020\tHÆ\u0003J\t\u0010\u001e\u001a\u00020\u0007HÆ\u0003J\t\u0010\u001f\u001a\u00020\fHÆ\u0003JE\u0010 \u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u00072\b\b\u0002\u0010\u000b\u001a\u00020\fHÆ\u0001J\u0013\u0010!\u001a\u00020\"2\b\u0010#\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010$\u001a\u00020\u0007HÖ\u0001J\t\u0010%\u001a\u00020\fHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\n\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0014R\u0011\u0010\u000b\u001a\u00020\f¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019¨\u0006&"}, d2 = {"Lcom/gunes/tv/QualityAssessment;", "", "verdict", "Lcom/gunes/tv/QualityVerdict;", "ongoingBufferingMs", "", "rebufferCountInWindow", "", "bufferingRatio", "", "behindLiveCountInWindow", "reason", "", "<init>", "(Lcom/gunes/tv/QualityVerdict;JIFILjava/lang/String;)V", "getVerdict", "()Lcom/gunes/tv/QualityVerdict;", "getOngoingBufferingMs", "()J", "getRebufferCountInWindow", "()I", "getBufferingRatio", "()F", "getBehindLiveCountInWindow", "getReason", "()Ljava/lang/String;", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class QualityAssessment {
    public static final int $stable = 0;
    private final int behindLiveCountInWindow;
    private final float bufferingRatio;
    private final long ongoingBufferingMs;
    private final String reason;
    private final int rebufferCountInWindow;
    private final QualityVerdict verdict;

    public static /* synthetic */ QualityAssessment copy$default(QualityAssessment qualityAssessment, QualityVerdict qualityVerdict, long j, int i, float f, int i2, String str, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            qualityVerdict = qualityAssessment.verdict;
        }
        if ((i3 & 2) != 0) {
            j = qualityAssessment.ongoingBufferingMs;
        }
        if ((i3 & 4) != 0) {
            i = qualityAssessment.rebufferCountInWindow;
        }
        if ((i3 & 8) != 0) {
            f = qualityAssessment.bufferingRatio;
        }
        if ((i3 & 16) != 0) {
            i2 = qualityAssessment.behindLiveCountInWindow;
        }
        if ((i3 & 32) != 0) {
            str = qualityAssessment.reason;
        }
        return qualityAssessment.copy(qualityVerdict, j, i, f, i2, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final QualityVerdict getVerdict() {
        return this.verdict;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getOngoingBufferingMs() {
        return this.ongoingBufferingMs;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final int getRebufferCountInWindow() {
        return this.rebufferCountInWindow;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final float getBufferingRatio() {
        return this.bufferingRatio;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final int getBehindLiveCountInWindow() {
        return this.behindLiveCountInWindow;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getReason() {
        return this.reason;
    }

    public final QualityAssessment copy(QualityVerdict verdict, long ongoingBufferingMs, int rebufferCountInWindow, float bufferingRatio, int behindLiveCountInWindow, String reason) {
        Intrinsics.checkNotNullParameter(verdict, "verdict");
        Intrinsics.checkNotNullParameter(reason, "reason");
        return new QualityAssessment(verdict, ongoingBufferingMs, rebufferCountInWindow, bufferingRatio, behindLiveCountInWindow, reason);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof QualityAssessment)) {
            return false;
        }
        QualityAssessment qualityAssessment = (QualityAssessment) other;
        return this.verdict == qualityAssessment.verdict && this.ongoingBufferingMs == qualityAssessment.ongoingBufferingMs && this.rebufferCountInWindow == qualityAssessment.rebufferCountInWindow && Float.compare(this.bufferingRatio, qualityAssessment.bufferingRatio) == 0 && this.behindLiveCountInWindow == qualityAssessment.behindLiveCountInWindow && Intrinsics.areEqual(this.reason, qualityAssessment.reason);
    }

    public int hashCode() {
        return (((((((((this.verdict.hashCode() * 31) + Long.hashCode(this.ongoingBufferingMs)) * 31) + Integer.hashCode(this.rebufferCountInWindow)) * 31) + Float.hashCode(this.bufferingRatio)) * 31) + Integer.hashCode(this.behindLiveCountInWindow)) * 31) + this.reason.hashCode();
    }

    public String toString() {
        return "QualityAssessment(verdict=" + this.verdict + ", ongoingBufferingMs=" + this.ongoingBufferingMs + ", rebufferCountInWindow=" + this.rebufferCountInWindow + ", bufferingRatio=" + this.bufferingRatio + ", behindLiveCountInWindow=" + this.behindLiveCountInWindow + ", reason=" + this.reason + ")";
    }

    public QualityAssessment(QualityVerdict verdict, long j, int i, float f, int i2, String reason) {
        Intrinsics.checkNotNullParameter(verdict, "verdict");
        Intrinsics.checkNotNullParameter(reason, "reason");
        this.verdict = verdict;
        this.ongoingBufferingMs = j;
        this.rebufferCountInWindow = i;
        this.bufferingRatio = f;
        this.behindLiveCountInWindow = i2;
        this.reason = reason;
    }

    public final QualityVerdict getVerdict() {
        return this.verdict;
    }

    public final long getOngoingBufferingMs() {
        return this.ongoingBufferingMs;
    }

    public final int getRebufferCountInWindow() {
        return this.rebufferCountInWindow;
    }

    public final float getBufferingRatio() {
        return this.bufferingRatio;
    }

    public final int getBehindLiveCountInWindow() {
        return this.behindLiveCountInWindow;
    }

    public final String getReason() {
        return this.reason;
    }
}

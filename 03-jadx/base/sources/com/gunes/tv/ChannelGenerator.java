package com.gunes.tv;

import com.google.firebase.analytics.FirebaseAnalytics;
import java.io.Serializable;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ChannelGenerator.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0007\b\u0007\u0018\u00002\u00020\u0001B\u001d\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\u0006\u0010\t\u001a\u00020\nJ\u0006\u0010\u000b\u001a\u00020\nJ\u0006\u0010\f\u001a\u00020\rJ\u0006\u0010\u000e\u001a\u00020\rJ\u000e\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\u0006J\b\u0010\u0011\u001a\u0004\u0018\u00010\u0004J\u0006\u0010\u0012\u001a\u00020\u0006J\f\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003R\u0014\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/ChannelGenerator;", "Ljava/io/Serializable;", "channels", "", "Lcom/gunes/tv/Channel;", "currentIndex", "", "<init>", "(Ljava/util/List;I)V", "hasNext", "", "hasPrev", "next", "", "prev", "goTo", FirebaseAnalytics.Param.INDEX, "getCurrent", "getCurrentIndex", "getChannels", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class ChannelGenerator implements Serializable {
    public static final int $stable = 8;
    private final List<Channel> channels;
    private int currentIndex;

    public ChannelGenerator(List<Channel> channels, int i) {
        Intrinsics.checkNotNullParameter(channels, "channels");
        this.channels = channels;
        this.currentIndex = i;
    }

    public final boolean hasNext() {
        return this.currentIndex < this.channels.size() - 1;
    }

    public final boolean hasPrev() {
        return this.currentIndex > 0;
    }

    public final void next() {
        if (hasNext()) {
            this.currentIndex++;
        }
    }

    public final void prev() {
        if (hasPrev()) {
            this.currentIndex--;
        }
    }

    public final void goTo(int index) {
        if (index < 0 || index >= this.channels.size()) {
            return;
        }
        this.currentIndex = index;
    }

    public final Channel getCurrent() {
        return (Channel) CollectionsKt.getOrNull(this.channels, this.currentIndex);
    }

    public final int getCurrentIndex() {
        return this.currentIndex;
    }

    public final List<Channel> getChannels() {
        return this.channels;
    }
}

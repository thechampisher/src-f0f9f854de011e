package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* JADX INFO: compiled from: PlayerFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010 \n\u0002\b\r\b\u0087\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u001f\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00030\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bj\u0002\b\fj\u0002\b\rj\u0002\b\u000ej\u0002\b\u000fj\u0002\b\u0010j\u0002\b\u0011¨\u0006\u0012"}, d2 = {"Lcom/gunes/tv/RadioAnimation;", "", "titleRes", "", "resourceIds", "", "<init>", "(Ljava/lang/String;IILjava/util/List;)V", "getTitleRes", "()I", "getResourceIds", "()Ljava/util/List;", "SHUFFLE", "SOUNDWAVE_1", "SOUNDWAVE_2", "SOUNDWAVE_3", "SOUNDWAVE_4", "SOMİNE", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public enum RadioAnimation {
    SHUFFLE(R.string.anim_shuffle, CollectionsKt.listOf((Object[]) new Integer[]{Integer.valueOf(R.raw.soundwave1), Integer.valueOf(R.raw.soundwave2), Integer.valueOf(R.raw.soundwave3), Integer.valueOf(R.raw.soundwave4)})),
    SOUNDWAVE_1(R.string.anim_soundwave1, CollectionsKt.listOf(Integer.valueOf(R.raw.soundwave1))),
    SOUNDWAVE_2(R.string.anim_soundwave2, CollectionsKt.listOf(Integer.valueOf(R.raw.soundwave2))),
    SOUNDWAVE_3(R.string.anim_soundwave3, CollectionsKt.listOf(Integer.valueOf(R.raw.soundwave3))),
    SOUNDWAVE_4(R.string.anim_soundwave4, CollectionsKt.listOf(Integer.valueOf(R.raw.soundwave4))),
    f45SOMNE(R.string.anim_somine, CollectionsKt.listOf(Integer.valueOf(R.raw.somine)));

    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries(values());
    private final List<Integer> resourceIds;
    private final int titleRes;

    public static EnumEntries<RadioAnimation> getEntries() {
        return $ENTRIES;
    }

    RadioAnimation(int i, List list) {
        this.titleRes = i;
        this.resourceIds = list;
    }

    public final List<Integer> getResourceIds() {
        return this.resourceIds;
    }

    public final int getTitleRes() {
        return this.titleRes;
    }
}

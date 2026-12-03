package com.gunes.tv;

import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppBackupManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b!\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B±\u0001\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00070\t\u0012\u000e\b\u0002\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u000b0\t\u0012\u000e\b\u0002\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\t\u0012\u000e\b\u0002\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\t\u0012\u000e\b\u0002\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\t\u0012\u000e\b\u0002\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\t\u0012\u000e\b\u0002\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00150\t\u0012\u000e\b\u0002\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00170\t\u0012\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u0007¢\u0006\u0004\b\u0019\u0010\u001aJ\t\u0010+\u001a\u00020\u0003HÆ\u0003J\t\u0010,\u001a\u00020\u0005HÆ\u0003J\t\u0010-\u001a\u00020\u0007HÆ\u0003J\u000f\u0010.\u001a\b\u0012\u0004\u0012\u00020\u00070\tHÆ\u0003J\u000f\u0010/\u001a\b\u0012\u0004\u0012\u00020\u000b0\tHÆ\u0003J\u000f\u00100\u001a\b\u0012\u0004\u0012\u00020\r0\tHÆ\u0003J\u000f\u00101\u001a\b\u0012\u0004\u0012\u00020\u000f0\tHÆ\u0003J\u000f\u00102\u001a\b\u0012\u0004\u0012\u00020\u00110\tHÆ\u0003J\u000f\u00103\u001a\b\u0012\u0004\u0012\u00020\u00130\tHÆ\u0003J\u000f\u00104\u001a\b\u0012\u0004\u0012\u00020\u00150\tHÆ\u0003J\u000f\u00105\u001a\b\u0012\u0004\u0012\u00020\u00170\tHÆ\u0003J\u000b\u00106\u001a\u0004\u0018\u00010\u0007HÆ\u0003J³\u0001\u00107\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00070\t2\u000e\b\u0002\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u000b0\t2\u000e\b\u0002\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\t2\u000e\b\u0002\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\t2\u000e\b\u0002\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\t2\u000e\b\u0002\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\t2\u000e\b\u0002\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00150\t2\u000e\b\u0002\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00170\t2\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u0007HÆ\u0001J\u0013\u00108\u001a\u0002092\b\u0010:\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010;\u001a\u00020\u0003HÖ\u0001J\t\u0010<\u001a\u00020\u0007HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010 R\u0017\u0010\b\u001a\b\u0012\u0004\u0012\u00020\u00070\t¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"R\u0017\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u000b0\t¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\"R\u0017\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\t¢\u0006\b\n\u0000\u001a\u0004\b$\u0010\"R\u0017\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\t¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\"R\u0017\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\t¢\u0006\b\n\u0000\u001a\u0004\b&\u0010\"R\u0017\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\t¢\u0006\b\n\u0000\u001a\u0004\b'\u0010\"R\u0017\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00150\t¢\u0006\b\n\u0000\u001a\u0004\b(\u0010\"R\u0017\u0010\u0016\u001a\b\u0012\u0004\u0012\u00020\u00170\t¢\u0006\b\n\u0000\u001a\u0004\b)\u0010\"R\u0013\u0010\u0018\u001a\u0004\u0018\u00010\u0007¢\u0006\b\n\u0000\u001a\u0004\b*\u0010 ¨\u0006="}, d2 = {"Lcom/gunes/tv/BackupPayload;", "", "formatVersion", "", "createdAtEpochMs", "", "appVersionName", "", "includedSections", "", "preferences", "Lcom/gunes/tv/PreferenceFileBackup;", "vodSources", "Lcom/gunes/tv/VodSource;", "watchlistItems", "Lcom/gunes/tv/WatchlistItem;", "playbackStates", "Lcom/gunes/tv/PlaybackState;", "userChannelLists", "Lcom/gunes/tv/UserChannelListEntity;", "userChannelListItems", "Lcom/gunes/tv/UserChannelListItemEntity;", "files", "Lcom/gunes/tv/BackupFileRef;", "checksumSha256", "<init>", "(IJLjava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V", "getFormatVersion", "()I", "getCreatedAtEpochMs", "()J", "getAppVersionName", "()Ljava/lang/String;", "getIncludedSections", "()Ljava/util/List;", "getPreferences", "getVodSources", "getWatchlistItems", "getPlaybackStates", "getUserChannelLists", "getUserChannelListItems", "getFiles", "getChecksumSha256", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "copy", "equals", "", "other", "hashCode", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
final /* data */ class BackupPayload {
    private final String appVersionName;
    private final String checksumSha256;
    private final long createdAtEpochMs;
    private final List<BackupFileRef> files;
    private final int formatVersion;
    private final List<String> includedSections;
    private final List<PlaybackState> playbackStates;
    private final List<PreferenceFileBackup> preferences;
    private final List<UserChannelListItemEntity> userChannelListItems;
    private final List<UserChannelListEntity> userChannelLists;
    private final List<VodSource> vodSources;
    private final List<WatchlistItem> watchlistItems;

    public BackupPayload() {
        this(0, 0L, null, null, null, null, null, null, null, null, null, null, 4095, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ BackupPayload copy$default(BackupPayload backupPayload, int i, long j, String str, List list, List list2, List list3, List list4, List list5, List list6, List list7, List list8, String str2, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = backupPayload.formatVersion;
        }
        return backupPayload.copy(i, (i2 & 2) != 0 ? backupPayload.createdAtEpochMs : j, (i2 & 4) != 0 ? backupPayload.appVersionName : str, (i2 & 8) != 0 ? backupPayload.includedSections : list, (i2 & 16) != 0 ? backupPayload.preferences : list2, (i2 & 32) != 0 ? backupPayload.vodSources : list3, (i2 & 64) != 0 ? backupPayload.watchlistItems : list4, (i2 & 128) != 0 ? backupPayload.playbackStates : list5, (i2 & 256) != 0 ? backupPayload.userChannelLists : list6, (i2 & 512) != 0 ? backupPayload.userChannelListItems : list7, (i2 & 1024) != 0 ? backupPayload.files : list8, (i2 & 2048) != 0 ? backupPayload.checksumSha256 : str2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getFormatVersion() {
        return this.formatVersion;
    }

    public final List<UserChannelListItemEntity> component10() {
        return this.userChannelListItems;
    }

    public final List<BackupFileRef> component11() {
        return this.files;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final String getChecksumSha256() {
        return this.checksumSha256;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getCreatedAtEpochMs() {
        return this.createdAtEpochMs;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getAppVersionName() {
        return this.appVersionName;
    }

    public final List<String> component4() {
        return this.includedSections;
    }

    public final List<PreferenceFileBackup> component5() {
        return this.preferences;
    }

    public final List<VodSource> component6() {
        return this.vodSources;
    }

    public final List<WatchlistItem> component7() {
        return this.watchlistItems;
    }

    public final List<PlaybackState> component8() {
        return this.playbackStates;
    }

    public final List<UserChannelListEntity> component9() {
        return this.userChannelLists;
    }

    public final BackupPayload copy(int formatVersion, long createdAtEpochMs, String appVersionName, List<String> includedSections, List<PreferenceFileBackup> preferences, List<VodSource> vodSources, List<WatchlistItem> watchlistItems, List<PlaybackState> playbackStates, List<UserChannelListEntity> userChannelLists, List<UserChannelListItemEntity> userChannelListItems, List<BackupFileRef> files, String checksumSha256) {
        Intrinsics.checkNotNullParameter(appVersionName, "appVersionName");
        Intrinsics.checkNotNullParameter(includedSections, "includedSections");
        Intrinsics.checkNotNullParameter(preferences, "preferences");
        Intrinsics.checkNotNullParameter(vodSources, "vodSources");
        Intrinsics.checkNotNullParameter(watchlistItems, "watchlistItems");
        Intrinsics.checkNotNullParameter(playbackStates, "playbackStates");
        Intrinsics.checkNotNullParameter(userChannelLists, "userChannelLists");
        Intrinsics.checkNotNullParameter(userChannelListItems, "userChannelListItems");
        Intrinsics.checkNotNullParameter(files, "files");
        return new BackupPayload(formatVersion, createdAtEpochMs, appVersionName, includedSections, preferences, vodSources, watchlistItems, playbackStates, userChannelLists, userChannelListItems, files, checksumSha256);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BackupPayload)) {
            return false;
        }
        BackupPayload backupPayload = (BackupPayload) other;
        return this.formatVersion == backupPayload.formatVersion && this.createdAtEpochMs == backupPayload.createdAtEpochMs && Intrinsics.areEqual(this.appVersionName, backupPayload.appVersionName) && Intrinsics.areEqual(this.includedSections, backupPayload.includedSections) && Intrinsics.areEqual(this.preferences, backupPayload.preferences) && Intrinsics.areEqual(this.vodSources, backupPayload.vodSources) && Intrinsics.areEqual(this.watchlistItems, backupPayload.watchlistItems) && Intrinsics.areEqual(this.playbackStates, backupPayload.playbackStates) && Intrinsics.areEqual(this.userChannelLists, backupPayload.userChannelLists) && Intrinsics.areEqual(this.userChannelListItems, backupPayload.userChannelListItems) && Intrinsics.areEqual(this.files, backupPayload.files) && Intrinsics.areEqual(this.checksumSha256, backupPayload.checksumSha256);
    }

    public int hashCode() {
        int iHashCode = ((((((((((((((((((((Integer.hashCode(this.formatVersion) * 31) + Long.hashCode(this.createdAtEpochMs)) * 31) + this.appVersionName.hashCode()) * 31) + this.includedSections.hashCode()) * 31) + this.preferences.hashCode()) * 31) + this.vodSources.hashCode()) * 31) + this.watchlistItems.hashCode()) * 31) + this.playbackStates.hashCode()) * 31) + this.userChannelLists.hashCode()) * 31) + this.userChannelListItems.hashCode()) * 31) + this.files.hashCode()) * 31;
        String str = this.checksumSha256;
        return iHashCode + (str == null ? 0 : str.hashCode());
    }

    public String toString() {
        return "BackupPayload(formatVersion=" + this.formatVersion + ", createdAtEpochMs=" + this.createdAtEpochMs + ", appVersionName=" + this.appVersionName + ", includedSections=" + this.includedSections + ", preferences=" + this.preferences + ", vodSources=" + this.vodSources + ", watchlistItems=" + this.watchlistItems + ", playbackStates=" + this.playbackStates + ", userChannelLists=" + this.userChannelLists + ", userChannelListItems=" + this.userChannelListItems + ", files=" + this.files + ", checksumSha256=" + this.checksumSha256 + ")";
    }

    public BackupPayload(int i, long j, String appVersionName, List<String> includedSections, List<PreferenceFileBackup> preferences, List<VodSource> vodSources, List<WatchlistItem> watchlistItems, List<PlaybackState> playbackStates, List<UserChannelListEntity> userChannelLists, List<UserChannelListItemEntity> userChannelListItems, List<BackupFileRef> files, String str) {
        Intrinsics.checkNotNullParameter(appVersionName, "appVersionName");
        Intrinsics.checkNotNullParameter(includedSections, "includedSections");
        Intrinsics.checkNotNullParameter(preferences, "preferences");
        Intrinsics.checkNotNullParameter(vodSources, "vodSources");
        Intrinsics.checkNotNullParameter(watchlistItems, "watchlistItems");
        Intrinsics.checkNotNullParameter(playbackStates, "playbackStates");
        Intrinsics.checkNotNullParameter(userChannelLists, "userChannelLists");
        Intrinsics.checkNotNullParameter(userChannelListItems, "userChannelListItems");
        Intrinsics.checkNotNullParameter(files, "files");
        this.formatVersion = i;
        this.createdAtEpochMs = j;
        this.appVersionName = appVersionName;
        this.includedSections = includedSections;
        this.preferences = preferences;
        this.vodSources = vodSources;
        this.watchlistItems = watchlistItems;
        this.playbackStates = playbackStates;
        this.userChannelLists = userChannelLists;
        this.userChannelListItems = userChannelListItems;
        this.files = files;
        this.checksumSha256 = str;
    }

    public final int getFormatVersion() {
        return this.formatVersion;
    }

    public final long getCreatedAtEpochMs() {
        return this.createdAtEpochMs;
    }

    public /* synthetic */ BackupPayload(int i, long j, String str, List list, List list2, List list3, List list4, List list5, List list6, List list7, List list8, String str2, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this((i2 & 1) != 0 ? 3 : i, (i2 & 2) != 0 ? 0L : j, (i2 & 4) != 0 ? "" : str, (i2 & 8) != 0 ? CollectionsKt.emptyList() : list, (i2 & 16) != 0 ? CollectionsKt.emptyList() : list2, (i2 & 32) != 0 ? CollectionsKt.emptyList() : list3, (i2 & 64) != 0 ? CollectionsKt.emptyList() : list4, (i2 & 128) != 0 ? CollectionsKt.emptyList() : list5, (i2 & 256) != 0 ? CollectionsKt.emptyList() : list6, (i2 & 512) != 0 ? CollectionsKt.emptyList() : list7, (i2 & 1024) != 0 ? CollectionsKt.emptyList() : list8, (i2 & 2048) != 0 ? null : str2);
    }

    public final String getAppVersionName() {
        return this.appVersionName;
    }

    public final List<String> getIncludedSections() {
        return this.includedSections;
    }

    public final List<PreferenceFileBackup> getPreferences() {
        return this.preferences;
    }

    public final List<VodSource> getVodSources() {
        return this.vodSources;
    }

    public final List<WatchlistItem> getWatchlistItems() {
        return this.watchlistItems;
    }

    public final List<PlaybackState> getPlaybackStates() {
        return this.playbackStates;
    }

    public final List<UserChannelListEntity> getUserChannelLists() {
        return this.userChannelLists;
    }

    public final List<UserChannelListItemEntity> getUserChannelListItems() {
        return this.userChannelListItems;
    }

    public final List<BackupFileRef> getFiles() {
        return this.files;
    }

    public final String getChecksumSha256() {
        return this.checksumSha256;
    }
}

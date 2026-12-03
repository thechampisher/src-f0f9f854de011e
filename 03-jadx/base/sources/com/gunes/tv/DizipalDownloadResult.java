package com.gunes.tv;

import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivityDizipalVod.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\b2\u0018\u00002\u00020\u0001:\u0002\u0004\u0005B\t\b\u0004¢\u0006\u0004\b\u0002\u0010\u0003\u0082\u0001\u0002\u0006\u0007¨\u0006\b"}, d2 = {"Lcom/gunes/tv/DizipalDownloadResult;", "", "<init>", "()V", "Downloaded", "NotModified", "Lcom/gunes/tv/DizipalDownloadResult$Downloaded;", "Lcom/gunes/tv/DizipalDownloadResult$NotModified;", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
abstract class DizipalDownloadResult {
    public /* synthetic */ DizipalDownloadResult(DefaultConstructorMarker defaultConstructorMarker) {
        this();
    }

    /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
    @Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u001f\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0014HÖ\u0001J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/DizipalDownloadResult$Downloaded;", "Lcom/gunes/tv/DizipalDownloadResult;", "file", "Ljava/io/File;", "etag", "", "<init>", "(Ljava/io/File;Ljava/lang/String;)V", "getFile", "()Ljava/io/File;", "getEtag", "()Ljava/lang/String;", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class Downloaded extends DizipalDownloadResult {
        public static final int $stable = 8;
        private final String etag;
        private final File file;

        public static /* synthetic */ Downloaded copy$default(Downloaded downloaded, File file, String str, int i, Object obj) {
            if ((i & 1) != 0) {
                file = downloaded.file;
            }
            if ((i & 2) != 0) {
                str = downloaded.etag;
            }
            return downloaded.copy(file, str);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final File getFile() {
            return this.file;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final String getEtag() {
            return this.etag;
        }

        public final Downloaded copy(File file, String etag) {
            Intrinsics.checkNotNullParameter(file, "file");
            return new Downloaded(file, etag);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Downloaded)) {
                return false;
            }
            Downloaded downloaded = (Downloaded) other;
            return Intrinsics.areEqual(this.file, downloaded.file) && Intrinsics.areEqual(this.etag, downloaded.etag);
        }

        public int hashCode() {
            int iHashCode = this.file.hashCode() * 31;
            String str = this.etag;
            return iHashCode + (str == null ? 0 : str.hashCode());
        }

        public String toString() {
            return "Downloaded(file=" + this.file + ", etag=" + this.etag + ")";
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public Downloaded(File file, String str) {
            super(null);
            Intrinsics.checkNotNullParameter(file, "file");
            this.file = file;
            this.etag = str;
        }

        public final String getEtag() {
            return this.etag;
        }

        public final File getFile() {
            return this.file;
        }
    }

    private DizipalDownloadResult() {
    }

    /* JADX INFO: compiled from: MainActivityDizipalVod.kt */
    @Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\t\u0010\b\u001a\u00020\u0003HÆ\u0003J\u0013\u0010\t\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\rHÖ\u0003J\t\u0010\u000e\u001a\u00020\u000fHÖ\u0001J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007¨\u0006\u0012"}, d2 = {"Lcom/gunes/tv/DizipalDownloadResult$NotModified;", "Lcom/gunes/tv/DizipalDownloadResult;", "cachedFile", "Ljava/io/File;", "<init>", "(Ljava/io/File;)V", "getCachedFile", "()Ljava/io/File;", "component1", "copy", "equals", "", "other", "", "hashCode", "", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class NotModified extends DizipalDownloadResult {
        public static final int $stable = 8;
        private final File cachedFile;

        public static /* synthetic */ NotModified copy$default(NotModified notModified, File file, int i, Object obj) {
            if ((i & 1) != 0) {
                file = notModified.cachedFile;
            }
            return notModified.copy(file);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final File getCachedFile() {
            return this.cachedFile;
        }

        public final NotModified copy(File cachedFile) {
            Intrinsics.checkNotNullParameter(cachedFile, "cachedFile");
            return new NotModified(cachedFile);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            return (other instanceof NotModified) && Intrinsics.areEqual(this.cachedFile, ((NotModified) other).cachedFile);
        }

        public int hashCode() {
            return this.cachedFile.hashCode();
        }

        public String toString() {
            return "NotModified(cachedFile=" + this.cachedFile + ")";
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public NotModified(File cachedFile) {
            super(null);
            Intrinsics.checkNotNullParameter(cachedFile, "cachedFile");
            this.cachedFile = cachedFile;
        }

        public final File getCachedFile() {
            return this.cachedFile;
        }
    }
}

package androidx.media3.extractor.metadata;

import androidx.media3.common.Label;
import com.google.common.base.Preconditions;
import com.google.common.primitives.Longs;
import java.util.Objects;

/* JADX INFO: loaded from: classes6.dex */
final class ChapterImpl implements Chapter {
    private final long endTimeMs;
    private final boolean isHidden;
    private final long startTimeMs;
    private final Label title;

    public ChapterImpl(long j, long j2, boolean z, Label label) {
        Preconditions.checkArgument(j == -9223372036854775807L || j2 == -9223372036854775807L || j <= j2);
        this.startTimeMs = j;
        this.endTimeMs = j2;
        this.isHidden = z;
        this.title = label;
    }

    @Override // androidx.media3.extractor.metadata.Chapter
    public long getStartTimeMs() {
        return this.startTimeMs;
    }

    @Override // androidx.media3.extractor.metadata.Chapter
    public long getEndTimeMs() {
        return this.endTimeMs;
    }

    @Override // androidx.media3.extractor.metadata.Chapter
    public boolean isHidden() {
        return this.isHidden;
    }

    @Override // androidx.media3.extractor.metadata.Chapter
    public Label getTitle() {
        return this.title;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            ChapterImpl chapterImpl = (ChapterImpl) obj;
            if (this.startTimeMs == chapterImpl.startTimeMs && this.endTimeMs == chapterImpl.endTimeMs && this.isHidden == chapterImpl.isHidden && Objects.equals(this.title, chapterImpl.title)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        int iHashCode = (((((527 + Longs.hashCode(this.startTimeMs)) * 31) + Longs.hashCode(this.endTimeMs)) * 31) + (this.isHidden ? 1 : 0)) * 31;
        Label label = this.title;
        return iHashCode + (label != null ? label.hashCode() : 0);
    }

    public String toString() {
        String str;
        StringBuilder sb = new StringBuilder("Chapter: startTimeMs=");
        long j = this.startTimeMs;
        sb.append(j == -9223372036854775807L ? "UNSET" : Long.valueOf(j));
        String str2 = "";
        if (this.endTimeMs == -9223372036854775807L) {
            str = "";
        } else {
            str = ", endTimeMs=" + this.endTimeMs;
        }
        sb.append(str);
        sb.append(this.isHidden ? ", hidden" : "");
        if (this.title != null) {
            str2 = ", title=" + this.title;
        }
        sb.append(str2);
        return sb.toString();
    }
}

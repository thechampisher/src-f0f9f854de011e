package androidx.media3.extractor.metadata.id3;

import androidx.media3.common.Label;
import androidx.media3.extractor.metadata.Chapter;
import com.google.common.base.Preconditions;
import java.util.Arrays;
import java.util.Objects;

/* JADX INFO: loaded from: classes6.dex */
public final class ChapterFrame extends Id3Frame implements Chapter {
    public static final String ID = "CHAP";
    public final String chapterId;
    public final long endOffset;
    public final int endTimeMs;
    public final long startOffset;
    public final int startTimeMs;
    private final Id3Frame[] subFrames;
    private final Label title;

    @Override // androidx.media3.extractor.metadata.Chapter
    public boolean isHidden() {
        return false;
    }

    public ChapterFrame(String str, int i, int i2, long j, long j2, Id3Frame[] id3FrameArr) {
        super("CHAP");
        Preconditions.checkArgument(i <= i2);
        this.chapterId = str;
        this.startTimeMs = i;
        this.endTimeMs = i2;
        String strFindTitle = findTitle(id3FrameArr);
        this.title = strFindTitle != null ? new Label(null, strFindTitle) : null;
        this.startOffset = j;
        this.endOffset = j2;
        this.subFrames = id3FrameArr;
    }

    public int getSubFrameCount() {
        return this.subFrames.length;
    }

    public Id3Frame getSubFrame(int i) {
        return this.subFrames[i];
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
    public Label getTitle() {
        return this.title;
    }

    private static String findTitle(Id3Frame[] id3FrameArr) {
        for (Id3Frame id3Frame : id3FrameArr) {
            if (id3Frame instanceof TextInformationFrame) {
                TextInformationFrame textInformationFrame = (TextInformationFrame) id3Frame;
                if (textInformationFrame.id.equals("TIT2") && !textInformationFrame.values.isEmpty()) {
                    return textInformationFrame.values.get(0);
                }
            }
        }
        return null;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            ChapterFrame chapterFrame = (ChapterFrame) obj;
            if (this.startTimeMs == chapterFrame.startTimeMs && this.endTimeMs == chapterFrame.endTimeMs && this.startOffset == chapterFrame.startOffset && this.endOffset == chapterFrame.endOffset && Objects.equals(this.chapterId, chapterFrame.chapterId) && Arrays.equals(this.subFrames, chapterFrame.subFrames)) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        int i = (((((((527 + this.startTimeMs) * 31) + this.endTimeMs) * 31) + ((int) this.startOffset)) * 31) + ((int) this.endOffset)) * 31;
        String str = this.chapterId;
        return i + (str != null ? str.hashCode() : 0);
    }
}

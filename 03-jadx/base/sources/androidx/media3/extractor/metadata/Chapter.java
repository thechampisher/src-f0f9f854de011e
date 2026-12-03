package androidx.media3.extractor.metadata;

import androidx.media3.common.Label;
import androidx.media3.common.Metadata;

/* JADX INFO: loaded from: classes6.dex */
public interface Chapter extends Metadata.Entry {
    long getEndTimeMs();

    long getStartTimeMs();

    Label getTitle();

    boolean isHidden();

    public static class Builder {
        private boolean isHidden;
        private Label title;
        private long startTimeMs = -9223372036854775807L;
        private long endTimeMs = -9223372036854775807L;

        public Builder setStartTimeMs(long j) {
            this.startTimeMs = j;
            return this;
        }

        public Builder setEndTimeMs(long j) {
            this.endTimeMs = j;
            return this;
        }

        public Builder setHidden(boolean z) {
            this.isHidden = z;
            return this;
        }

        public Builder setTitle(Label label) {
            this.title = label;
            return this;
        }

        public Chapter build() {
            return new ChapterImpl(this.startTimeMs, this.endTimeMs, this.isHidden, this.title);
        }
    }
}

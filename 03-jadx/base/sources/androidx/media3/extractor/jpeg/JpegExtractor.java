package androidx.media3.extractor.jpeg;

import android.util.Pair;
import androidx.media3.common.MimeTypes;
import androidx.media3.extractor.Extractor;
import androidx.media3.extractor.ExtractorInput;
import androidx.media3.extractor.ExtractorOutput;
import androidx.media3.extractor.PositionHolder;
import androidx.media3.extractor.SingleSampleExtractor;
import com.google.common.base.Preconditions;
import java.io.IOException;
import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;

/* JADX INFO: loaded from: classes6.dex */
public final class JpegExtractor implements Extractor {
    public static final int FLAG_READ_IMAGE = 1;
    private static final int JPEG_FILE_SIGNATURE = 65496;
    private static final int JPEG_FILE_SIGNATURE_LENGTH = 2;
    private Extractor activeExtractor;
    private ExtractorOutput extractorOutput;
    private final Extractor imageExtractor;
    private Pair<Long, Long> pendingSeek;
    private final Extractor videoExtractor;

    @Target({ElementType.TYPE_USE})
    @Documented
    @Retention(RetentionPolicy.SOURCE)
    public @interface Flags {
    }

    public JpegExtractor() {
        this(0);
    }

    public JpegExtractor(int i) {
        this.imageExtractor = new SingleSampleExtractor(JPEG_FILE_SIGNATURE, 2, MimeTypes.IMAGE_JPEG);
        this.videoExtractor = (i & 1) == 0 ? new JpegMotionPhotoExtractor() : null;
    }

    @Override // androidx.media3.extractor.Extractor
    public boolean sniff(ExtractorInput extractorInput) throws IOException {
        Extractor extractor = this.videoExtractor;
        if (extractor != null && extractor.sniff(extractorInput)) {
            return true;
        }
        extractorInput.resetPeekPosition();
        return this.imageExtractor.sniff(extractorInput);
    }

    @Override // androidx.media3.extractor.Extractor
    public void init(ExtractorOutput extractorOutput) {
        this.extractorOutput = extractorOutput;
        if (this.videoExtractor == null) {
            Extractor extractor = this.imageExtractor;
            this.activeExtractor = extractor;
            extractor.init(extractorOutput);
        }
    }

    @Override // androidx.media3.extractor.Extractor
    public int read(ExtractorInput extractorInput, PositionHolder positionHolder) throws IOException {
        if (this.activeExtractor == null) {
            assignActiveExtractor(extractorInput);
        }
        return this.activeExtractor.read(extractorInput, positionHolder);
    }

    @Override // androidx.media3.extractor.Extractor
    public void seek(long j, long j2) {
        Extractor extractor = this.activeExtractor;
        if (extractor != null) {
            extractor.seek(j, j2);
        } else {
            this.pendingSeek = Pair.create(Long.valueOf(j), Long.valueOf(j2));
        }
    }

    @Override // androidx.media3.extractor.Extractor
    public void release() {
        Extractor extractor = this.videoExtractor;
        if (extractor != null) {
            extractor.release();
        }
        this.imageExtractor.release();
    }

    @EnsuresNonNull({"this.activeExtractor"})
    private void assignActiveExtractor(ExtractorInput extractorInput) throws IOException {
        Preconditions.checkState(this.activeExtractor == null);
        this.activeExtractor = ((Extractor) Preconditions.checkNotNull(this.videoExtractor)).sniff(extractorInput) ? this.videoExtractor : this.imageExtractor;
        extractorInput.resetPeekPosition();
        Pair<Long, Long> pair = this.pendingSeek;
        if (pair != null) {
            this.activeExtractor.seek(((Long) pair.first).longValue(), ((Long) this.pendingSeek.second).longValue());
            this.pendingSeek = null;
        }
        this.activeExtractor.init((ExtractorOutput) Preconditions.checkNotNull(this.extractorOutput));
    }
}

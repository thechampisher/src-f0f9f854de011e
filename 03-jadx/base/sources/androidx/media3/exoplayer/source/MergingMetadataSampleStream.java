package androidx.media3.exoplayer.source;

import android.util.LongSparseArray;
import androidx.media3.common.Format;
import androidx.media3.decoder.DecoderInputBuffer;
import androidx.media3.exoplayer.FormatHolder;
import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes6.dex */
final class MergingMetadataSampleStream implements SampleStream {
    private static final int DEFAULT_MAX_NUM_REORDER_SAMPLES = 16;
    private byte[] activeMetadata;
    private final int maxCacheSize;
    private final SampleStream metadataSampleStream;
    private boolean metadataStreamEnded;
    private boolean metadataTrackInvalid;
    private final SampleStream videoSampleStream;
    private final FormatHolder metadataFormatHolder = new FormatHolder();
    private final DecoderInputBuffer metadataBuffer = new DecoderInputBuffer(1);
    private final LongSparseArray<byte[]> metadataCache = new LongSparseArray<>();
    private long lastMetadataPtsUs = -9223372036854775807L;

    MergingMetadataSampleStream(SampleStream sampleStream, SampleStream sampleStream2, Format format) {
        this.videoSampleStream = sampleStream;
        this.metadataSampleStream = sampleStream2;
        this.maxCacheSize = getMaxCacheSize(format);
    }

    SampleStream getPrimaryStream() {
        return this.videoSampleStream;
    }

    SampleStream getMetadataStream() {
        return this.metadataSampleStream;
    }

    @Override // androidx.media3.exoplayer.source.SampleStream
    public boolean isReady() {
        return this.videoSampleStream.isReady();
    }

    @Override // androidx.media3.exoplayer.source.SampleStream
    public void maybeThrowError() throws IOException {
        this.videoSampleStream.maybeThrowError();
        if (this.metadataTrackInvalid) {
            return;
        }
        this.metadataSampleStream.maybeThrowError();
    }

    @Override // androidx.media3.exoplayer.source.SampleStream
    public int readData(FormatHolder formatHolder, DecoderInputBuffer decoderInputBuffer, int i) {
        int data = this.videoSampleStream.readData(formatHolder, decoderInputBuffer, i);
        if (data == -4 && !decoderInputBuffer.isEndOfStream() && (i & 4) == 0 && (i & 1) == 0 && !this.metadataTrackInvalid) {
            populateMetadataCache(decoderInputBuffer.timeUs);
            byte[] bArrFindActiveMetadata = findActiveMetadata(decoderInputBuffer.timeUs);
            if (bArrFindActiveMetadata != null) {
                attachSupplementalData(decoderInputBuffer, bArrFindActiveMetadata);
            }
        }
        return data;
    }

    @Override // androidx.media3.exoplayer.source.SampleStream
    public int skipData(long j) {
        return this.videoSampleStream.skipData(j);
    }

    @Override // androidx.media3.exoplayer.source.SampleStream
    public int getFlags() {
        return this.videoSampleStream.getFlags();
    }

    void reset() {
        this.metadataCache.clear();
        this.activeMetadata = null;
        this.lastMetadataPtsUs = -9223372036854775807L;
        this.metadataTrackInvalid = false;
        this.metadataStreamEnded = false;
        this.metadataBuffer.clear();
    }

    private void populateMetadataCache(long j) {
        int length;
        if (this.metadataStreamEnded) {
            return;
        }
        while (true) {
            this.metadataBuffer.clear();
            int i = 0;
            int data = this.metadataSampleStream.readData(this.metadataFormatHolder, this.metadataBuffer, 0);
            if (data == -3) {
                return;
            }
            if (data != -5) {
                if (this.metadataBuffer.isEndOfStream()) {
                    this.metadataStreamEnded = true;
                    return;
                }
                long j2 = this.metadataBuffer.timeUs;
                long j3 = this.lastMetadataPtsUs;
                if (j3 != -9223372036854775807L && j2 < j3) {
                    this.metadataTrackInvalid = true;
                    this.metadataCache.clear();
                    this.activeMetadata = null;
                }
                this.lastMetadataPtsUs = j2;
                ByteBuffer byteBuffer = this.metadataBuffer.data;
                if (!this.metadataTrackInvalid && byteBuffer != null) {
                    this.metadataBuffer.flip();
                    Format format = this.metadataFormatHolder.format;
                    if (format != null) {
                        length = 0;
                        for (int i2 = 0; i2 < format.initializationData.size(); i2++) {
                            length += format.initializationData.get(i2).length;
                        }
                    } else {
                        length = 0;
                    }
                    byte[] bArr = new byte[length + byteBuffer.remaining()];
                    if (format != null) {
                        int length2 = 0;
                        for (int i3 = 0; i3 < format.initializationData.size(); i3++) {
                            byte[] bArr2 = format.initializationData.get(i3);
                            System.arraycopy(bArr2, 0, bArr, length2, bArr2.length);
                            length2 += bArr2.length;
                        }
                        i = length2;
                    }
                    byteBuffer.get(bArr, i, byteBuffer.remaining());
                    this.metadataCache.put(j2, bArr);
                    evictCacheIfNeeded();
                }
                if (j2 > j) {
                    return;
                }
            }
        }
    }

    private byte[] findActiveMetadata(long j) {
        byte[] bArrValueAt;
        int size = this.metadataCache.size() - 1;
        while (true) {
            if (size < 0) {
                bArrValueAt = null;
                break;
            }
            if (this.metadataCache.keyAt(size) <= j) {
                bArrValueAt = this.metadataCache.valueAt(size);
                break;
            }
            size--;
        }
        if (bArrValueAt != null) {
            this.activeMetadata = bArrValueAt;
        }
        return this.activeMetadata;
    }

    private static void attachSupplementalData(DecoderInputBuffer decoderInputBuffer, byte[] bArr) {
        decoderInputBuffer.resetSupplementalData(bArr.length);
        decoderInputBuffer.supplementalData.put(bArr);
        decoderInputBuffer.addFlag(268435456);
    }

    private void evictCacheIfNeeded() {
        while (this.metadataCache.size() > this.maxCacheSize) {
            this.metadataCache.removeAt(0);
        }
    }

    private static int getMaxCacheSize(Format format) {
        if (format.maxNumReorderSamples != -1) {
            return format.maxNumReorderSamples + 2;
        }
        return 18;
    }
}

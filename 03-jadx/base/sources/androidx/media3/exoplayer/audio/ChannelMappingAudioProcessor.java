package androidx.media3.exoplayer.audio;

import androidx.media3.common.audio.AudioProcessor;
import androidx.media3.common.audio.BaseAudioProcessor;
import androidx.media3.common.util.Util;
import com.google.common.base.Preconditions;
import com.google.common.primitives.ImmutableIntArray;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes6.dex */
public final class ChannelMappingAudioProcessor extends BaseAudioProcessor {
    private ImmutableIntArray outputChannels;
    private ImmutableIntArray pendingOutputChannels;

    @Deprecated
    public void setChannelMap(int[] iArr) {
        setChannelMap(iArr == null ? null : ImmutableIntArray.copyOf(iArr));
    }

    public void setChannelMap(ImmutableIntArray immutableIntArray) {
        this.pendingOutputChannels = immutableIntArray;
    }

    @Override // androidx.media3.common.audio.BaseAudioProcessor
    public AudioProcessor.AudioFormat onConfigure(AudioProcessor.AudioFormat audioFormat) throws AudioProcessor.UnhandledAudioFormatException {
        ImmutableIntArray immutableIntArray = this.pendingOutputChannels;
        if (immutableIntArray == null) {
            return AudioProcessor.AudioFormat.NOT_SET;
        }
        if (!Util.isEncodingLinearPcm(audioFormat.encoding)) {
            throw new AudioProcessor.UnhandledAudioFormatException(audioFormat);
        }
        int length = immutableIntArray.length();
        boolean z = audioFormat.channelCount != length;
        int i = 0;
        while (i < length) {
            int i2 = immutableIntArray.get(i);
            if (i2 >= audioFormat.channelCount) {
                throw new AudioProcessor.UnhandledAudioFormatException("Channel map (" + immutableIntArray + ") trying to access non-existent input channel.", audioFormat);
            }
            z |= i2 != i;
            i++;
        }
        if (z) {
            return new AudioProcessor.AudioFormat(audioFormat.sampleRate, length, audioFormat.encoding);
        }
        return AudioProcessor.AudioFormat.NOT_SET;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0085  */
    /* JADX WARN: Code duplicated, block: B:34:0x008d  */
    /* JADX WARN: Code duplicated, block: B:35:0x0095  */
    /* JADX WARN: Code duplicated, block: B:37:0x00a5  */
    @Override // androidx.media3.common.audio.AudioProcessor
    public void queueInput(ByteBuffer byteBuffer) {
        ImmutableIntArray immutableIntArray = (ImmutableIntArray) Preconditions.checkNotNull(this.outputChannels);
        int iPosition = byteBuffer.position();
        int iLimit = byteBuffer.limit();
        ByteBuffer byteBufferReplaceOutputBuffer = replaceOutputBuffer(((iLimit - iPosition) / this.inputAudioFormat.bytesPerFrame) * this.outputAudioFormat.bytesPerFrame);
        while (iPosition < iLimit) {
            for (int i = 0; i < immutableIntArray.length(); i++) {
                int byteDepth = (Util.getByteDepth(this.inputAudioFormat.encoding) * immutableIntArray.get(i)) + iPosition;
                int i2 = this.inputAudioFormat.encoding;
                if (i2 == 2) {
                    byteBufferReplaceOutputBuffer.putShort(byteBuffer.getShort(byteDepth));
                } else if (i2 == 3) {
                    byteBufferReplaceOutputBuffer.put(byteBuffer.get(byteDepth));
                } else if (i2 == 4) {
                    byteBufferReplaceOutputBuffer.putFloat(byteBuffer.getFloat(byteDepth));
                } else if (i2 == 21) {
                    Util.putInt24(byteBufferReplaceOutputBuffer, Util.getInt24(byteBuffer, byteDepth));
                } else if (i2 == 22) {
                    byteBufferReplaceOutputBuffer.putInt(byteBuffer.getInt(byteDepth));
                } else if (i2 == 268435456) {
                    byteBufferReplaceOutputBuffer.putShort(byteBuffer.getShort(byteDepth));
                } else if (i2 == 1342177280) {
                    Util.putInt24(byteBufferReplaceOutputBuffer, Util.getInt24(byteBuffer, byteDepth));
                } else if (i2 == 1610612736) {
                    byteBufferReplaceOutputBuffer.putInt(byteBuffer.getInt(byteDepth));
                } else {
                    if (i2 != 1879048192) {
                        if (i2 == 1895825408) {
                            byteBufferReplaceOutputBuffer.putFloat(byteBuffer.getFloat(byteDepth));
                        } else if (i2 != 1912602624) {
                            throw new IllegalStateException("Unexpected encoding: " + this.inputAudioFormat.encoding);
                        }
                    }
                    byteBufferReplaceOutputBuffer.putDouble(byteBuffer.getDouble(byteDepth));
                }
            }
            iPosition += this.inputAudioFormat.bytesPerFrame;
        }
        byteBuffer.position(iLimit);
        byteBufferReplaceOutputBuffer.flip();
    }

    @Override // androidx.media3.common.audio.BaseAudioProcessor
    protected void onFlush(AudioProcessor.StreamMetadata streamMetadata) {
        this.outputChannels = this.pendingOutputChannels;
    }

    @Override // androidx.media3.common.audio.BaseAudioProcessor
    protected void onReset() {
        this.outputChannels = null;
        this.pendingOutputChannels = null;
    }
}

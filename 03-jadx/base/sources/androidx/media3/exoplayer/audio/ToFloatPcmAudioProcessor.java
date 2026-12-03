package androidx.media3.exoplayer.audio;

import androidx.media3.common.audio.AudioProcessor;
import androidx.media3.common.audio.BaseAudioProcessor;
import androidx.media3.common.util.Util;
import com.google.common.primitives.Ints;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes6.dex */
public final class ToFloatPcmAudioProcessor extends BaseAudioProcessor {
    private static final double PCM_32_BIT_INT_TO_PCM_32_BIT_FLOAT_FACTOR = 4.656612875245797E-10d;

    @Override // androidx.media3.common.audio.BaseAudioProcessor
    public AudioProcessor.AudioFormat onConfigure(AudioProcessor.AudioFormat audioFormat) throws AudioProcessor.UnhandledAudioFormatException {
        int i = audioFormat.encoding;
        if (!Util.isEncodingLinearPcm(i)) {
            throw new AudioProcessor.UnhandledAudioFormatException(audioFormat);
        }
        if (i != 4) {
            return new AudioProcessor.AudioFormat(audioFormat.sampleRate, audioFormat.channelCount, 4);
        }
        return AudioProcessor.AudioFormat.NOT_SET;
    }

    @Override // androidx.media3.common.audio.AudioProcessor
    public void queueInput(ByteBuffer byteBuffer) {
        ByteBuffer byteBufferReplaceOutputBuffer;
        int iPosition = byteBuffer.position();
        int iLimit = byteBuffer.limit();
        int i = iLimit - iPosition;
        int i2 = this.inputAudioFormat.encoding;
        if (i2 == 2) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer(i * 2);
            while (iPosition < iLimit) {
                writePcm32BitFloat(byteBuffer.getShort(iPosition) << 16, byteBufferReplaceOutputBuffer);
                iPosition += 2;
            }
        } else if (i2 == 3) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer(i * 4);
            while (iPosition < iLimit) {
                writePcm32BitFloat(((byteBuffer.get(iPosition) & 255) - 128) << 24, byteBufferReplaceOutputBuffer);
                iPosition++;
            }
        } else if (i2 == 21) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer((i / 3) * 4);
            while (iPosition < iLimit) {
                writePcm32BitFloat(Ints.fromBytes(byteBuffer.get(iPosition + 2), byteBuffer.get(iPosition + 1), byteBuffer.get(iPosition), (byte) 0), byteBufferReplaceOutputBuffer);
                iPosition += 3;
            }
        } else if (i2 == 22) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer(i);
            while (iPosition < iLimit) {
                writePcm32BitFloat(byteBuffer.getInt(iPosition), byteBufferReplaceOutputBuffer);
                iPosition += 4;
            }
        } else if (i2 == 268435456) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer(i * 2);
            while (iPosition < iLimit) {
                writePcm32BitFloat(Short.reverseBytes(byteBuffer.getShort(iPosition)) << 16, byteBufferReplaceOutputBuffer);
                iPosition += 2;
            }
        } else if (i2 == 1342177280) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer((i / 3) * 4);
            while (iPosition < iLimit) {
                writePcm32BitFloat(Ints.fromBytes(byteBuffer.get(iPosition), byteBuffer.get(iPosition + 1), byteBuffer.get(iPosition + 2), (byte) 0), byteBufferReplaceOutputBuffer);
                iPosition += 3;
            }
        } else if (i2 == 1610612736) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer(i);
            while (iPosition < iLimit) {
                writePcm32BitFloat(Integer.reverseBytes(byteBuffer.getInt(iPosition)), byteBufferReplaceOutputBuffer);
                iPosition += 4;
            }
        } else if (i2 == 1879048192) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer(i / 2);
            while (iPosition < iLimit) {
                byteBufferReplaceOutputBuffer.putFloat((float) byteBuffer.getDouble(iPosition));
                iPosition += 8;
            }
        } else if (i2 == 1895825408) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer(i);
            while (iPosition < iLimit) {
                byteBufferReplaceOutputBuffer.putFloat(Float.intBitsToFloat(Integer.reverseBytes(byteBuffer.getInt(iPosition))));
                iPosition += 4;
            }
        } else if (i2 == 1912602624) {
            byteBufferReplaceOutputBuffer = replaceOutputBuffer(i / 2);
            while (iPosition < iLimit) {
                byteBufferReplaceOutputBuffer.putFloat((float) Double.longBitsToDouble(Long.reverseBytes(byteBuffer.getLong(iPosition))));
                iPosition += 8;
            }
        } else {
            throw new IllegalStateException();
        }
        byteBuffer.position(byteBuffer.limit());
        byteBufferReplaceOutputBuffer.flip();
    }

    private static void writePcm32BitFloat(int i, ByteBuffer byteBuffer) {
        float f = (float) (((double) i) * PCM_32_BIT_INT_TO_PCM_32_BIT_FLOAT_FACTOR);
        byteBuffer.putInt(Float.isNaN(f) ? 0 : Float.floatToIntBits(f));
    }
}

package androidx.media3.extractor;

import androidx.media3.common.ColorInfo;
import androidx.media3.common.ParserException;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.ParsableBitArray;
import androidx.media3.common.util.Util;
import com.google.android.material.timepicker.TimeModel;

/* JADX INFO: loaded from: classes6.dex */
public final class Av1Config {
    private static final String TAG = "Av1Config";
    public final int bitdepth;
    public final String codecs;
    public final int colorRange;
    public final int colorSpace;
    public final int colorTransfer;

    public static Av1Config parse(byte[] bArr) throws ParserException {
        try {
            ParsableBitArray parsableBitArray = new ParsableBitArray(bArr);
            parsableBitArray.skipBit();
            int bits = parsableBitArray.readBits(7);
            if (bits != 1) {
                Log.w(TAG, "Unsupported av1C version: " + bits);
                return null;
            }
            int bits2 = parsableBitArray.readBits(3);
            int bits3 = parsableBitArray.readBits(5);
            boolean bit = parsableBitArray.readBit();
            int i = parsableBitArray.readBit() ? parsableBitArray.readBit() ? 12 : 10 : 8;
            parsableBitArray.skipBits(13);
            String strBuildCodecString = buildCodecString(bits2, bits3, bit, i);
            if (parsableBitArray.bitsLeft() <= 0) {
                return new Av1Config(i, strBuildCodecString);
            }
            parsableBitArray.skipBit();
            int bits4 = parsableBitArray.readBits(4);
            if (bits4 != 1) {
                Log.i(TAG, "Unsupported obu_type: " + bits4);
                return new Av1Config(i, strBuildCodecString);
            }
            if (parsableBitArray.readBit()) {
                Log.i(TAG, "Unsupported obu_extension_flag");
                return new Av1Config(i, strBuildCodecString);
            }
            boolean bit2 = parsableBitArray.readBit();
            parsableBitArray.skipBit();
            if (bit2 && parsableBitArray.readBits(8) > 127) {
                Log.i(TAG, "Excessive obu_size");
                return new Av1Config(i, strBuildCodecString);
            }
            int bits5 = parsableBitArray.readBits(3);
            parsableBitArray.skipBit();
            if (parsableBitArray.readBit()) {
                Log.i(TAG, "Unsupported reduced_still_picture_header");
                return new Av1Config(i, strBuildCodecString);
            }
            if (parsableBitArray.readBit()) {
                Log.i(TAG, "Unsupported timing_info_present_flag");
                return new Av1Config(i, strBuildCodecString);
            }
            if (parsableBitArray.readBit()) {
                Log.i(TAG, "Unsupported initial_display_delay_present_flag");
                return new Av1Config(i, strBuildCodecString);
            }
            int bits6 = parsableBitArray.readBits(5);
            boolean z = false;
            for (int i2 = 0; i2 <= bits6; i2++) {
                parsableBitArray.skipBits(12);
                if (parsableBitArray.readBits(5) > 7) {
                    parsableBitArray.skipBit();
                }
            }
            int bits7 = parsableBitArray.readBits(4);
            int bits8 = parsableBitArray.readBits(4);
            parsableBitArray.skipBits(bits7 + 1);
            parsableBitArray.skipBits(bits8 + 1);
            if (parsableBitArray.readBit()) {
                parsableBitArray.skipBits(7);
            }
            parsableBitArray.skipBits(7);
            boolean bit3 = parsableBitArray.readBit();
            if (bit3) {
                parsableBitArray.skipBits(2);
            }
            if ((parsableBitArray.readBit() ? 2 : parsableBitArray.readBits(1)) > 0 && !parsableBitArray.readBit()) {
                parsableBitArray.skipBits(1);
            }
            if (bit3) {
                parsableBitArray.skipBits(3);
            }
            parsableBitArray.skipBits(3);
            boolean bit4 = parsableBitArray.readBit();
            if (bits5 == 2 && bit4) {
                parsableBitArray.skipBit();
            }
            if (bits5 != 1 && parsableBitArray.readBit()) {
                z = true;
            }
            if (!parsableBitArray.readBit()) {
                return new Av1Config(i, strBuildCodecString);
            }
            int bits9 = parsableBitArray.readBits(8);
            int bits10 = parsableBitArray.readBits(8);
            return new Av1Config(i, strBuildCodecString, ColorInfo.isoColorPrimariesToColorSpace(bits9), ((z || bits9 != 1 || bits10 != 13 || parsableBitArray.readBits(8) != 0) ? parsableBitArray.readBits(1) : 1) == 1 ? 1 : 2, ColorInfo.isoTransferCharacteristicsToColorTransfer(bits10));
        } catch (RuntimeException e) {
            throw ParserException.createForMalformedContainer("Error parsing AV1 config", e);
        }
    }

    private static String buildCodecString(int i, int i2, boolean z, int i3) {
        StringBuilder sb = new StringBuilder("av01.");
        sb.append(i);
        sb.append(".");
        sb.append(Util.formatInvariant(TimeModel.ZERO_LEADING_NUMBER_FORMAT, Integer.valueOf(i2)));
        sb.append(z ? "H" : "M");
        sb.append(".");
        sb.append(Util.formatInvariant(TimeModel.ZERO_LEADING_NUMBER_FORMAT, Integer.valueOf(i3)));
        return sb.toString();
    }

    private Av1Config(int i, String str) {
        this(i, str, -1, -1, -1);
    }

    private Av1Config(int i, String str, int i2, int i3, int i4) {
        this.bitdepth = i;
        this.codecs = str;
        this.colorSpace = i2;
        this.colorRange = i3;
        this.colorTransfer = i4;
    }
}

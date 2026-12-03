package androidx.media3.extractor;

import android.util.Base64;
import androidx.media3.common.Metadata;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.ParsableByteArray;
import androidx.media3.common.util.Util;
import androidx.media3.extractor.metadata.flac.PictureFrame;
import androidx.media3.extractor.metadata.vorbis.VorbisComment;
import com.google.common.collect.ImmutableList;
import com.google.common.primitives.ImmutableIntArray;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes6.dex */
public final class VorbisUtil {
    private static final String TAG = "VorbisUtil";
    private static final ImmutableIntArray VORBIS_MAPPING_3 = ImmutableIntArray.of(0, 2, 1);
    private static final ImmutableIntArray VORBIS_MAPPING_5 = ImmutableIntArray.of(0, 2, 1, 3, 4);
    private static final ImmutableIntArray VORBIS_MAPPING_6 = ImmutableIntArray.of(0, 2, 1, 5, 3, 4);
    private static final ImmutableIntArray VORBIS_MAPPING_7 = ImmutableIntArray.of(0, 2, 1, 6, 5, 3, 4);
    private static final ImmutableIntArray VORBIS_MAPPING_8 = ImmutableIntArray.of(0, 2, 1, 7, 5, 6, 3, 4);

    public static ImmutableIntArray getVorbisToAndroidChannelLayoutMapping(int i) {
        if (i == 3) {
            return VORBIS_MAPPING_3;
        }
        if (i == 5) {
            return VORBIS_MAPPING_5;
        }
        if (i == 6) {
            return VORBIS_MAPPING_6;
        }
        if (i == 7) {
            return VORBIS_MAPPING_7;
        }
        if (i != 8) {
            return null;
        }
        return VORBIS_MAPPING_8;
    }

    public static ImmutableList<byte[]> parseVorbisCsdFromEsdsInitializationData(byte[] bArr) {
        ParsableByteArray parsableByteArray = new ParsableByteArray(bArr);
        parsableByteArray.skipBytes(1);
        int i = 0;
        while (parsableByteArray.bytesLeft() > 0 && parsableByteArray.peekUnsignedByte() == 255) {
            i += 255;
            parsableByteArray.skipBytes(1);
        }
        int unsignedByte = i + parsableByteArray.readUnsignedByte();
        int i2 = 0;
        while (parsableByteArray.bytesLeft() > 0 && parsableByteArray.peekUnsignedByte() == 255) {
            i2 += 255;
            parsableByteArray.skipBytes(1);
        }
        int unsignedByte2 = i2 + parsableByteArray.readUnsignedByte();
        byte[] bArr2 = new byte[unsignedByte];
        int position = parsableByteArray.getPosition();
        System.arraycopy(bArr, position, bArr2, 0, unsignedByte);
        int i3 = position + unsignedByte + unsignedByte2;
        int length = bArr.length - i3;
        byte[] bArr3 = new byte[length];
        System.arraycopy(bArr, i3, bArr3, 0, length);
        return ImmutableList.of(bArr2, bArr3);
    }

    public static Metadata parseVorbisComments(List<String> list) {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < list.size(); i++) {
            String str = list.get(i);
            String[] strArrSplitAtFirst = Util.splitAtFirst(str, "=");
            if (strArrSplitAtFirst.length != 2) {
                Log.w(TAG, "Failed to parse Vorbis comment: " + str);
            } else if (strArrSplitAtFirst[0].equals("METADATA_BLOCK_PICTURE")) {
                try {
                    arrayList.add(PictureFrame.fromPictureBlock(new ParsableByteArray(Base64.decode(strArrSplitAtFirst[1], 0))));
                } catch (RuntimeException e) {
                    Log.w(TAG, "Failed to parse vorbis picture", e);
                }
            } else {
                arrayList.add(new VorbisComment(strArrSplitAtFirst[0], strArrSplitAtFirst[1]));
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return new Metadata(arrayList);
    }

    private VorbisUtil() {
    }
}

package androidx.media3.extractor.mp4;

import androidx.media3.common.Format;
import androidx.media3.common.Metadata;
import androidx.media3.common.MimeTypes;
import androidx.media3.common.util.Log;
import androidx.media3.common.util.ParsableByteArray;
import androidx.media3.container.MdtaMetadataEntry;
import androidx.media3.container.Mp4Box;
import androidx.media3.extractor.GaplessInfoHolder;
import androidx.media3.extractor.metadata.id3.ApicFrame;
import androidx.media3.extractor.metadata.id3.CommentFrame;
import androidx.media3.extractor.metadata.id3.Id3Frame;
import androidx.media3.extractor.metadata.id3.Id3Util;
import androidx.media3.extractor.metadata.id3.InternalFrame;
import androidx.media3.extractor.metadata.id3.TextInformationFrame;
import com.google.common.collect.ImmutableList;
import com.google.common.collect.UnmodifiableIterator;

/* JADX INFO: loaded from: classes6.dex */
final class MetadataUtil {
    private static final int PICTURE_TYPE_FRONT_COVER = 3;
    private static final int SHORT_TYPE_ALBUM = 6384738;
    private static final int SHORT_TYPE_ARTIST = 4280916;
    private static final int SHORT_TYPE_COMMENT = 6516084;
    private static final int SHORT_TYPE_COMPOSER_1 = 6516589;
    private static final int SHORT_TYPE_COMPOSER_2 = 7828084;
    private static final int SHORT_TYPE_ENCODER = 7630703;
    private static final int SHORT_TYPE_GENRE = 6776174;
    private static final int SHORT_TYPE_LYRICS = 7108978;
    private static final int SHORT_TYPE_MOVEMENT_INDEX = 7173737;
    private static final int SHORT_TYPE_MOVEMENT_NAME = 7173742;
    private static final int SHORT_TYPE_NAME_1 = 7233901;
    private static final int SHORT_TYPE_NAME_2 = 7631467;
    private static final int SHORT_TYPE_YEAR = 6578553;
    private static final String TAG = "MetadataUtil";
    private static final int TYPE_ALBUM_ARTIST = 1631670868;
    private static final int TYPE_COMPILATION = 1668311404;
    private static final int TYPE_COVER_ART = 1668249202;
    private static final int TYPE_DISK_NUMBER = 1684632427;
    private static final int TYPE_GAPLESS_ALBUM = 1885823344;
    private static final int TYPE_GENRE = 1735291493;
    private static final int TYPE_GROUPING = 6779504;
    private static final int TYPE_INTERNAL = 757935405;
    private static final int TYPE_RATING = 1920233063;
    private static final int TYPE_SORT_ALBUM = 1936679276;
    private static final int TYPE_SORT_ALBUM_ARTIST = 1936679265;
    private static final int TYPE_SORT_ARTIST = 1936679282;
    private static final int TYPE_SORT_COMPOSER = 1936679791;
    private static final int TYPE_SORT_TRACK_NAME = 1936682605;
    private static final int TYPE_TEMPO = 1953329263;
    private static final int TYPE_TOP_BYTE_COPYRIGHT = 169;
    private static final int TYPE_TOP_BYTE_REPLACEMENT = 253;
    private static final int TYPE_TRACK_NUMBER = 1953655662;
    private static final int TYPE_TV_SHOW = 1953919848;
    private static final int TYPE_TV_SORT_SHOW = 1936683886;

    private MetadataUtil() {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void setFormatMetadata(int i, Metadata metadata, Format.Builder builder, Metadata metadata2, Metadata... metadataArr) {
        if (metadata2 == null) {
            metadata2 = new Metadata(new Metadata.Entry[0]);
        }
        if (metadata != null) {
            UnmodifiableIterator it = metadata.getEntriesOfType(MdtaMetadataEntry.class).iterator();
            while (it.hasNext()) {
                MdtaMetadataEntry mdtaMetadataEntry = (MdtaMetadataEntry) it.next();
                if (!mdtaMetadataEntry.key.equals(MdtaMetadataEntry.KEY_ANDROID_CAPTURE_FPS) || i == 2) {
                    metadata2 = metadata2.copyWithAppendedEntries(mdtaMetadataEntry);
                }
            }
        }
        for (Metadata metadata3 : metadataArr) {
            metadata2 = metadata2.copyWithAppendedEntriesFrom(metadata3);
        }
        if (metadata2.length() > 0) {
            builder.setMetadata(metadata2);
        }
    }

    public static void setFormatGaplessInfo(int i, GaplessInfoHolder gaplessInfoHolder, Format.Builder builder) {
        if (i == 1 && gaplessInfoHolder.hasGaplessInfo()) {
            builder.setEncoderDelay(gaplessInfoHolder.encoderDelay).setEncoderPadding(gaplessInfoHolder.encoderPadding);
        }
    }

    public static Metadata.Entry parseIlstElement(ParsableByteArray parsableByteArray, boolean z) {
        int position = parsableByteArray.getPosition();
        int i = parsableByteArray.readInt();
        if (i < 8) {
            Log.w(TAG, "Skipped empty metadata entry");
            return null;
        }
        int i2 = position + i;
        int i3 = parsableByteArray.readInt();
        int i4 = (i3 >> 24) & 255;
        try {
            if (i2 - parsableByteArray.getPosition() < 8) {
                Log.w(TAG, "Skipped empty metadata entry: " + Mp4Box.getBoxTypeString(i3));
                return null;
            }
            if (i4 == TYPE_TOP_BYTE_COPYRIGHT || i4 == TYPE_TOP_BYTE_REPLACEMENT) {
                int i5 = 16777215 & i3;
                if (i5 == SHORT_TYPE_COMMENT) {
                    return parseCommentAttribute(i3, parsableByteArray);
                }
                if (i5 == SHORT_TYPE_NAME_1 || i5 == SHORT_TYPE_NAME_2) {
                    return parseTextAttribute(i3, "TIT2", parsableByteArray);
                }
                if (i5 == SHORT_TYPE_COMPOSER_1 || i5 == SHORT_TYPE_COMPOSER_2) {
                    return parseTextAttribute(i3, "TCOM", parsableByteArray);
                }
                if (i5 == SHORT_TYPE_YEAR) {
                    return parseTextAttribute(i3, "TDRC", parsableByteArray);
                }
                if (i5 == SHORT_TYPE_ARTIST) {
                    return parseTextAttribute(i3, "TPE1", parsableByteArray);
                }
                if (i5 == SHORT_TYPE_ENCODER) {
                    return parseTextAttribute(i3, "TSSE", parsableByteArray);
                }
                if (i5 == SHORT_TYPE_ALBUM) {
                    return parseTextAttribute(i3, "TALB", parsableByteArray);
                }
                if (i5 == SHORT_TYPE_LYRICS) {
                    return parseTextAttribute(i3, "USLT", parsableByteArray);
                }
                if (i5 == SHORT_TYPE_GENRE) {
                    return parseTextAttribute(i3, "TCON", parsableByteArray);
                }
                if (i5 == TYPE_GROUPING) {
                    return parseTextAttribute(i3, "TIT1", parsableByteArray);
                }
                if (i5 == SHORT_TYPE_MOVEMENT_NAME) {
                    return parseTextAttribute(i3, "MVNM", parsableByteArray);
                }
                if (i5 == SHORT_TYPE_MOVEMENT_INDEX) {
                    return parseIntegerAttribute(i3, "MVIN", parsableByteArray, true, false);
                }
            } else {
                if (i3 == TYPE_GENRE) {
                    return parseStandardGenreAttribute(parsableByteArray);
                }
                if (i3 == TYPE_DISK_NUMBER) {
                    return parseIndexAndCountAttribute(i3, "TPOS", parsableByteArray);
                }
                if (i3 == TYPE_TRACK_NUMBER) {
                    return parseIndexAndCountAttribute(i3, "TRCK", parsableByteArray);
                }
                if (i3 == TYPE_TEMPO) {
                    return parseIntegerAttribute(i3, "TBPM", parsableByteArray, true, false);
                }
                if (i3 == TYPE_COMPILATION) {
                    return parseIntegerAttribute(i3, "TCMP", parsableByteArray, true, true);
                }
                if (i3 == TYPE_COVER_ART) {
                    return z ? null : parseCoverArt(parsableByteArray);
                }
                if (i3 == TYPE_ALBUM_ARTIST) {
                    return parseTextAttribute(i3, "TPE2", parsableByteArray);
                }
                if (i3 == TYPE_SORT_TRACK_NAME) {
                    return parseTextAttribute(i3, "TSOT", parsableByteArray);
                }
                if (i3 == TYPE_SORT_ALBUM) {
                    return parseTextAttribute(i3, "TSOA", parsableByteArray);
                }
                if (i3 == TYPE_SORT_ARTIST) {
                    return parseTextAttribute(i3, "TSOP", parsableByteArray);
                }
                if (i3 == TYPE_SORT_ALBUM_ARTIST) {
                    return parseTextAttribute(i3, "TSO2", parsableByteArray);
                }
                if (i3 == TYPE_SORT_COMPOSER) {
                    return parseTextAttribute(i3, "TSOC", parsableByteArray);
                }
                if (i3 == TYPE_RATING) {
                    return parseIntegerAttribute(i3, "ITUNESADVISORY", parsableByteArray, false, false);
                }
                if (i3 == TYPE_GAPLESS_ALBUM) {
                    return parseIntegerAttribute(i3, "ITUNESGAPLESS", parsableByteArray, false, true);
                }
                if (i3 == TYPE_TV_SORT_SHOW) {
                    return parseTextAttribute(i3, "TVSHOWSORT", parsableByteArray);
                }
                if (i3 == TYPE_TV_SHOW) {
                    return parseTextAttribute(i3, "TVSHOW", parsableByteArray);
                }
                if (i3 == TYPE_INTERNAL) {
                    return parseInternalAttribute(parsableByteArray, i2);
                }
            }
            Log.d(TAG, "Skipped unknown metadata entry: " + Mp4Box.getBoxTypeString(i3));
            return null;
        } finally {
            parsableByteArray.setPosition(i2);
        }
    }

    public static MdtaMetadataEntry parseMdtaMetadataEntryFromIlst(ParsableByteArray parsableByteArray, int i, String str) {
        while (true) {
            int position = parsableByteArray.getPosition();
            if (position >= i) {
                return null;
            }
            int i2 = parsableByteArray.readInt();
            if (parsableByteArray.readInt() == 1684108385) {
                int i3 = parsableByteArray.readInt();
                int i4 = parsableByteArray.readInt();
                int i5 = i2 - 16;
                byte[] bArr = new byte[i5];
                parsableByteArray.readBytes(bArr, 0, i5);
                try {
                    return new MdtaMetadataEntry(str, bArr, i4, i3);
                } catch (Exception unused) {
                    Log.w(TAG, "Failed to parse metadata entry with key: " + str);
                    return null;
                }
            }
            parsableByteArray.setPosition(position + i2);
        }
    }

    @Deprecated
    public static MdtaMetadataEntry findMdtaMetadataEntryWithKey(Metadata metadata, String str) {
        for (int i = 0; i < metadata.length(); i++) {
            Metadata.Entry entry = metadata.get(i);
            if (entry instanceof MdtaMetadataEntry) {
                MdtaMetadataEntry mdtaMetadataEntry = (MdtaMetadataEntry) entry;
                if (mdtaMetadataEntry.key.equals(str)) {
                    return mdtaMetadataEntry;
                }
            }
        }
        return null;
    }

    private static TextInformationFrame parseTextAttribute(int i, String str, ParsableByteArray parsableByteArray) {
        int i2 = parsableByteArray.readInt();
        if (parsableByteArray.readInt() == 1684108385) {
            parsableByteArray.skipBytes(8);
            return new TextInformationFrame(str, (String) null, ImmutableList.of(parsableByteArray.readNullTerminatedString(i2 - 16)));
        }
        Log.w(TAG, "Failed to parse text attribute: " + Mp4Box.getBoxTypeString(i));
        return null;
    }

    private static CommentFrame parseCommentAttribute(int i, ParsableByteArray parsableByteArray) {
        int i2 = parsableByteArray.readInt();
        if (parsableByteArray.readInt() == 1684108385) {
            parsableByteArray.skipBytes(8);
            String nullTerminatedString = parsableByteArray.readNullTerminatedString(i2 - 16);
            return new CommentFrame("und", nullTerminatedString, nullTerminatedString);
        }
        Log.w(TAG, "Failed to parse comment attribute: " + Mp4Box.getBoxTypeString(i));
        return null;
    }

    private static Id3Frame parseIntegerAttribute(int i, String str, ParsableByteArray parsableByteArray, boolean z, boolean z2) {
        int integerAttribute = parseIntegerAttribute(parsableByteArray);
        if (z2) {
            integerAttribute = Math.min(1, integerAttribute);
        }
        if (integerAttribute >= 0) {
            if (z) {
                return new TextInformationFrame(str, (String) null, ImmutableList.of(Integer.toString(integerAttribute)));
            }
            return new CommentFrame("und", str, Integer.toString(integerAttribute));
        }
        Log.w(TAG, "Failed to parse uint8 attribute: " + Mp4Box.getBoxTypeString(i));
        return null;
    }

    private static int parseIntegerAttribute(ParsableByteArray parsableByteArray) {
        int i = parsableByteArray.readInt();
        if (parsableByteArray.readInt() == 1684108385) {
            parsableByteArray.skipBytes(8);
            int i2 = i - 16;
            if (i2 == 1) {
                return parsableByteArray.readUnsignedByte();
            }
            if (i2 == 2) {
                return parsableByteArray.readUnsignedShort();
            }
            if (i2 == 3) {
                return parsableByteArray.readUnsignedInt24();
            }
            if (i2 == 4 && (parsableByteArray.peekUnsignedByte() & 128) == 0) {
                return parsableByteArray.readUnsignedIntToInt();
            }
        }
        Log.w(TAG, "Failed to parse data atom to int");
        return -1;
    }

    private static TextInformationFrame parseIndexAndCountAttribute(int i, String str, ParsableByteArray parsableByteArray) {
        int i2 = parsableByteArray.readInt();
        if (parsableByteArray.readInt() == 1684108385 && i2 >= 22) {
            parsableByteArray.skipBytes(10);
            int unsignedShort = parsableByteArray.readUnsignedShort();
            if (unsignedShort > 0) {
                String str2 = "" + unsignedShort;
                int unsignedShort2 = parsableByteArray.readUnsignedShort();
                if (unsignedShort2 > 0) {
                    str2 = str2 + "/" + unsignedShort2;
                }
                return new TextInformationFrame(str, (String) null, ImmutableList.of(str2));
            }
        }
        Log.w(TAG, "Failed to parse index/count attribute: " + Mp4Box.getBoxTypeString(i));
        return null;
    }

    private static TextInformationFrame parseStandardGenreAttribute(ParsableByteArray parsableByteArray) {
        String strResolveV1Genre = Id3Util.resolveV1Genre(parseIntegerAttribute(parsableByteArray) - 1);
        if (strResolveV1Genre != null) {
            return new TextInformationFrame("TCON", (String) null, ImmutableList.of(strResolveV1Genre));
        }
        Log.w(TAG, "Failed to parse standard genre code");
        return null;
    }

    private static ApicFrame parseCoverArt(ParsableByteArray parsableByteArray) {
        String str;
        int i = parsableByteArray.readInt();
        if (parsableByteArray.readInt() != 1684108385) {
            Log.w(TAG, "Failed to parse cover art attribute");
            return null;
        }
        int fullBoxFlags = BoxParser.parseFullBoxFlags(parsableByteArray.readInt());
        if (fullBoxFlags == 13) {
            str = MimeTypes.IMAGE_JPEG;
        } else {
            str = fullBoxFlags == 14 ? MimeTypes.IMAGE_PNG : null;
        }
        if (str == null) {
            Log.w(TAG, "Unrecognized cover art flags: " + fullBoxFlags);
            return null;
        }
        parsableByteArray.skipBytes(4);
        int i2 = i - 16;
        byte[] bArr = new byte[i2];
        parsableByteArray.readBytes(bArr, 0, i2);
        return new ApicFrame(str, null, 3, bArr);
    }

    private static Id3Frame parseInternalAttribute(ParsableByteArray parsableByteArray, int i) {
        String nullTerminatedString = null;
        String nullTerminatedString2 = null;
        int i2 = -1;
        int i3 = -1;
        while (parsableByteArray.getPosition() < i) {
            int position = parsableByteArray.getPosition();
            int i4 = parsableByteArray.readInt();
            int i5 = parsableByteArray.readInt();
            parsableByteArray.skipBytes(4);
            if (i5 == 1835360622) {
                nullTerminatedString = parsableByteArray.readNullTerminatedString(i4 - 12);
            } else if (i5 == 1851878757) {
                nullTerminatedString2 = parsableByteArray.readNullTerminatedString(i4 - 12);
            } else {
                if (i5 == 1684108385) {
                    i2 = position;
                    i3 = i4;
                }
                parsableByteArray.skipBytes(i4 - 12);
            }
        }
        if (nullTerminatedString == null || nullTerminatedString2 == null || i2 == -1) {
            return null;
        }
        parsableByteArray.setPosition(i2);
        parsableByteArray.skipBytes(16);
        return new InternalFrame(nullTerminatedString, nullTerminatedString2, parsableByteArray.readNullTerminatedString(i3 - 16));
    }
}

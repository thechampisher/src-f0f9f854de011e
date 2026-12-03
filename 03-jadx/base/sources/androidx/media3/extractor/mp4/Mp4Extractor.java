package androidx.media3.extractor.mp4;

import androidx.collection.SieveCacheKt;
import androidx.media3.common.DataReader;
import androidx.media3.common.Format;
import androidx.media3.common.Label;
import androidx.media3.common.Metadata;
import androidx.media3.common.MimeTypes;
import androidx.media3.common.ParserException;
import androidx.media3.common.util.CodecSpecificDataUtil;
import androidx.media3.common.util.ParsableByteArray;
import androidx.media3.common.util.Util;
import androidx.media3.container.MdtaMetadataEntry;
import androidx.media3.container.Mp4Box;
import androidx.media3.container.NalUnitUtil;
import androidx.media3.extractor.Ac4Util;
import androidx.media3.extractor.DtsUtil;
import androidx.media3.extractor.Extractor;
import androidx.media3.extractor.ExtractorInput;
import androidx.media3.extractor.ExtractorOutput;
import androidx.media3.extractor.ExtractorsFactory;
import androidx.media3.extractor.GaplessInfoHolder;
import androidx.media3.extractor.MpegAudioUtil;
import androidx.media3.extractor.PositionHolder;
import androidx.media3.extractor.SeekMap;
import androidx.media3.extractor.SeekPoint;
import androidx.media3.extractor.SniffFailure;
import androidx.media3.extractor.TrackAwareSeekMap;
import androidx.media3.extractor.TrackOutput;
import androidx.media3.extractor.TrueHdSampleRechunker;
import androidx.media3.extractor.metadata.Chapter;
import androidx.media3.extractor.metadata.ThumbnailMetadata;
import androidx.media3.extractor.text.SubtitleParser;
import androidx.media3.extractor.text.SubtitleTranscodingExtractorOutput;
import com.google.common.base.Function;
import com.google.common.base.Preconditions;
import com.google.common.base.Predicate;
import com.google.common.collect.ImmutableList;
import java.io.IOException;
import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Objects;

/* JADX INFO: loaded from: classes6.dex */
public final class Mp4Extractor implements Extractor {

    @Deprecated
    public static final ExtractorsFactory FACTORY = new ExtractorsFactory() { // from class: androidx.media3.extractor.mp4.Mp4Extractor$$ExternalSyntheticLambda5
        @Override // androidx.media3.extractor.ExtractorsFactory
        public final Extractor[] createExtractors() {
            return Mp4Extractor.lambda$static$1();
        }
    };
    private static final int FILE_TYPE_MP4 = 0;
    private static final int FILE_TYPE_QUICKTIME = 1;
    public static final int FLAG_DISABLE_ARTWORK_METADATA = 512;
    public static final int FLAG_DISABLE_HAGC_METADATA = 1024;
    public static final int FLAG_EMIT_RAW_SUBTITLE_DATA = 16;
    public static final int FLAG_MARK_FIRST_VIDEO_TRACK_WITH_MAIN_ROLE = 8;
    public static final int FLAG_OMIT_TRACK_SAMPLE_TABLE = 256;
    public static final int FLAG_READ_AUXILIARY_TRACKS = 64;
    public static final int FLAG_READ_SEF_DATA = 4;
    public static final int FLAG_READ_WITHIN_GOP_SAMPLE_DEPENDENCIES = 32;
    public static final int FLAG_READ_WITHIN_GOP_SAMPLE_DEPENDENCIES_H265 = 128;
    public static final int FLAG_WORKAROUND_IGNORE_EDIT_LISTS = 1;
    private static final long MAXIMUM_READ_AHEAD_BYTES_STREAM = 10485760;
    private static final long MAX_DURATION_US_TO_SCAN_FOR_THUMBNAIL = 10000000;
    private static final int MAX_SYNC_SAMPLES_TO_SCAN_FOR_THUMBNAIL = 20;
    private static final long RELOAD_MINIMUM_SEEK_DISTANCE = 262144;
    private static final int STATE_READING_ATOM_HEADER = 0;
    private static final int STATE_READING_ATOM_PAYLOAD = 1;
    private static final int STATE_READING_QUICKTIME_CHAPTERS = 4;
    private static final int STATE_READING_SAMPLE = 2;
    private static final int STATE_READING_SEF = 3;
    private long[][] accumulatedSampleSizes;
    private ParsableByteArray atomData;
    private final ParsableByteArray atomHeader;
    private int atomHeaderBytesRead;
    private long atomSize;
    private int atomType;
    private long axteAtomOffset;
    private int chapterSampleIndex;
    private final List<TrackSampleTable> chapterSampleTables;
    private int chapterTrackIndex;
    private final ArrayDeque<Mp4Box.ContainerBox> containerAtoms;
    private ExtractorOutput extractorOutput;
    private int fileType;
    private final int flags;
    private boolean isSampleDependedOn;
    private ImmutableList<SniffFailure> lastSniffFailures;
    private boolean moovAtomProcessed;
    private final ParsableByteArray nalPrefix;
    private final ParsableByteArray nalStartCode;
    private final boolean omitTrackSampleTable;
    private int parserState;
    private final List<Chapter> quickTimeChapters;
    private boolean readingAuxiliaryTracks;
    private int sampleBytesRead;
    private int sampleBytesWritten;
    private int sampleCurrentNalBytesRemaining;
    private long sampleOffsetForAuxiliaryTracks;
    private int sampleTrackIndex;
    private final ParsableByteArray scratch;
    private boolean seekToAxteAtom;
    private boolean seenFtypAtom;
    private final SefReader sefReader;
    private final List<Metadata.Entry> slowMotionMetadataEntries;
    private final SubtitleParser.Factory subtitleParserFactory;
    private Mp4Track[] tracks;

    @Target({ElementType.TYPE_USE})
    @Documented
    @Retention(RetentionPolicy.SOURCE)
    public @interface Flags {
    }

    private static int brandToFileType(int i) {
        return i != 1903435808 ? 0 : 1;
    }

    public static int codecsToParseWithinGopSampleDependenciesAsFlags(int i) {
        int i2 = (i & 1) != 0 ? 32 : 0;
        return (i & 2) != 0 ? i2 | 128 : i2;
    }

    private static boolean shouldParseContainerAtom(int i) {
        return i == 1836019574 || i == 1953653099 || i == 1835297121 || i == 1835626086 || i == 1937007212 || i == 1701082227 || i == 1835365473 || i == 1635284069 || i == 1953654118;
    }

    private static boolean shouldParseLeafAtom(int i) {
        return i == 1835296868 || i == 1836476516 || i == 1751411826 || i == 1937011556 || i == 1937011827 || i == 1937011571 || i == 1668576371 || i == 1701606260 || i == 1937011555 || i == 1937011578 || i == 1937013298 || i == 1937007471 || i == 1668232756 || i == 1953196132 || i == 1718909296 || i == 1969517665 || i == 1801812339 || i == 1768715124 || i == 1667785072;
    }

    @Override // androidx.media3.extractor.Extractor
    public void release() {
    }

    static /* synthetic */ Extractor[] lambda$newFactory$0(SubtitleParser.Factory factory) {
        return new Extractor[]{new Mp4Extractor(factory)};
    }

    public static ExtractorsFactory newFactory(final SubtitleParser.Factory factory) {
        return new ExtractorsFactory() { // from class: androidx.media3.extractor.mp4.Mp4Extractor$$ExternalSyntheticLambda1
            @Override // androidx.media3.extractor.ExtractorsFactory
            public final Extractor[] createExtractors() {
                return Mp4Extractor.lambda$newFactory$0(factory);
            }
        };
    }

    static /* synthetic */ Extractor[] lambda$static$1() {
        return new Extractor[]{new Mp4Extractor(SubtitleParser.Factory.UNSUPPORTED, 16)};
    }

    @Deprecated
    public Mp4Extractor() {
        this(SubtitleParser.Factory.UNSUPPORTED, 16);
    }

    public Mp4Extractor(SubtitleParser.Factory factory) {
        this(factory, 0);
    }

    @Deprecated
    public Mp4Extractor(int i) {
        this(SubtitleParser.Factory.UNSUPPORTED, i);
    }

    public Mp4Extractor(SubtitleParser.Factory factory, int i) {
        this.subtitleParserFactory = factory;
        this.flags = i;
        this.omitTrackSampleTable = (i & 256) != 0;
        this.lastSniffFailures = ImmutableList.of();
        this.parserState = (i & 4) != 0 ? 3 : 0;
        this.sefReader = new SefReader();
        this.slowMotionMetadataEntries = new ArrayList();
        this.atomHeader = new ParsableByteArray(16);
        this.containerAtoms = new ArrayDeque<>();
        this.nalStartCode = new ParsableByteArray(NalUnitUtil.NAL_START_CODE);
        this.nalPrefix = new ParsableByteArray(6);
        this.scratch = new ParsableByteArray();
        this.sampleTrackIndex = -1;
        this.extractorOutput = ExtractorOutput.PLACEHOLDER;
        this.tracks = new Mp4Track[0];
        this.chapterSampleTables = new ArrayList();
        this.quickTimeChapters = new ArrayList();
    }

    @Override // androidx.media3.extractor.Extractor
    public boolean sniff(ExtractorInput extractorInput) throws IOException {
        SniffFailure sniffFailureSniffUnfragmented = Sniffer.sniffUnfragmented(extractorInput);
        this.lastSniffFailures = sniffFailureSniffUnfragmented != null ? ImmutableList.of(sniffFailureSniffUnfragmented) : ImmutableList.of();
        return sniffFailureSniffUnfragmented == null;
    }

    @Override // androidx.media3.extractor.Extractor
    public ImmutableList<SniffFailure> getSniffFailureDetails() {
        return this.lastSniffFailures;
    }

    @Override // androidx.media3.extractor.Extractor
    public void init(ExtractorOutput extractorOutput) {
        if ((this.flags & 16) == 0) {
            extractorOutput = new SubtitleTranscodingExtractorOutput(extractorOutput, this.subtitleParserFactory);
        }
        this.extractorOutput = extractorOutput;
    }

    @Override // androidx.media3.extractor.Extractor
    public void seek(long j, long j2) {
        this.containerAtoms.clear();
        this.atomHeaderBytesRead = 0;
        this.sampleTrackIndex = -1;
        this.sampleBytesRead = 0;
        this.sampleBytesWritten = 0;
        this.sampleCurrentNalBytesRemaining = 0;
        this.isSampleDependedOn = false;
        this.moovAtomProcessed = false;
        this.chapterTrackIndex = 0;
        this.chapterSampleIndex = 0;
        this.chapterSampleTables.clear();
        this.quickTimeChapters.clear();
        if (j == 0) {
            if (this.parserState != 3) {
                enterReadingAtomHeaderState();
                return;
            } else {
                this.sefReader.reset();
                this.slowMotionMetadataEntries.clear();
                return;
            }
        }
        for (Mp4Track mp4Track : this.tracks) {
            updateSampleIndex(mp4Track, j2);
            if (mp4Track.trueHdSampleRechunker != null) {
                mp4Track.trueHdSampleRechunker.reset();
            }
        }
    }

    @Override // androidx.media3.extractor.Extractor
    public int read(ExtractorInput extractorInput, PositionHolder positionHolder) throws IOException {
        if (this.omitTrackSampleTable && this.moovAtomProcessed) {
            return -1;
        }
        while (true) {
            int i = this.parserState;
            if (i != 0) {
                if (i != 1) {
                    if (i == 2) {
                        return readSample(extractorInput, positionHolder);
                    }
                    if (i == 3) {
                        return readSefData(extractorInput, positionHolder);
                    }
                    if (i == 4) {
                        return readQuickTimeChapters(extractorInput, positionHolder);
                    }
                    throw new IllegalStateException();
                }
                if (readAtomPayload(extractorInput, positionHolder)) {
                    return 1;
                }
            } else if (!readAtomHeader(extractorInput)) {
                return -1;
            }
        }
    }

    public long[] getSampleTimestampsUs(int i) {
        Mp4Track[] mp4TrackArr = this.tracks;
        if (mp4TrackArr.length <= i) {
            return new long[0];
        }
        return mp4TrackArr[i].sampleTable.timestampsUs;
    }

    private void enterReadingAtomHeaderState() {
        this.parserState = 0;
        this.atomHeaderBytesRead = 0;
    }

    private boolean readAtomHeader(ExtractorInput extractorInput) throws IOException {
        Mp4Box.ContainerBox containerBoxPeek;
        if (this.atomHeaderBytesRead == 0) {
            if (!extractorInput.readFully(this.atomHeader.getData(), 0, 8, true)) {
                return false;
            }
            this.atomHeaderBytesRead = 8;
            this.atomHeader.setPosition(0);
            this.atomSize = this.atomHeader.readUnsignedInt();
            this.atomType = this.atomHeader.readInt();
        }
        long j = this.atomSize;
        if (j == 1) {
            extractorInput.readFully(this.atomHeader.getData(), 8, 8);
            this.atomHeaderBytesRead += 8;
            this.atomSize = this.atomHeader.readUnsignedLongToLong();
        } else if (j == 0) {
            long length = extractorInput.getLength();
            if (length == -1 && (containerBoxPeek = this.containerAtoms.peek()) != null) {
                length = containerBoxPeek.endPosition;
            }
            if (length != -1) {
                this.atomSize = (length - extractorInput.getPosition()) + ((long) this.atomHeaderBytesRead);
            }
        }
        long j2 = this.atomSize;
        int i = this.atomHeaderBytesRead;
        if (j2 < i) {
            if (this.atomType == 1718773093 && i == 8) {
                this.atomSize = i;
            } else {
                throw ParserException.createForUnsupportedContainerFeature("Atom size less than header length (unsupported).");
            }
        }
        if (shouldParseContainerAtom(this.atomType)) {
            long position = extractorInput.getPosition();
            long j3 = this.atomSize;
            int i2 = this.atomHeaderBytesRead;
            long j4 = (position + j3) - ((long) i2);
            if (j3 != i2 && this.atomType == 1835365473) {
                maybeSkipRemainingMetaAtomHeaderBytes(extractorInput);
            }
            this.containerAtoms.push(new Mp4Box.ContainerBox(this.atomType, j4));
            if (this.atomSize == this.atomHeaderBytesRead) {
                processAtomEnded(j4);
            } else {
                enterReadingAtomHeaderState();
            }
        } else if (shouldParseLeafAtom(this.atomType)) {
            Preconditions.checkState(this.atomHeaderBytesRead == 8);
            Preconditions.checkState(this.atomSize <= SieveCacheKt.NodeLinkMask);
            ParsableByteArray parsableByteArray = new ParsableByteArray((int) this.atomSize);
            System.arraycopy(this.atomHeader.getData(), 0, parsableByteArray.getData(), 0, 8);
            this.atomData = parsableByteArray;
            this.parserState = 1;
        } else {
            this.atomData = null;
            this.parserState = 1;
        }
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x006f  */
    private boolean readAtomPayload(ExtractorInput extractorInput, PositionHolder positionHolder) throws IOException {
        boolean z;
        long j = this.atomSize - ((long) this.atomHeaderBytesRead);
        long position = extractorInput.getPosition() + j;
        ParsableByteArray parsableByteArray = this.atomData;
        if (parsableByteArray != null) {
            extractorInput.readFully(parsableByteArray.getData(), this.atomHeaderBytesRead, (int) j);
            if (this.atomType == 1718909296) {
                this.seenFtypAtom = true;
                this.fileType = processFtypAtom(parsableByteArray);
            } else if (!this.containerAtoms.isEmpty()) {
                this.containerAtoms.peek().add(new Mp4Box.LeafBox(this.atomType, parsableByteArray));
            }
        } else {
            if (!this.seenFtypAtom && this.atomType == 1835295092) {
                this.fileType = 1;
            }
            if (j < 262144) {
                extractorInput.skipFully((int) j);
            } else {
                positionHolder.position = extractorInput.getPosition() + j;
                z = true;
            }
            processAtomEnded(position);
            if (this.seekToAxteAtom) {
                this.readingAuxiliaryTracks = true;
                positionHolder.position = this.axteAtomOffset;
                this.seekToAxteAtom = false;
                z = true;
            }
            return (z || this.parserState == 2) ? false : true;
        }
        z = false;
        processAtomEnded(position);
        if (this.seekToAxteAtom) {
            this.readingAuxiliaryTracks = true;
            positionHolder.position = this.axteAtomOffset;
            this.seekToAxteAtom = false;
            z = true;
        }
        if (z) {
        }
    }

    private int readSefData(ExtractorInput extractorInput, PositionHolder positionHolder) throws IOException {
        int i = this.sefReader.read(extractorInput, positionHolder, this.slowMotionMetadataEntries);
        if (i == 1 && positionHolder.position == 0) {
            enterReadingAtomHeaderState();
        }
        return i;
    }

    private void processAtomEnded(long j) throws ParserException {
        while (true) {
            if (this.containerAtoms.isEmpty() || this.containerAtoms.peek().endPosition != j) {
                break;
            }
            Mp4Box.ContainerBox containerBoxPop = this.containerAtoms.pop();
            if (containerBoxPop.type == 1836019574) {
                processMoovAtom(containerBoxPop);
                this.containerAtoms.clear();
                this.moovAtomProcessed = true;
                if (!this.seekToAxteAtom && !this.omitTrackSampleTable) {
                    this.parserState = this.chapterSampleTables.isEmpty() ? 2 : 4;
                }
            } else if (!this.containerAtoms.isEmpty()) {
                this.containerAtoms.peek().add(containerBoxPop);
            }
        }
        int i = this.parserState;
        if (i == 4 || i == 2) {
            return;
        }
        enterReadingAtomHeaderState();
    }

    /* JADX WARN: Code duplicated, block: B:58:0x0155  */
    private void processMoovAtom(Mp4Box.ContainerBox containerBox) throws ParserException {
        List<Integer> list;
        Metadata metadata;
        Metadata metadata2;
        boolean z;
        int i;
        int i2;
        Metadata metadata3;
        int i3;
        Mp4Box.ContainerBox containerBoxOfType = containerBox.getContainerBoxOfType(1835365473);
        List<Integer> arrayList = new ArrayList<>();
        if (containerBoxOfType != null) {
            Metadata mdtaFromMeta = BoxParser.parseMdtaFromMeta(containerBoxOfType);
            if (this.readingAuxiliaryTracks) {
                Preconditions.checkNotNull(mdtaFromMeta);
                maybeSetDefaultSampleOffsetForAuxiliaryTracks(mdtaFromMeta);
                arrayList = getAuxiliaryTrackTypesForAuxiliaryTracks(mdtaFromMeta);
            } else if (shouldSeekToAxteAtom(mdtaFromMeta)) {
                this.seekToAxteAtom = true;
                return;
            }
            metadata = mdtaFromMeta;
            list = arrayList;
        } else {
            list = arrayList;
            metadata = null;
        }
        ArrayList arrayList2 = new ArrayList();
        int i4 = 0;
        boolean z2 = this.fileType == 1;
        GaplessInfoHolder gaplessInfoHolder = new GaplessInfoHolder();
        Mp4Box.LeafBox leafBoxOfType = containerBox.getLeafBoxOfType(1969517665);
        if (leafBoxOfType != null) {
            Metadata udta = BoxParser.parseUdta(leafBoxOfType, (this.flags & 512) != 0);
            gaplessInfoHolder.setFromMetadata(udta);
            metadata2 = udta;
        } else {
            metadata2 = null;
        }
        Metadata metadata4 = new Metadata(BoxParser.parseMvhd(((Mp4Box.LeafBox) Preconditions.checkNotNull(containerBox.getLeafBoxOfType(1836476516))).data));
        List<TrackSampleTable> traks = BoxParser.parseTraks(containerBox, gaplessInfoHolder, -9223372036854775807L, null, (this.flags & 1) != 0, z2, new Function() { // from class: androidx.media3.extractor.mp4.Mp4Extractor$$ExternalSyntheticLambda3
            @Override // com.google.common.base.Function
            public final Object apply(Object obj) {
                return this.f$0.m9802x9d386fbc((Track) obj);
            }
        }, this.omitTrackSampleTable);
        if (this.readingAuxiliaryTracks) {
            Preconditions.checkState(list.size() == traks.size(), String.format(Locale.US, "The number of auxiliary track types from metadata (%d) is not same as the number of auxiliary tracks (%d)", Integer.valueOf(list.size()), Integer.valueOf(traks.size())));
        }
        ArrayList arrayList3 = new ArrayList();
        for (TrackSampleTable trackSampleTable : traks) {
            if (trackSampleTable.track.chapterTrackId != -1 && !arrayList3.contains(Integer.valueOf(trackSampleTable.track.chapterTrackId))) {
                arrayList3.add(Integer.valueOf(trackSampleTable.track.chapterTrackId));
            }
        }
        this.chapterSampleTables.clear();
        for (TrackSampleTable trackSampleTable2 : traks) {
            if (arrayList3.contains(Integer.valueOf(trackSampleTable2.track.id))) {
                this.chapterSampleTables.add(trackSampleTable2);
            }
        }
        String containerMimeType = MimeTypeResolver.getContainerMimeType(traks);
        int size = -1;
        int i5 = 0;
        int i6 = 0;
        long j = -9223372036854775807L;
        while (i6 < traks.size()) {
            TrackSampleTable trackSampleTable3 = traks.get(i6);
            int i7 = i4;
            if (trackSampleTable3.sampleCount == 0) {
                z = true;
            } else {
                Track track = trackSampleTable3.track;
                if (track.shouldBeExposed) {
                    int i8 = i5 + 1;
                    Mp4Track mp4Track = new Mp4Track(track, trackSampleTable3, this.extractorOutput.track(i5, track.type));
                    long j2 = track.durationUs != -9223372036854775807L ? track.durationUs : trackSampleTable3.durationUs;
                    mp4Track.trackOutput.durationUs(j2);
                    long jMax = Math.max(j, j2);
                    if ("audio/true-hd".equals(track.format.sampleMimeType)) {
                        i = trackSampleTable3.maximumSize * 16;
                    } else {
                        i = trackSampleTable3.maximumSize + 30;
                    }
                    Format.Builder builderBuildUpon = track.format.buildUpon();
                    builderBuildUpon.setMaxInputSize(i);
                    if (track.type == 2) {
                        int i9 = track.format.roleFlags;
                        i2 = 2;
                        if ((this.flags & 8) != 0) {
                            i9 |= size == -1 ? 1 : 2;
                        }
                        if (this.readingAuxiliaryTracks) {
                            i9 |= 32768;
                            builderBuildUpon.setAuxiliaryTrackType(list.get(i6).intValue());
                        }
                        builderBuildUpon.setRoleFlags(i9);
                    } else {
                        i2 = 2;
                    }
                    long jFindBestThumbnailPresentationTimeUs = findBestThumbnailPresentationTimeUs(trackSampleTable3, j2);
                    if (jFindBestThumbnailPresentationTimeUs != -9223372036854775807L) {
                        Metadata.Entry[] entryArr = new Metadata.Entry[1];
                        entryArr[i7] = new ThumbnailMetadata(jFindBestThumbnailPresentationTimeUs);
                        metadata3 = new Metadata(entryArr);
                    } else {
                        metadata3 = null;
                    }
                    MetadataUtil.setFormatGaplessInfo(track.type, gaplessInfoHolder, builderBuildUpon);
                    int i10 = track.type;
                    Metadata metadata5 = track.format.metadata;
                    Metadata[] metadataArr = new Metadata[4];
                    metadataArr[i7] = this.slowMotionMetadataEntries.isEmpty() ? null : new Metadata(this.slowMotionMetadataEntries);
                    z = true;
                    metadataArr[1] = metadata2;
                    metadataArr[i2] = metadata4;
                    metadataArr[3] = metadata3;
                    MetadataUtil.setFormatMetadata(i10, metadata, builderBuildUpon, metadata5, metadataArr);
                    builderBuildUpon.setContainerMimeType(containerMimeType);
                    Format formatBuild = builderBuildUpon.build();
                    int i11 = (Objects.equals(track.format.sampleMimeType, "audio/mpeg") || DtsUtil.isDtsBaseAudioMimeType(track.format.sampleMimeType)) ? 1 : i7;
                    if (!this.omitTrackSampleTable && track.chapterTrackId != -1) {
                        Iterator<TrackSampleTable> it = this.chapterSampleTables.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                if (it.next().track.id == track.chapterTrackId) {
                                    i3 = 1;
                                    break;
                                }
                            } else {
                                i3 = i7;
                                break;
                            }
                        }
                    } else {
                        i3 = i7;
                        break;
                    }
                    if (i11 == 0 && i3 == 0) {
                        mp4Track.trackOutput.format(formatBuild);
                    } else {
                        mp4Track.pendingFormat = formatBuild;
                    }
                    if (track.type == i2 && size == -1) {
                        size = arrayList2.size();
                    }
                    arrayList2.add(mp4Track);
                    i5 = i8;
                    j = jMax;
                } else {
                    z = true;
                }
            }
            i6++;
            i4 = i7;
            traks = traks;
        }
        Mp4Track[] mp4TrackArr = (Mp4Track[]) arrayList2.toArray(new Mp4Track[i4]);
        this.tracks = mp4TrackArr;
        this.accumulatedSampleSizes = !this.omitTrackSampleTable ? calculateAccumulatedSampleSizes(mp4TrackArr) : null;
        this.extractorOutput.endTracks();
        this.extractorOutput.seekMap(new Mp4SeekMap(j, this.tracks, size));
    }

    /* JADX INFO: renamed from: lambda$processMoovAtom$2$androidx-media3-extractor-mp4-Mp4Extractor, reason: not valid java name */
    /* synthetic */ Track m9802x9d386fbc(Track track) {
        if (track == null) {
            return null;
        }
        if ((this.flags & 1024) == 0 || !CodecSpecificDataUtil.isHagcTrack(track.format)) {
            return track;
        }
        return null;
    }

    private static long findBestThumbnailPresentationTimeUs(TrackSampleTable trackSampleTable, long j) {
        int length;
        if (!MimeTypes.isVideo(trackSampleTable.track.format.sampleMimeType) || !trackSampleTable.hasSampleTableData()) {
            return -9223372036854775807L;
        }
        if (trackSampleTable.hasOnlySyncSamples) {
            length = trackSampleTable.sampleCount;
        } else {
            length = trackSampleTable.syncSampleIndices.length;
        }
        int iMin = Math.min(length, 20);
        Preconditions.checkState(j != -9223372036854775807L);
        long jMin = Math.min(j, MAX_DURATION_US_TO_SCAN_FOR_THUMBNAIL);
        int i = -1;
        int i2 = 0;
        for (int i3 = 0; i3 < iMin; i3++) {
            int i4 = trackSampleTable.hasOnlySyncSamples ? i3 : trackSampleTable.syncSampleIndices[i3];
            long j2 = trackSampleTable.timestampsUs[i4];
            if (j2 > jMin) {
                break;
            }
            if (j2 >= 0 && trackSampleTable.sizes[i4] > i2) {
                i2 = trackSampleTable.sizes[i4];
                i = i4;
            }
        }
        if (i == -1) {
            return -9223372036854775807L;
        }
        return trackSampleTable.timestampsUs[i];
    }

    private boolean shouldSeekToAxteAtom(Metadata metadata) {
        MdtaMetadataEntry mdtaMetadataEntry;
        if (metadata == null || (this.flags & 64) == 0 || (mdtaMetadataEntry = (MdtaMetadataEntry) metadata.getFirstMatchingEntry(MdtaMetadataEntry.class, new Predicate() { // from class: androidx.media3.extractor.mp4.Mp4Extractor$$ExternalSyntheticLambda4
            @Override // com.google.common.base.Predicate
            public final boolean apply(Object obj) {
                return ((MdtaMetadataEntry) obj).key.equals(MdtaMetadataEntry.KEY_AUXILIARY_TRACKS_OFFSET);
            }
        })) == null) {
            return false;
        }
        long unsignedLongToLong = new ParsableByteArray(mdtaMetadataEntry.value).readUnsignedLongToLong();
        if (unsignedLongToLong <= 0) {
            return false;
        }
        this.axteAtomOffset = unsignedLongToLong;
        return true;
    }

    private void maybeSetDefaultSampleOffsetForAuxiliaryTracks(Metadata metadata) {
        MdtaMetadataEntry mdtaMetadataEntry = (MdtaMetadataEntry) metadata.getFirstMatchingEntry(MdtaMetadataEntry.class, new Predicate() { // from class: androidx.media3.extractor.mp4.Mp4Extractor$$ExternalSyntheticLambda2
            @Override // com.google.common.base.Predicate
            public final boolean apply(Object obj) {
                return ((MdtaMetadataEntry) obj).key.equals(MdtaMetadataEntry.KEY_AUXILIARY_TRACKS_INTERLEAVED);
            }
        });
        if (mdtaMetadataEntry == null || mdtaMetadataEntry.value[0] != 0) {
            return;
        }
        this.sampleOffsetForAuxiliaryTracks = this.axteAtomOffset + 16;
    }

    private List<Integer> getAuxiliaryTrackTypesForAuxiliaryTracks(Metadata metadata) {
        List<Integer> auxiliaryTrackTypesFromMap = ((MdtaMetadataEntry) Preconditions.checkNotNull((MdtaMetadataEntry) metadata.getFirstMatchingEntry(MdtaMetadataEntry.class, new Predicate() { // from class: androidx.media3.extractor.mp4.Mp4Extractor$$ExternalSyntheticLambda6
            @Override // com.google.common.base.Predicate
            public final boolean apply(Object obj) {
                return ((MdtaMetadataEntry) obj).key.equals(MdtaMetadataEntry.KEY_AUXILIARY_TRACKS_MAP);
            }
        }))).getAuxiliaryTrackTypesFromMap();
        ArrayList arrayList = new ArrayList(auxiliaryTrackTypesFromMap.size());
        for (int i = 0; i < auxiliaryTrackTypesFromMap.size(); i++) {
            int iIntValue = auxiliaryTrackTypesFromMap.get(i).intValue();
            int i2 = 1;
            if (iIntValue != 0) {
                if (iIntValue != 1) {
                    i2 = 3;
                    if (iIntValue != 2) {
                        i2 = iIntValue != 3 ? 0 : 4;
                    }
                } else {
                    i2 = 2;
                }
            }
            arrayList.add(Integer.valueOf(i2));
        }
        return arrayList;
    }

    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v15 */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r1v9, types: [boolean, int] */
    private int readSample(ExtractorInput extractorInput, PositionHolder positionHolder) throws IOException {
        ?? r1;
        int iNumberOfBytesInNalUnitHeader;
        long position = extractorInput.getPosition();
        if (this.sampleTrackIndex == -1) {
            int trackIndexOfNextReadSample = getTrackIndexOfNextReadSample(position);
            this.sampleTrackIndex = trackIndexOfNextReadSample;
            if (trackIndexOfNextReadSample == -1) {
                return -1;
            }
        }
        Mp4Track mp4Track = this.tracks[this.sampleTrackIndex];
        TrackOutput trackOutput = mp4Track.trackOutput;
        int i = mp4Track.sampleIndex;
        long j = mp4Track.sampleTable.offsets[i] + this.sampleOffsetForAuxiliaryTracks;
        int i2 = mp4Track.sampleTable.sizes[i];
        TrueHdSampleRechunker trueHdSampleRechunker = mp4Track.trueHdSampleRechunker;
        long j2 = (j - position) + ((long) this.sampleBytesRead);
        if (j2 < 0 || j2 >= 262144) {
            positionHolder.position = j;
            return 1;
        }
        if (mp4Track.track.sampleTransformation == 1) {
            j2 += 8;
            i2 -= 8;
        }
        extractorInput.skipFully((int) j2);
        if (!canReadWithinGopSampleDependencies(mp4Track.track.format)) {
            this.isSampleDependedOn = true;
        }
        if (mp4Track.track.nalUnitLengthFieldLength != 0) {
            byte[] data = this.nalPrefix.getData();
            data[0] = 0;
            data[1] = 0;
            data[2] = 0;
            int i3 = 4 - mp4Track.track.nalUnitLengthFieldLength;
            i2 += i3;
            while (this.sampleBytesWritten < i2) {
                int i4 = this.sampleCurrentNalBytesRemaining;
                if (i4 == 0) {
                    int i5 = mp4Track.track.nalUnitLengthFieldLength;
                    if (this.isSampleDependedOn || NalUnitUtil.numberOfBytesInNalUnitHeader(mp4Track.track.format) + i5 > mp4Track.sampleTable.sizes[i] - this.sampleBytesRead) {
                        iNumberOfBytesInNalUnitHeader = 0;
                    } else {
                        iNumberOfBytesInNalUnitHeader = NalUnitUtil.numberOfBytesInNalUnitHeader(mp4Track.track.format);
                        i5 = mp4Track.track.nalUnitLengthFieldLength + iNumberOfBytesInNalUnitHeader;
                    }
                    extractorInput.readFully(data, i3, i5);
                    this.sampleBytesRead += i5;
                    this.nalPrefix.setPosition(0);
                    int i6 = this.nalPrefix.readInt();
                    if (i6 < 0) {
                        throw ParserException.createForMalformedContainer("Invalid NAL length", null);
                    }
                    this.sampleCurrentNalBytesRemaining = i6 - iNumberOfBytesInNalUnitHeader;
                    this.nalStartCode.setPosition(0);
                    trackOutput.sampleData(this.nalStartCode, 4);
                    this.sampleBytesWritten += 4;
                    if (iNumberOfBytesInNalUnitHeader > 0) {
                        trackOutput.sampleData(this.nalPrefix, iNumberOfBytesInNalUnitHeader);
                        this.sampleBytesWritten += iNumberOfBytesInNalUnitHeader;
                        if (NalUnitUtil.isDependedOn(data, 4, iNumberOfBytesInNalUnitHeader, mp4Track.track.format)) {
                            this.isSampleDependedOn = true;
                        }
                    }
                } else {
                    int iSampleData = trackOutput.sampleData((DataReader) extractorInput, i4, false);
                    this.sampleBytesRead += iSampleData;
                    this.sampleBytesWritten += iSampleData;
                    this.sampleCurrentNalBytesRemaining -= iSampleData;
                }
            }
        } else {
            Format formatBuild = mp4Track.pendingFormat;
            if ("audio/ac4".equals(mp4Track.track.format.sampleMimeType)) {
                if (this.sampleBytesWritten == 0) {
                    Ac4Util.getAc4SampleHeader(i2, this.scratch);
                    trackOutput.sampleData(this.scratch, 7);
                    this.sampleBytesWritten += 7;
                }
                i2 += 7;
            } else if (formatBuild != null && Objects.equals(mp4Track.track.format.sampleMimeType, "audio/mpeg")) {
                this.scratch.reset(4);
                extractorInput.peekFully(this.scratch.getData(), 0, 4);
                extractorInput.resetPeekPosition();
                MpegAudioUtil.Header header = new MpegAudioUtil.Header();
                TrackOutput trackOutput2 = mp4Track.trackOutput;
                if (header.setForHeaderData(this.scratch.readInt()) && !Objects.equals(formatBuild.sampleMimeType, header.mimeType)) {
                    formatBuild = formatBuild.buildUpon().setSampleMimeType((String) Preconditions.checkNotNull(header.mimeType)).build();
                }
                trackOutput2.format(formatBuild);
                mp4Track.pendingFormat = null;
            } else if (formatBuild != null && DtsUtil.isDtsBaseAudioMimeType(mp4Track.track.format.sampleMimeType)) {
                mp4Track.trackOutput.format(DtsUtil.updateFormatWithDtsHdInfo(extractorInput, i2, formatBuild));
                mp4Track.pendingFormat = null;
            } else if (trueHdSampleRechunker != null) {
                trueHdSampleRechunker.startSample(extractorInput);
            }
            while (true) {
                int i7 = this.sampleBytesWritten;
                if (i7 >= i2) {
                    break;
                }
                int iSampleData2 = trackOutput.sampleData((DataReader) extractorInput, i2 - i7, false);
                this.sampleBytesRead += iSampleData2;
                this.sampleBytesWritten += iSampleData2;
                this.sampleCurrentNalBytesRemaining -= iSampleData2;
            }
        }
        int i8 = i2;
        long j3 = mp4Track.sampleTable.timestampsUs[i];
        int i9 = mp4Track.sampleTable.flags[i];
        if (!this.isSampleDependedOn) {
            i9 |= 67108864;
        }
        if (trueHdSampleRechunker != null) {
            int i10 = i9;
            boolean z = false;
            trueHdSampleRechunker.sampleMetadata(trackOutput, j3, i10, i8, 0, null);
            r1 = z;
            if (i + 1 == mp4Track.sampleTable.sampleCount) {
                trueHdSampleRechunker.outputPendingSampleMetadata(trackOutput, null);
                r1 = z;
            }
        } else {
            int i11 = i9;
            r1 = 0;
            trackOutput.sampleMetadata(j3, i11, i8, 0, null);
        }
        mp4Track.sampleIndex++;
        this.sampleTrackIndex = -1;
        this.sampleBytesRead = r1;
        this.sampleBytesWritten = r1;
        this.sampleCurrentNalBytesRemaining = r1;
        this.isSampleDependedOn = r1;
        return r1;
    }

    private int readQuickTimeChapters(ExtractorInput extractorInput, PositionHolder positionHolder) throws IOException {
        long jUsToMs;
        TrackSampleTable trackSampleTable = this.chapterSampleTables.get(this.chapterTrackIndex);
        if (this.chapterSampleIndex < trackSampleTable.sampleCount) {
            long j = trackSampleTable.offsets[this.chapterSampleIndex];
            if (extractorInput.getPosition() != j) {
                positionHolder.position = j;
                return 1;
            }
            int i = trackSampleTable.sizes[this.chapterSampleIndex];
            this.scratch.reset(i);
            extractorInput.readFully(this.scratch.getData(), 0, i);
            String string = this.scratch.readString(Math.min(this.scratch.readUnsignedShort(), this.scratch.bytesLeft()));
            long jUsToMs2 = Util.usToMs(trackSampleTable.timestampsUs[this.chapterSampleIndex]);
            if (this.chapterSampleIndex + 1 < trackSampleTable.sampleCount) {
                jUsToMs = Util.usToMs(trackSampleTable.timestampsUs[this.chapterSampleIndex + 1]);
            } else {
                jUsToMs = Util.usToMs(trackSampleTable.durationUs);
            }
            this.quickTimeChapters.add(new Chapter.Builder().setStartTimeMs(jUsToMs2).setEndTimeMs(jUsToMs).setTitle(new Label(null, string)).build());
            this.chapterSampleIndex++;
            return 0;
        }
        for (Mp4Track mp4Track : this.tracks) {
            if (mp4Track.track.chapterTrackId == trackSampleTable.track.id) {
                Format format = (Format) Preconditions.checkNotNull(mp4Track.pendingFormat);
                Metadata metadata = format.metadata;
                ArrayList arrayList = new ArrayList();
                if (metadata != null) {
                    arrayList.addAll(metadata.getMatchingEntries(Metadata.Entry.class, new Predicate() { // from class: androidx.media3.extractor.mp4.Mp4Extractor$$ExternalSyntheticLambda0
                        @Override // com.google.common.base.Predicate
                        public final boolean apply(Object obj) {
                            return Mp4Extractor.lambda$readQuickTimeChapters$6((Metadata.Entry) obj);
                        }
                    }));
                }
                arrayList.addAll(this.quickTimeChapters);
                Format formatBuild = format.buildUpon().setMetadata(new Metadata(arrayList)).build();
                if (!Objects.equals(formatBuild.sampleMimeType, "audio/mpeg") && !DtsUtil.isDtsBaseAudioMimeType(formatBuild.sampleMimeType)) {
                    mp4Track.trackOutput.format(formatBuild);
                    mp4Track.pendingFormat = null;
                } else {
                    mp4Track.pendingFormat = formatBuild;
                }
            }
        }
        this.chapterTrackIndex++;
        this.chapterSampleIndex = 0;
        this.quickTimeChapters.clear();
        if (this.chapterTrackIndex == this.chapterSampleTables.size()) {
            this.parserState = 2;
        }
        return 0;
    }

    static /* synthetic */ boolean lambda$readQuickTimeChapters$6(Metadata.Entry entry) {
        return !(entry instanceof Chapter);
    }

    private int getTrackIndexOfNextReadSample(long j) {
        boolean z = true;
        int i = 0;
        long jMin = Long.MAX_VALUE;
        int i2 = -1;
        long j2 = Long.MAX_VALUE;
        long j3 = Long.MAX_VALUE;
        long j4 = Long.MAX_VALUE;
        boolean z2 = true;
        int i3 = -1;
        int i4 = -1;
        long j5 = Long.MAX_VALUE;
        while (true) {
            Mp4Track[] mp4TrackArr = this.tracks;
            if (i >= mp4TrackArr.length) {
                break;
            }
            Mp4Track mp4Track = mp4TrackArr[i];
            int i5 = mp4Track.sampleIndex;
            if (i5 != mp4Track.sampleTable.sampleCount) {
                long j6 = mp4Track.sampleTable.timestampsUs[i5];
                if (mp4Track.isVideo) {
                    jMin = Math.min(jMin, j6);
                } else if (mp4Track.isItutT35 && j6 < j2) {
                    j2 = j6;
                    i2 = i;
                }
                long j7 = mp4Track.sampleTable.offsets[i5];
                long j8 = ((long[][]) Preconditions.checkNotNull(this.accumulatedSampleSizes))[i][i5];
                long j9 = j7 - j;
                boolean z3 = j9 < 0 || j9 >= 262144;
                if ((!z3 && z) || (z3 == z && j9 < j5)) {
                    z = z3;
                    j5 = j9;
                    i4 = i;
                    j3 = j8;
                }
                if (j8 < j4) {
                    z2 = z3;
                    i3 = i;
                    j4 = j8;
                }
            }
            i++;
        }
        if (jMin == Long.MAX_VALUE || i2 == -1 || j2 > jMin) {
            return (j4 == Long.MAX_VALUE || !z2 || j3 < j4 + MAXIMUM_READ_AHEAD_BYTES_STREAM) ? i4 : i3;
        }
        return i2;
    }

    private void updateSampleIndex(Mp4Track mp4Track, long j) {
        TrackSampleTable trackSampleTable = mp4Track.sampleTable;
        int indexOfEarlierOrEqualSynchronizationSample = trackSampleTable.getIndexOfEarlierOrEqualSynchronizationSample(j);
        if (indexOfEarlierOrEqualSynchronizationSample == -1) {
            indexOfEarlierOrEqualSynchronizationSample = trackSampleTable.getIndexOfLaterOrEqualSynchronizationSample(j);
        }
        mp4Track.sampleIndex = indexOfEarlierOrEqualSynchronizationSample;
    }

    private void maybeSkipRemainingMetaAtomHeaderBytes(ExtractorInput extractorInput) throws IOException {
        this.scratch.reset(8);
        extractorInput.peekFully(this.scratch.getData(), 0, 8);
        BoxParser.maybeSkipRemainingMetaBoxHeaderBytes(this.scratch);
        extractorInput.skipFully(this.scratch.getPosition());
        extractorInput.resetPeekPosition();
    }

    private boolean canReadWithinGopSampleDependencies(Format format) {
        if (Objects.equals(format.sampleMimeType, "video/avc")) {
            return (this.flags & 32) != 0;
        }
        if (Objects.equals(format.sampleMimeType, "video/hevc")) {
            return (this.flags & 128) != 0;
        }
        return Objects.equals(format.sampleMimeType, MimeTypes.VIDEO_APV);
    }

    private static long[][] calculateAccumulatedSampleSizes(Mp4Track[] mp4TrackArr) {
        long[][] jArr = new long[mp4TrackArr.length][];
        int[] iArr = new int[mp4TrackArr.length];
        long[] jArr2 = new long[mp4TrackArr.length];
        boolean[] zArr = new boolean[mp4TrackArr.length];
        for (int i = 0; i < mp4TrackArr.length; i++) {
            jArr[i] = new long[mp4TrackArr[i].sampleTable.sampleCount];
            jArr2[i] = mp4TrackArr[i].sampleTable.timestampsUs[0];
        }
        long j = 0;
        int i2 = 0;
        while (i2 < mp4TrackArr.length) {
            long j2 = Long.MAX_VALUE;
            int i3 = -1;
            for (int i4 = 0; i4 < mp4TrackArr.length; i4++) {
                if (!zArr[i4]) {
                    long j3 = jArr2[i4];
                    if (j3 <= j2) {
                        i3 = i4;
                        j2 = j3;
                    }
                }
            }
            int i5 = iArr[i3];
            jArr[i3][i5] = j;
            j += (long) mp4TrackArr[i3].sampleTable.sizes[i5];
            int i6 = i5 + 1;
            iArr[i3] = i6;
            if (i6 < jArr[i3].length) {
                jArr2[i3] = mp4TrackArr[i3].sampleTable.timestampsUs[i6];
            } else {
                zArr[i3] = true;
                i2++;
            }
        }
        return jArr;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static long maybeAdjustSeekOffset(TrackSampleTable trackSampleTable, long j, long j2) {
        int synchronizationSampleIndex = getSynchronizationSampleIndex(trackSampleTable, j);
        return synchronizationSampleIndex == -1 ? j2 : Math.min(trackSampleTable.offsets[synchronizationSampleIndex], j2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int getSynchronizationSampleIndex(TrackSampleTable trackSampleTable, long j) {
        int indexOfEarlierOrEqualSynchronizationSample = trackSampleTable.getIndexOfEarlierOrEqualSynchronizationSample(j);
        return indexOfEarlierOrEqualSynchronizationSample == -1 ? trackSampleTable.getIndexOfLaterOrEqualSynchronizationSample(j) : indexOfEarlierOrEqualSynchronizationSample;
    }

    private static int processFtypAtom(ParsableByteArray parsableByteArray) {
        parsableByteArray.setPosition(8);
        int iBrandToFileType = brandToFileType(parsableByteArray.readInt());
        if (iBrandToFileType != 0) {
            return iBrandToFileType;
        }
        parsableByteArray.skipBytes(4);
        while (parsableByteArray.bytesLeft() > 0) {
            int iBrandToFileType2 = brandToFileType(parsableByteArray.readInt());
            if (iBrandToFileType2 != 0) {
                return iBrandToFileType2;
            }
        }
        return 0;
    }

    private static final class Mp4Track {
        private final boolean isItutT35;
        private final boolean isVideo;
        private Format pendingFormat;
        public int sampleIndex;
        public final TrackSampleTable sampleTable;
        public final Track track;
        public final TrackOutput trackOutput;
        public final TrueHdSampleRechunker trueHdSampleRechunker;

        public Mp4Track(Track track, TrackSampleTable trackSampleTable, TrackOutput trackOutput) {
            this.track = track;
            this.sampleTable = trackSampleTable;
            this.trackOutput = trackOutput;
            this.isVideo = track.type == 2;
            this.isItutT35 = Objects.equals(track.format.sampleMimeType, MimeTypes.APPLICATION_ITUT_T35);
            this.trueHdSampleRechunker = "audio/true-hd".equals(track.format.sampleMimeType) ? new TrueHdSampleRechunker() : null;
        }
    }

    private static final class Mp4SeekMap implements TrackAwareSeekMap {
        private final long durationUs;
        private final int firstVideoTrackIndex;
        private final Mp4Track[] tracks;

        @Override // androidx.media3.extractor.SeekMap
        public boolean isSeekable() {
            return true;
        }

        @Override // androidx.media3.extractor.TrackAwareSeekMap
        public boolean isSeekable(int i) {
            return true;
        }

        public Mp4SeekMap(long j, Mp4Track[] mp4TrackArr, int i) {
            this.durationUs = j;
            this.tracks = mp4TrackArr;
            this.firstVideoTrackIndex = i;
        }

        @Override // androidx.media3.extractor.SeekMap
        public long getDurationUs() {
            return this.durationUs;
        }

        @Override // androidx.media3.extractor.SeekMap
        public SeekMap.SeekPoints getSeekPoints(long j) {
            return getSeekPoints(j, -1);
        }

        /* JADX WARN: Code duplicated, block: B:27:0x0062  */
        /* JADX WARN: Code duplicated, block: B:30:0x0068  */
        /* JADX WARN: Code duplicated, block: B:32:0x006c  */
        /* JADX WARN: Code duplicated, block: B:34:0x0078  */
        /* JADX WARN: Code duplicated, block: B:38:0x0088  */
        /* JADX WARN: Code duplicated, block: B:40:0x008e  */
        /* JADX WARN: Code duplicated, block: B:42:0x007f A[EDGE_INSN: B:42:0x007f->B:36:0x007f BREAK  A[LOOP:0: B:28:0x0063->B:35:0x007c], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:44:0x007c A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:45:0x007c A[SYNTHETIC] */
        @Override // androidx.media3.extractor.TrackAwareSeekMap
        public SeekMap.SeekPoints getSeekPoints(long j, int i) {
            long jMaybeAdjustSeekOffset;
            long j2;
            long jMaybeAdjustSeekOffset2;
            long j3;
            SeekPoint seekPoint;
            int i2;
            Mp4Track[] mp4TrackArr;
            TrackSampleTable trackSampleTable;
            int indexOfLaterOrEqualSynchronizationSample;
            Mp4Track[] mp4TrackArr2 = this.tracks;
            if (mp4TrackArr2.length == 0) {
                return new SeekMap.SeekPoints(SeekPoint.START);
            }
            int i3 = i != -1 ? i : this.firstVideoTrackIndex;
            if (i3 != -1) {
                TrackSampleTable trackSampleTable2 = mp4TrackArr2[i3].sampleTable;
                int synchronizationSampleIndex = Mp4Extractor.getSynchronizationSampleIndex(trackSampleTable2, j);
                if (synchronizationSampleIndex == -1) {
                    return new SeekMap.SeekPoints(SeekPoint.START);
                }
                j2 = trackSampleTable2.timestampsUs[synchronizationSampleIndex];
                jMaybeAdjustSeekOffset = trackSampleTable2.offsets[synchronizationSampleIndex];
                if (j2 < j && synchronizationSampleIndex < trackSampleTable2.sampleCount - 1 && (indexOfLaterOrEqualSynchronizationSample = trackSampleTable2.getIndexOfLaterOrEqualSynchronizationSample(j)) != -1 && indexOfLaterOrEqualSynchronizationSample != synchronizationSampleIndex) {
                    j3 = trackSampleTable2.timestampsUs[indexOfLaterOrEqualSynchronizationSample];
                    jMaybeAdjustSeekOffset2 = trackSampleTable2.offsets[indexOfLaterOrEqualSynchronizationSample];
                }
                if (i == -1) {
                    i2 = 0;
                    while (true) {
                        mp4TrackArr = this.tracks;
                        if (i2 < mp4TrackArr.length) {
                            break;
                        }
                        if (i2 != this.firstVideoTrackIndex) {
                            trackSampleTable = mp4TrackArr[i2].sampleTable;
                            jMaybeAdjustSeekOffset = Mp4Extractor.maybeAdjustSeekOffset(trackSampleTable, j2, jMaybeAdjustSeekOffset);
                            if (j3 != -9223372036854775807L) {
                                jMaybeAdjustSeekOffset2 = Mp4Extractor.maybeAdjustSeekOffset(trackSampleTable, j3, jMaybeAdjustSeekOffset2);
                            }
                        }
                        i2++;
                    }
                }
                seekPoint = new SeekPoint(j2, jMaybeAdjustSeekOffset);
                if (j3 == -9223372036854775807L) {
                    return new SeekMap.SeekPoints(seekPoint);
                }
                return new SeekMap.SeekPoints(seekPoint, new SeekPoint(j3, jMaybeAdjustSeekOffset2));
            }
            jMaybeAdjustSeekOffset = Long.MAX_VALUE;
            j2 = j;
            jMaybeAdjustSeekOffset2 = -1;
            j3 = -9223372036854775807L;
            if (i == -1) {
                i2 = 0;
                while (true) {
                    mp4TrackArr = this.tracks;
                    if (i2 < mp4TrackArr.length) {
                        break;
                        break;
                    }
                    if (i2 != this.firstVideoTrackIndex) {
                        trackSampleTable = mp4TrackArr[i2].sampleTable;
                        jMaybeAdjustSeekOffset = Mp4Extractor.maybeAdjustSeekOffset(trackSampleTable, j2, jMaybeAdjustSeekOffset);
                        if (j3 != -9223372036854775807L) {
                            jMaybeAdjustSeekOffset2 = Mp4Extractor.maybeAdjustSeekOffset(trackSampleTable, j3, jMaybeAdjustSeekOffset2);
                        }
                    }
                    i2++;
                }
            }
            seekPoint = new SeekPoint(j2, jMaybeAdjustSeekOffset);
            if (j3 == -9223372036854775807L) {
                return new SeekMap.SeekPoints(seekPoint);
            }
            return new SeekMap.SeekPoints(seekPoint, new SeekPoint(j3, jMaybeAdjustSeekOffset2));
        }
    }
}

package com.gunes.tv;

import android.content.ContentResolver;
import android.content.Context;
import android.net.Uri;
import android.util.Xml;
import androidx.browser.trusted.sharing.ShareTarget;
import androidx.tvprovider.media.tv.TvContractCompat;
import j$.util.DesugarTimeZone;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.zip.GZIPInputStream;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import org.conscrypt.metrics.ConscryptStatsLog;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: EpgParser.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0007\u0018\u00002\u00020\u0001:\u0003\u001d\u001e\u001fB\u0007¢\u0006\u0004\b\u0002\u0010\u0003J<\u0010\u0007\u001a\u0004\u0018\u00010\b2\u0006\u0010\t\u001a\u00020\b2\u0016\b\u0002\u0010\n\u001a\u0010\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b\u0018\u00010\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\rH\u0086@¢\u0006\u0002\u0010\u000eJ\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\b2\u0006\u0010\u0012\u001a\u00020\u0013J\u001c\u0010\u0014\u001a\u0004\u0018\u00010\b2\b\u0010\u0015\u001a\u0004\u0018\u00010\b2\u0006\u0010\u0016\u001a\u00020\u0017H\u0002J\u0012\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\bH\u0002J\u0012\u0010\u001b\u001a\u00020\b2\b\u0010\u001c\u001a\u0004\u0018\u00010\bH\u0002R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006 "}, d2 = {"Lcom/gunes/tv/EpgParser;", "", "<init>", "()V", "dateFormats", "", "Ljava/text/SimpleDateFormat;", "fetchXmlText", "", "epgUrl", "headers", "", "context", "Landroid/content/Context;", "(Ljava/lang/String;Ljava/util/Map;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "parseNowNext", "Lcom/gunes/tv/EpgParser$EpgResult;", "xmlText", "nowMillis", "", "cleanProgramText", "raw", "maxLen", "", "safeParseDate", "Ljava/util/Date;", "value", "normalizeForMatch", TvContractCompat.PARAM_INPUT, "ProgramSlot", "NowNext", "EpgResult", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class EpgParser {
    public static final int $stable = 8;
    private final List<SimpleDateFormat> dateFormats;

    public EpgParser() {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyyMMddHHmmss Z", Locale.US);
        simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
        Unit unit = Unit.INSTANCE;
        SimpleDateFormat simpleDateFormat2 = new SimpleDateFormat("yyyyMMddHHmmss XXX", Locale.US);
        simpleDateFormat2.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
        Unit unit2 = Unit.INSTANCE;
        SimpleDateFormat simpleDateFormat3 = new SimpleDateFormat("yyyyMMddHHmmss", Locale.US);
        simpleDateFormat3.setTimeZone(TimeZone.getDefault());
        Unit unit3 = Unit.INSTANCE;
        SimpleDateFormat simpleDateFormat4 = new SimpleDateFormat("yyyyMMddHHmm Z", Locale.US);
        simpleDateFormat4.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
        Unit unit4 = Unit.INSTANCE;
        SimpleDateFormat simpleDateFormat5 = new SimpleDateFormat("yyyyMMddHHmm", Locale.US);
        simpleDateFormat5.setTimeZone(TimeZone.getDefault());
        Unit unit5 = Unit.INSTANCE;
        this.dateFormats = CollectionsKt.listOf((Object[]) new SimpleDateFormat[]{simpleDateFormat, simpleDateFormat2, simpleDateFormat3, simpleDateFormat4, simpleDateFormat5});
    }

    /* JADX INFO: compiled from: EpgParser.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u0016\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001BE\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\n\u0010\u000bJ\u000b\u0010\u0014\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0018\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003JM\u0010\u001a\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001e\u001a\u00020\u001fHÖ\u0001J\t\u0010 \u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\rR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\rR\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\r¨\u0006!"}, d2 = {"Lcom/gunes/tv/EpgParser$ProgramSlot;", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "startMillis", "", "endMillis", "description", "category", "subTitle", "<init>", "(Ljava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getTitle", "()Ljava/lang/String;", "getStartMillis", "()J", "getEndMillis", "getDescription", "getCategory", "getSubTitle", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class ProgramSlot {
        public static final int $stable = 0;
        private final String category;
        private final String description;
        private final long endMillis;
        private final long startMillis;
        private final String subTitle;
        private final String title;

        public static /* synthetic */ ProgramSlot copy$default(ProgramSlot programSlot, String str, long j, long j2, String str2, String str3, String str4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = programSlot.title;
            }
            if ((i & 2) != 0) {
                j = programSlot.startMillis;
            }
            if ((i & 4) != 0) {
                j2 = programSlot.endMillis;
            }
            if ((i & 8) != 0) {
                str2 = programSlot.description;
            }
            if ((i & 16) != 0) {
                str3 = programSlot.category;
            }
            if ((i & 32) != 0) {
                str4 = programSlot.subTitle;
            }
            String str5 = str4;
            String str6 = str2;
            long j3 = j2;
            return programSlot.copy(str, j, j3, str6, str3, str5);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final long getStartMillis() {
            return this.startMillis;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final long getEndMillis() {
            return this.endMillis;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getCategory() {
            return this.category;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final String getSubTitle() {
            return this.subTitle;
        }

        public final ProgramSlot copy(String title, long startMillis, long endMillis, String description, String category, String subTitle) {
            return new ProgramSlot(title, startMillis, endMillis, description, category, subTitle);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ProgramSlot)) {
                return false;
            }
            ProgramSlot programSlot = (ProgramSlot) other;
            return Intrinsics.areEqual(this.title, programSlot.title) && this.startMillis == programSlot.startMillis && this.endMillis == programSlot.endMillis && Intrinsics.areEqual(this.description, programSlot.description) && Intrinsics.areEqual(this.category, programSlot.category) && Intrinsics.areEqual(this.subTitle, programSlot.subTitle);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (((((str == null ? 0 : str.hashCode()) * 31) + Long.hashCode(this.startMillis)) * 31) + Long.hashCode(this.endMillis)) * 31;
            String str2 = this.description;
            int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
            String str3 = this.category;
            int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
            String str4 = this.subTitle;
            return iHashCode3 + (str4 != null ? str4.hashCode() : 0);
        }

        public String toString() {
            return "ProgramSlot(title=" + this.title + ", startMillis=" + this.startMillis + ", endMillis=" + this.endMillis + ", description=" + this.description + ", category=" + this.category + ", subTitle=" + this.subTitle + ")";
        }

        public ProgramSlot(String str, long j, long j2, String str2, String str3, String str4) {
            this.title = str;
            this.startMillis = j;
            this.endMillis = j2;
            this.description = str2;
            this.category = str3;
            this.subTitle = str4;
        }

        public /* synthetic */ ProgramSlot(String str, long j, long j2, String str2, String str3, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, j, j2, (i & 8) != 0 ? null : str2, (i & 16) != 0 ? null : str3, (i & 32) != 0 ? null : str4);
        }

        public final String getTitle() {
            return this.title;
        }

        public final long getStartMillis() {
            return this.startMillis;
        }

        public final long getEndMillis() {
            return this.endMillis;
        }

        public final String getDescription() {
            return this.description;
        }

        public final String getCategory() {
            return this.category;
        }

        public final String getSubTitle() {
            return this.subTitle;
        }
    }

    /* JADX INFO: compiled from: EpgParser.kt */
    @Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\b\u001b\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001BU\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u000b\u0010\fJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0010J\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0010J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0010J\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0010Jb\u0010\u001e\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\u001fJ\u0013\u0010 \u001a\u00020!2\b\u0010\"\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010#\u001a\u00020$HÖ\u0001J\t\u0010%\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u000f\u0010\u0010R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000eR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u0013\u0010\u0010R\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000eR\u0015\u0010\t\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u0015\u0010\u0010R\u0015\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u0016\u0010\u0010¨\u0006&"}, d2 = {"Lcom/gunes/tv/EpgParser$NowNext;", "", "nowTitle", "", "nowEndMillis", "", "nextTitle", "nowStartMillis", "nowDescription", "nextStartMillis", "nextEndMillis", "<init>", "(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;)V", "getNowTitle", "()Ljava/lang/String;", "getNowEndMillis", "()Ljava/lang/Long;", "Ljava/lang/Long;", "getNextTitle", "getNowStartMillis", "getNowDescription", "getNextStartMillis", "getNextEndMillis", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "(Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;)Lcom/gunes/tv/EpgParser$NowNext;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class NowNext {
        public static final int $stable = 0;
        private final Long nextEndMillis;
        private final Long nextStartMillis;
        private final String nextTitle;
        private final String nowDescription;
        private final Long nowEndMillis;
        private final Long nowStartMillis;
        private final String nowTitle;

        public static /* synthetic */ NowNext copy$default(NowNext nowNext, String str, Long l, String str2, Long l2, String str3, Long l3, Long l4, int i, Object obj) {
            if ((i & 1) != 0) {
                str = nowNext.nowTitle;
            }
            if ((i & 2) != 0) {
                l = nowNext.nowEndMillis;
            }
            if ((i & 4) != 0) {
                str2 = nowNext.nextTitle;
            }
            if ((i & 8) != 0) {
                l2 = nowNext.nowStartMillis;
            }
            if ((i & 16) != 0) {
                str3 = nowNext.nowDescription;
            }
            if ((i & 32) != 0) {
                l3 = nowNext.nextStartMillis;
            }
            if ((i & 64) != 0) {
                l4 = nowNext.nextEndMillis;
            }
            Long l5 = l3;
            Long l6 = l4;
            String str4 = str3;
            String str5 = str2;
            return nowNext.copy(str, l, str5, l2, str4, l5, l6);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getNowTitle() {
            return this.nowTitle;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Long getNowEndMillis() {
            return this.nowEndMillis;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final String getNextTitle() {
            return this.nextTitle;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Long getNowStartMillis() {
            return this.nowStartMillis;
        }

        /* JADX INFO: renamed from: component5, reason: from getter */
        public final String getNowDescription() {
            return this.nowDescription;
        }

        /* JADX INFO: renamed from: component6, reason: from getter */
        public final Long getNextStartMillis() {
            return this.nextStartMillis;
        }

        /* JADX INFO: renamed from: component7, reason: from getter */
        public final Long getNextEndMillis() {
            return this.nextEndMillis;
        }

        public final NowNext copy(String nowTitle, Long nowEndMillis, String nextTitle, Long nowStartMillis, String nowDescription, Long nextStartMillis, Long nextEndMillis) {
            return new NowNext(nowTitle, nowEndMillis, nextTitle, nowStartMillis, nowDescription, nextStartMillis, nextEndMillis);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NowNext)) {
                return false;
            }
            NowNext nowNext = (NowNext) other;
            return Intrinsics.areEqual(this.nowTitle, nowNext.nowTitle) && Intrinsics.areEqual(this.nowEndMillis, nowNext.nowEndMillis) && Intrinsics.areEqual(this.nextTitle, nowNext.nextTitle) && Intrinsics.areEqual(this.nowStartMillis, nowNext.nowStartMillis) && Intrinsics.areEqual(this.nowDescription, nowNext.nowDescription) && Intrinsics.areEqual(this.nextStartMillis, nowNext.nextStartMillis) && Intrinsics.areEqual(this.nextEndMillis, nowNext.nextEndMillis);
        }

        public int hashCode() {
            String str = this.nowTitle;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            Long l = this.nowEndMillis;
            int iHashCode2 = (iHashCode + (l == null ? 0 : l.hashCode())) * 31;
            String str2 = this.nextTitle;
            int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
            Long l2 = this.nowStartMillis;
            int iHashCode4 = (iHashCode3 + (l2 == null ? 0 : l2.hashCode())) * 31;
            String str3 = this.nowDescription;
            int iHashCode5 = (iHashCode4 + (str3 == null ? 0 : str3.hashCode())) * 31;
            Long l3 = this.nextStartMillis;
            int iHashCode6 = (iHashCode5 + (l3 == null ? 0 : l3.hashCode())) * 31;
            Long l4 = this.nextEndMillis;
            return iHashCode6 + (l4 != null ? l4.hashCode() : 0);
        }

        public String toString() {
            return "NowNext(nowTitle=" + this.nowTitle + ", nowEndMillis=" + this.nowEndMillis + ", nextTitle=" + this.nextTitle + ", nowStartMillis=" + this.nowStartMillis + ", nowDescription=" + this.nowDescription + ", nextStartMillis=" + this.nextStartMillis + ", nextEndMillis=" + this.nextEndMillis + ")";
        }

        public NowNext(String str, Long l, String str2, Long l2, String str3, Long l3, Long l4) {
            this.nowTitle = str;
            this.nowEndMillis = l;
            this.nextTitle = str2;
            this.nowStartMillis = l2;
            this.nowDescription = str3;
            this.nextStartMillis = l3;
            this.nextEndMillis = l4;
        }

        public /* synthetic */ NowNext(String str, Long l, String str2, Long l2, String str3, Long l3, Long l4, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, l, str2, (i & 8) != 0 ? null : l2, (i & 16) != 0 ? null : str3, (i & 32) != 0 ? null : l3, (i & 64) != 0 ? null : l4);
        }

        public final String getNowTitle() {
            return this.nowTitle;
        }

        public final Long getNowEndMillis() {
            return this.nowEndMillis;
        }

        public final String getNextTitle() {
            return this.nextTitle;
        }

        public final Long getNowStartMillis() {
            return this.nowStartMillis;
        }

        public final String getNowDescription() {
            return this.nowDescription;
        }

        public final Long getNextStartMillis() {
            return this.nextStartMillis;
        }

        public final Long getNextEndMillis() {
            return this.nextEndMillis;
        }
    }

    /* JADX INFO: compiled from: EpgParser.kt */
    @Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001BS\u0012\u0012\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003\u0012\u0018\u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u00070\u0003\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0003\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\u0004\b\f\u0010\rJ\u0015\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003HÆ\u0003J\u001b\u0010\u0016\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u00070\u0003HÆ\u0003J\u0015\u0010\u0017\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u0010\u0010\u0018\u001a\u0004\u0018\u00010\u000bHÆ\u0003¢\u0006\u0002\u0010\u0013Jb\u0010\u0019\u001a\u00020\u00002\u0014\b\u0002\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u00032\u001a\b\u0002\u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u00070\u00032\u0014\b\u0002\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000bHÆ\u0001¢\u0006\u0002\u0010\u001aJ\u0013\u0010\u001b\u001a\u00020\u001c2\b\u0010\u001d\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001e\u001a\u00020\u001fHÖ\u0001J\t\u0010 \u001a\u00020\u0004HÖ\u0001R\u001d\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR#\u0010\u0006\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u00070\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u001d\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000fR\u0015\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\n\n\u0002\u0010\u0014\u001a\u0004\b\u0012\u0010\u0013¨\u0006!"}, d2 = {"Lcom/gunes/tv/EpgParser$EpgResult;", "", "nowNextByChannelId", "", "", "Lcom/gunes/tv/EpgParser$NowNext;", "scheduleByChannelId", "", "Lcom/gunes/tv/EpgParser$ProgramSlot;", "displayNameToChannelIdNormalized", "earliestNowEndMillis", "", "<init>", "(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/lang/Long;)V", "getNowNextByChannelId", "()Ljava/util/Map;", "getScheduleByChannelId", "getDisplayNameToChannelIdNormalized", "getEarliestNowEndMillis", "()Ljava/lang/Long;", "Ljava/lang/Long;", "component1", "component2", "component3", "component4", "copy", "(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/lang/Long;)Lcom/gunes/tv/EpgParser$EpgResult;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class EpgResult {
        public static final int $stable = 8;
        private final Map<String, String> displayNameToChannelIdNormalized;
        private final Long earliestNowEndMillis;
        private final Map<String, NowNext> nowNextByChannelId;
        private final Map<String, List<ProgramSlot>> scheduleByChannelId;

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ EpgResult copy$default(EpgResult epgResult, Map map, Map map2, Map map3, Long l, int i, Object obj) {
            if ((i & 1) != 0) {
                map = epgResult.nowNextByChannelId;
            }
            if ((i & 2) != 0) {
                map2 = epgResult.scheduleByChannelId;
            }
            if ((i & 4) != 0) {
                map3 = epgResult.displayNameToChannelIdNormalized;
            }
            if ((i & 8) != 0) {
                l = epgResult.earliestNowEndMillis;
            }
            return epgResult.copy(map, map2, map3, l);
        }

        public final Map<String, NowNext> component1() {
            return this.nowNextByChannelId;
        }

        public final Map<String, List<ProgramSlot>> component2() {
            return this.scheduleByChannelId;
        }

        public final Map<String, String> component3() {
            return this.displayNameToChannelIdNormalized;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final Long getEarliestNowEndMillis() {
            return this.earliestNowEndMillis;
        }

        public final EpgResult copy(Map<String, NowNext> nowNextByChannelId, Map<String, ? extends List<ProgramSlot>> scheduleByChannelId, Map<String, String> displayNameToChannelIdNormalized, Long earliestNowEndMillis) {
            Intrinsics.checkNotNullParameter(nowNextByChannelId, "nowNextByChannelId");
            Intrinsics.checkNotNullParameter(scheduleByChannelId, "scheduleByChannelId");
            Intrinsics.checkNotNullParameter(displayNameToChannelIdNormalized, "displayNameToChannelIdNormalized");
            return new EpgResult(nowNextByChannelId, scheduleByChannelId, displayNameToChannelIdNormalized, earliestNowEndMillis);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof EpgResult)) {
                return false;
            }
            EpgResult epgResult = (EpgResult) other;
            return Intrinsics.areEqual(this.nowNextByChannelId, epgResult.nowNextByChannelId) && Intrinsics.areEqual(this.scheduleByChannelId, epgResult.scheduleByChannelId) && Intrinsics.areEqual(this.displayNameToChannelIdNormalized, epgResult.displayNameToChannelIdNormalized) && Intrinsics.areEqual(this.earliestNowEndMillis, epgResult.earliestNowEndMillis);
        }

        public int hashCode() {
            int iHashCode = ((((this.nowNextByChannelId.hashCode() * 31) + this.scheduleByChannelId.hashCode()) * 31) + this.displayNameToChannelIdNormalized.hashCode()) * 31;
            Long l = this.earliestNowEndMillis;
            return iHashCode + (l == null ? 0 : l.hashCode());
        }

        public String toString() {
            return "EpgResult(nowNextByChannelId=" + this.nowNextByChannelId + ", scheduleByChannelId=" + this.scheduleByChannelId + ", displayNameToChannelIdNormalized=" + this.displayNameToChannelIdNormalized + ", earliestNowEndMillis=" + this.earliestNowEndMillis + ")";
        }

        /* JADX WARN: Multi-variable type inference failed */
        public EpgResult(Map<String, NowNext> nowNextByChannelId, Map<String, ? extends List<ProgramSlot>> scheduleByChannelId, Map<String, String> displayNameToChannelIdNormalized, Long l) {
            Intrinsics.checkNotNullParameter(nowNextByChannelId, "nowNextByChannelId");
            Intrinsics.checkNotNullParameter(scheduleByChannelId, "scheduleByChannelId");
            Intrinsics.checkNotNullParameter(displayNameToChannelIdNormalized, "displayNameToChannelIdNormalized");
            this.nowNextByChannelId = nowNextByChannelId;
            this.scheduleByChannelId = scheduleByChannelId;
            this.displayNameToChannelIdNormalized = displayNameToChannelIdNormalized;
            this.earliestNowEndMillis = l;
        }

        public final Map<String, NowNext> getNowNextByChannelId() {
            return this.nowNextByChannelId;
        }

        public final Map<String, List<ProgramSlot>> getScheduleByChannelId() {
            return this.scheduleByChannelId;
        }

        public final Map<String, String> getDisplayNameToChannelIdNormalized() {
            return this.displayNameToChannelIdNormalized;
        }

        public final Long getEarliestNowEndMillis() {
            return this.earliestNowEndMillis;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object fetchXmlText$default(EpgParser epgParser, String str, Map map, Context context, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            map = null;
        }
        if ((i & 4) != 0) {
            context = null;
        }
        return epgParser.fetchXmlText(str, map, context, continuation);
    }

    /* JADX INFO: renamed from: com.gunes.tv.EpgParser$fetchXmlText$2, reason: invalid class name */
    /* JADX INFO: compiled from: EpgParser.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.EpgParser$fetchXmlText$2", f = "EpgParser.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ Context $context;
        final /* synthetic */ String $epgUrl;
        final /* synthetic */ Map<String, String> $headers;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(String str, Context context, Map<String, String> map, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$epgUrl = str;
            this.$context = context;
            this.$headers = map;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$epgUrl, this.$context, this.$headers, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code duplicated, block: B:26:0x007c A[Catch: Exception -> 0x01fb, TryCatch #4 {Exception -> 0x01fb, blocks: (B:7:0x0021, B:10:0x0033, B:13:0x003d, B:15:0x0045, B:17:0x004d, B:19:0x0053, B:22:0x005a, B:24:0x0069, B:27:0x0084, B:29:0x0091, B:31:0x009a, B:33:0x00a5, B:38:0x00ae, B:39:0x00b1, B:30:0x0094, B:26:0x007c, B:41:0x00b3, B:43:0x00bb, B:44:0x00c6, B:47:0x00d2, B:49:0x00ef, B:51:0x00fc, B:53:0x0109, B:55:0x0112, B:57:0x011d, B:62:0x0124, B:63:0x0127, B:54:0x010c, B:50:0x00f9, B:104:0x01fa, B:56:0x0114, B:60:0x0122, B:32:0x009c, B:36:0x00ac), top: B:119:0x0021, inners: #1, #3, #8, #10 }] */
        /* JADX WARN: Code duplicated, block: B:83:0x01b9 A[Catch: all -> 0x01f1, TryCatch #0 {all -> 0x01f1, blocks: (B:75:0x0184, B:77:0x019c, B:79:0x01a2, B:81:0x01ad, B:84:0x01c1, B:86:0x01ce, B:88:0x01d7, B:90:0x01e2, B:96:0x01ed, B:97:0x01f0, B:87:0x01d1, B:83:0x01b9, B:89:0x01d9, B:94:0x01eb), top: B:112:0x0184, inners: #7, #9 }] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            HttpURLConnection httpURLConnection;
            String text;
            ContentResolver contentResolver;
            GZIPInputStream gZIPInputStreamOpenInputStream;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            String string = StringsKt.trim((CharSequence) this.$epgUrl).toString();
            if (string.length() == 0) {
                return null;
            }
            try {
                if (!StringsKt.startsWith(string, "http://", true) && !StringsKt.startsWith(string, "https://", true)) {
                    if (StringsKt.startsWith(string, "content://", true)) {
                        Uri uri = Uri.parse(string);
                        Context context = this.$context;
                        if (context != null && (contentResolver = context.getContentResolver()) != null && (gZIPInputStreamOpenInputStream = contentResolver.openInputStream(uri)) != null) {
                            String lowerCase = string.toLowerCase(Locale.ROOT);
                            Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
                            if (StringsKt.endsWith$default(lowerCase, ".gz", false, 2, (Object) null)) {
                                gZIPInputStreamOpenInputStream = new GZIPInputStream(gZIPInputStreamOpenInputStream);
                            } else {
                                String lowerCase2 = string.toLowerCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(lowerCase2, "toLowerCase(...)");
                                if (StringsKt.contains$default((CharSequence) lowerCase2, (CharSequence) ".gz", false, 2, (Object) null)) {
                                    gZIPInputStreamOpenInputStream = new GZIPInputStream(gZIPInputStreamOpenInputStream);
                                }
                            }
                            Reader inputStreamReader = new InputStreamReader(gZIPInputStreamOpenInputStream, Charsets.UTF_8);
                            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                            try {
                                text = TextStreamsKt.readText(bufferedReader);
                                CloseableKt.closeFinally(bufferedReader, null);
                            } catch (Throwable th) {
                                try {
                                    throw th;
                                } catch (Throwable th2) {
                                    CloseableKt.closeFinally(bufferedReader, th);
                                    throw th2;
                                }
                            }
                        }
                        return null;
                    }
                    if (StringsKt.startsWith(string, "file://", true)) {
                        string = string.substring(7);
                        Intrinsics.checkNotNullExpressionValue(string, "substring(...)");
                    }
                    File file = new File(string);
                    if (!file.exists()) {
                        return null;
                    }
                    FileInputStream fileInputStream = new FileInputStream(file);
                    String name = file.getName();
                    Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                    String lowerCase3 = name.toLowerCase(Locale.ROOT);
                    Intrinsics.checkNotNullExpressionValue(lowerCase3, "toLowerCase(...)");
                    Reader inputStreamReader2 = new InputStreamReader(StringsKt.endsWith$default(lowerCase3, ".gz", false, 2, (Object) null) ? new GZIPInputStream(fileInputStream) : fileInputStream, Charsets.UTF_8);
                    BufferedReader bufferedReader2 = inputStreamReader2 instanceof BufferedReader ? (BufferedReader) inputStreamReader2 : new BufferedReader(inputStreamReader2, 8192);
                    try {
                        text = TextStreamsKt.readText(bufferedReader2);
                        CloseableKt.closeFinally(bufferedReader2, null);
                    } catch (Throwable th3) {
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            CloseableKt.closeFinally(bufferedReader2, th3);
                            throw th4;
                        }
                    }
                    return text;
                }
                try {
                    URLConnection uRLConnectionOpenConnection = new URL(string).openConnection();
                    Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
                    httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
                    Map<String, String> map = this.$headers;
                    httpURLConnection.setConnectTimeout(15000);
                    httpURLConnection.setReadTimeout(25000);
                    httpURLConnection.setInstanceFollowRedirects(true);
                    httpURLConnection.setRequestMethod(ShareTarget.METHOD_GET);
                    if (map != null) {
                        for (Map.Entry<String, String> entry : map.entrySet()) {
                            String key = entry.getKey();
                            String value = entry.getValue();
                            if (!StringsKt.isBlank(key) && !StringsKt.isBlank(value)) {
                                httpURLConnection.setRequestProperty(key, value);
                            }
                        }
                    }
                    try {
                        GZIPInputStream inputStream = httpURLConnection.getInputStream();
                        Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
                        String lowerCase4 = string.toLowerCase(Locale.ROOT);
                        Intrinsics.checkNotNullExpressionValue(lowerCase4, "toLowerCase(...)");
                        if (!StringsKt.endsWith$default(lowerCase4, ".gz", false, 2, (Object) null)) {
                            String contentEncoding = httpURLConnection.getContentEncoding();
                            if (contentEncoding != null) {
                                String lowerCase5 = contentEncoding.toLowerCase(Locale.ROOT);
                                Intrinsics.checkNotNullExpressionValue(lowerCase5, "toLowerCase(...)");
                                if (lowerCase5 != null && StringsKt.contains$default((CharSequence) lowerCase5, (CharSequence) "gzip", false, 2, (Object) null)) {
                                    inputStream = new GZIPInputStream(inputStream);
                                }
                            }
                        } else {
                            inputStream = new GZIPInputStream(inputStream);
                        }
                        Reader inputStreamReader3 = new InputStreamReader(inputStream, Charsets.UTF_8);
                        BufferedReader bufferedReader3 = inputStreamReader3 instanceof BufferedReader ? (BufferedReader) inputStreamReader3 : new BufferedReader(inputStreamReader3, 8192);
                        try {
                            String text2 = TextStreamsKt.readText(bufferedReader3);
                            CloseableKt.closeFinally(bufferedReader3, null);
                            try {
                                httpURLConnection.disconnect();
                            } catch (Exception unused) {
                            }
                            return text2;
                        } catch (Throwable th5) {
                            try {
                                throw th5;
                            } catch (Throwable th6) {
                                CloseableKt.closeFinally(bufferedReader3, th5);
                                throw th6;
                            }
                        }
                    } catch (Throwable th7) {
                        th = th7;
                        if (httpURLConnection != null) {
                            try {
                                httpURLConnection.disconnect();
                            } catch (Exception unused2) {
                            }
                        }
                        throw th;
                    }
                } catch (Throwable th8) {
                    th = th8;
                    httpURLConnection = null;
                }
            } catch (Exception e) {
                e.printStackTrace();
                return null;
            }
        }
    }

    public final Object fetchXmlText(String str, Map<String, String> map, Context context, Continuation<? super String> continuation) {
        return BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(str, context, map, null), continuation);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:57:0x0143 A[PHI: r20 r21
      0x0143: PHI (r20v2 java.lang.String) = 
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v0 java.lang.String)
      (r20v4 java.lang.String)
     binds: [B:54:0x013a, B:56:0x0140, B:98:0x01e1, B:88:0x01c0, B:90:0x01c3, B:94:0x01cf, B:79:0x019e, B:81:0x01a1, B:86:0x01af, B:85:0x01ad, B:70:0x0181, B:72:0x0184, B:76:0x018f, B:66:0x016e, B:59:0x014c, B:61:0x014f, B:63:0x0160, B:64:0x0162, B:9:0x0071] A[DONT_GENERATE, DONT_INLINE]
      0x0143: PHI (r21v6 java.lang.String) = 
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v3 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
      (r21v1 java.lang.String)
     binds: [B:54:0x013a, B:56:0x0140, B:98:0x01e1, B:88:0x01c0, B:90:0x01c3, B:94:0x01cf, B:79:0x019e, B:81:0x01a1, B:86:0x01af, B:85:0x01ad, B:70:0x0181, B:72:0x0184, B:76:0x018f, B:66:0x016e, B:59:0x014c, B:61:0x014f, B:63:0x0160, B:64:0x0162, B:9:0x0071] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final EpgResult parseNowNext(String xmlText, long nowMillis) throws XmlPullParserException, IOException {
        Date stop;
        Date start;
        Date start2;
        Date stop2;
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        Candidate candidate;
        String string;
        Intrinsics.checkNotNullParameter(xmlText, "xmlText");
        Date date = new Date(nowMillis);
        HashMap map = new HashMap(256);
        HashMap map2 = new HashMap(256);
        HashMap map3 = new HashMap(256);
        HashMap map4 = new HashMap(256);
        HashMap map5 = new HashMap(256);
        XmlPullParser xmlPullParserNewPullParser = Xml.newPullParser();
        xmlPullParserNewPullParser.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", false);
        byte[] bytes = xmlText.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        xmlPullParserNewPullParser.setInput(new ByteArrayInputStream(bytes), null);
        int eventType = xmlPullParserNewPullParser.getEventType();
        String attributeValue = null;
        Date dateSafeParseDate = null;
        Date dateSafeParseDate2 = null;
        String attributeValue2 = null;
        String strCleanProgramText = null;
        String strNextText = null;
        String strCleanProgramText2 = null;
        String strCleanProgramText3 = null;
        while (eventType != 1) {
            String name = xmlPullParserNewPullParser.getName();
            HashMap map6 = map;
            HashMap map7 = map2;
            HashMap map8 = map5;
            if (eventType != 2) {
                if (eventType == 3) {
                    if (Intrinsics.areEqual(name, TvContractCompat.PARAM_CHANNEL)) {
                        attributeValue2 = null;
                    } else if (Intrinsics.areEqual(name, "programme")) {
                        String str6 = attributeValue;
                        if (str6 != null && !StringsKt.isBlank(str6) && dateSafeParseDate != null && dateSafeParseDate2 != null) {
                            String str7 = (strNextText == null || (string = StringsKt.trim((CharSequence) strNextText).toString()) == null || string.length() <= 0) ? null : string;
                            Candidate candidate2 = new Candidate(str7, dateSafeParseDate, dateSafeParseDate2, strCleanProgramText);
                            HashMap map9 = map8;
                            Object obj = map9.get(attributeValue);
                            if (obj == null) {
                                obj = (List) new ArrayList();
                                map9.put(attributeValue, obj);
                            }
                            ((List) obj).add(new ProgramSlot(str7, dateSafeParseDate.getTime(), dateSafeParseDate2.getTime(), strCleanProgramText, strCleanProgramText2, strCleanProgramText3));
                            if (!date.before(dateSafeParseDate) && date.before(dateSafeParseDate2)) {
                                Candidate candidate3 = (Candidate) map3.get(attributeValue);
                                if (candidate3 == null || (candidate3.getStart() != null && dateSafeParseDate.after(candidate3.getStart()))) {
                                    map3.put(attributeValue, candidate2);
                                }
                            } else if (dateSafeParseDate.after(date) && ((candidate = (Candidate) map4.get(attributeValue)) == null || (candidate.getStart() != null && dateSafeParseDate.before(candidate.getStart())))) {
                                map4.put(attributeValue, candidate2);
                            }
                        }
                        attributeValue = null;
                        dateSafeParseDate = null;
                        dateSafeParseDate2 = null;
                        strCleanProgramText = null;
                        strNextText = null;
                        strCleanProgramText2 = null;
                        strCleanProgramText3 = null;
                    }
                }
                str = strCleanProgramText;
                strCleanProgramText = str;
            } else {
                str = strCleanProgramText;
                if (name != null) {
                    switch (name.hashCode()) {
                        case -1473756021:
                            if (name.equals("sub-title") && attributeValue != null && ((str2 = strCleanProgramText3) == null || StringsKt.isBlank(str2))) {
                                strCleanProgramText3 = cleanProgramText(xmlPullParserNewPullParser.nextText(), ConscryptStatsLog.TLS_HANDSHAKE_REPORTED__CIPHER_SUITE__TLS_PSK_WITH_AES_128_CBC_SHA);
                            }
                            strCleanProgramText = str;
                            break;
                        case -968778980:
                            if (name.equals("programme")) {
                                attributeValue = xmlPullParserNewPullParser.getAttributeValue(null, TvContractCompat.PARAM_CHANNEL);
                                String attributeValue3 = xmlPullParserNewPullParser.getAttributeValue(null, "start");
                                dateSafeParseDate = attributeValue3 != null ? safeParseDate(attributeValue3) : null;
                                String attributeValue4 = xmlPullParserNewPullParser.getAttributeValue(null, "stop");
                                dateSafeParseDate2 = attributeValue4 != null ? safeParseDate(attributeValue4) : null;
                                strCleanProgramText = null;
                                strNextText = null;
                                strCleanProgramText2 = null;
                                strCleanProgramText3 = null;
                            } else {
                                strCleanProgramText = str;
                            }
                            break;
                        case 3079825:
                            if (name.equals("desc") && attributeValue != null && ((str3 = str) == null || StringsKt.isBlank(str3))) {
                                strCleanProgramText = cleanProgramText(xmlPullParserNewPullParser.nextText(), 320);
                            }
                            strCleanProgramText = str;
                            break;
                        case 50511102:
                            if (name.equals("category") && attributeValue != null && ((str4 = strCleanProgramText2) == null || StringsKt.isBlank(str4))) {
                                strCleanProgramText2 = cleanProgramText(xmlPullParserNewPullParser.nextText(), 64);
                            }
                            strCleanProgramText = str;
                            break;
                        case 110371416:
                            if (name.equals(TvContractCompat.ProgramColumns.COLUMN_TITLE) && attributeValue != null && ((str5 = strNextText) == null || StringsKt.isBlank(str5))) {
                                strNextText = xmlPullParserNewPullParser.nextText();
                                strCleanProgramText = str;
                            }
                            strCleanProgramText = str;
                            break;
                        case 738950403:
                            if (name.equals(TvContractCompat.PARAM_CHANNEL)) {
                                attributeValue2 = xmlPullParserNewPullParser.getAttributeValue(null, "id");
                            }
                            strCleanProgramText = str;
                            break;
                        case 1568910518:
                            if (name.equals("display-name") && attributeValue2 != null) {
                                String strNormalizeForMatch = normalizeForMatch(xmlPullParserNewPullParser.nextText());
                                if (!StringsKt.isBlank(strNormalizeForMatch)) {
                                    map7.put(strNormalizeForMatch, attributeValue2);
                                }
                            }
                            strCleanProgramText = str;
                            break;
                        default:
                            strCleanProgramText = str;
                            break;
                    }
                } else {
                    strCleanProgramText = str;
                }
            }
            eventType = xmlPullParserNewPullParser.next();
            map = map6;
            map2 = map7;
            map5 = map8;
        }
        HashMap map10 = map;
        HashMap map11 = map2;
        HashMap map12 = map5;
        HashSet hashSet = new HashSet(map3.keySet().size() + map4.keySet().size());
        hashSet.addAll(map3.keySet());
        hashSet.addAll(map4.keySet());
        Iterator it = hashSet.iterator();
        Intrinsics.checkNotNullExpressionValue(it, "iterator(...)");
        Long lValueOf = null;
        while (it.hasNext()) {
            Object next = it.next();
            Intrinsics.checkNotNullExpressionValue(next, "next(...)");
            String str8 = (String) next;
            Candidate candidate4 = (Candidate) map3.get(str8);
            Candidate candidate5 = (Candidate) map4.get(str8);
            Long lValueOf2 = (candidate4 == null || (stop2 = candidate4.getStop()) == null) ? null : Long.valueOf(stop2.getTime());
            if (lValueOf2 != null) {
                lValueOf = lValueOf == null ? lValueOf2 : Long.valueOf(Math.min(lValueOf.longValue(), lValueOf2.longValue()));
            }
            map10.put(str8, new NowNext(candidate4 != null ? candidate4.getTitle() : null, lValueOf2, candidate5 != null ? candidate5.getTitle() : null, (candidate4 == null || (start2 = candidate4.getStart()) == null) ? null : Long.valueOf(start2.getTime()), candidate4 != null ? candidate4.getDescription() : null, (candidate5 == null || (start = candidate5.getStart()) == null) ? null : Long.valueOf(start.getTime()), (candidate5 == null || (stop = candidate5.getStop()) == null) ? null : Long.valueOf(stop.getTime())));
        }
        HashMap map13 = new HashMap(map12.size());
        for (Map.Entry entry : map12.entrySet()) {
            map13.put((String) entry.getKey(), CollectionsKt.sortedWith((List) entry.getValue(), new Comparator() { // from class: com.gunes.tv.EpgParser$parseNowNext$$inlined$sortedBy$1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // java.util.Comparator
                public final int compare(T t, T t2) {
                    return ComparisonsKt.compareValues(Long.valueOf(((EpgParser.ProgramSlot) t).getStartMillis()), Long.valueOf(((EpgParser.ProgramSlot) t2).getStartMillis()));
                }
            }));
        }
        return new EpgResult(map10, map13, map11, lValueOf);
    }

    /* JADX INFO: compiled from: EpgParser.kt */
    @Metadata(d1 = {"\u0000)\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002*\u0001\u0000\b\u008a\b\u0018\u00002\u00020\u0001B1\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\b\u0010\tJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0011\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003J>\u0010\u0014\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u0015J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u001aHÖ\u0001J\t\u0010\u001b\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000b¨\u0006\u001c"}, d2 = {"com/gunes/tv/EpgParser$parseNowNext$Candidate", "", TvContractCompat.ProgramColumns.COLUMN_TITLE, "", "start", "Ljava/util/Date;", "stop", "description", "<init>", "(Ljava/lang/String;Ljava/util/Date;Ljava/util/Date;Ljava/lang/String;)V", "getTitle", "()Ljava/lang/String;", "getStart", "()Ljava/util/Date;", "getStop", "getDescription", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/String;Ljava/util/Date;Ljava/util/Date;Ljava/lang/String;)Lcom/gunes/tv/EpgParser$parseNowNext$Candidate;", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class Candidate {
        private final String description;
        private final Date start;
        private final Date stop;
        private final String title;

        public static /* synthetic */ Candidate copy$default(Candidate candidate, String str, Date date, Date date2, String str2, int i, Object obj) {
            if ((i & 1) != 0) {
                str = candidate.title;
            }
            if ((i & 2) != 0) {
                date = candidate.start;
            }
            if ((i & 4) != 0) {
                date2 = candidate.stop;
            }
            if ((i & 8) != 0) {
                str2 = candidate.description;
            }
            return candidate.copy(str, date, date2, str2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final String getTitle() {
            return this.title;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final Date getStart() {
            return this.start;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final Date getStop() {
            return this.stop;
        }

        /* JADX INFO: renamed from: component4, reason: from getter */
        public final String getDescription() {
            return this.description;
        }

        public final Candidate copy(String title, Date start, Date stop, String description) {
            return new Candidate(title, start, stop, description);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Candidate)) {
                return false;
            }
            Candidate candidate = (Candidate) other;
            return Intrinsics.areEqual(this.title, candidate.title) && Intrinsics.areEqual(this.start, candidate.start) && Intrinsics.areEqual(this.stop, candidate.stop) && Intrinsics.areEqual(this.description, candidate.description);
        }

        public int hashCode() {
            String str = this.title;
            int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
            Date date = this.start;
            int iHashCode2 = (iHashCode + (date == null ? 0 : date.hashCode())) * 31;
            Date date2 = this.stop;
            int iHashCode3 = (iHashCode2 + (date2 == null ? 0 : date2.hashCode())) * 31;
            String str2 = this.description;
            return iHashCode3 + (str2 != null ? str2.hashCode() : 0);
        }

        public String toString() {
            return "Candidate(title=" + this.title + ", start=" + this.start + ", stop=" + this.stop + ", description=" + this.description + ")";
        }

        public Candidate(String str, Date date, Date date2, String str2) {
            this.title = str;
            this.start = date;
            this.stop = date2;
            this.description = str2;
        }

        public /* synthetic */ Candidate(String str, Date date, Date date2, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
            this(str, date, date2, (i & 8) != 0 ? null : str2);
        }

        public final String getTitle() {
            return this.title;
        }

        public final Date getStart() {
            return this.start;
        }

        public final Date getStop() {
            return this.stop;
        }

        public final String getDescription() {
            return this.description;
        }
    }

    private final String cleanProgramText(String raw, int maxLen) {
        String str = raw;
        if (str == null || StringsKt.isBlank(str)) {
            return null;
        }
        String string = StringsKt.trim((CharSequence) new Regex("\\s+").replace(str, " ")).toString();
        if (string.length() == 0) {
            return null;
        }
        if (string.length() <= maxLen) {
            return string;
        }
        String strSubstring = string.substring(0, maxLen - 1);
        Intrinsics.checkNotNullExpressionValue(strSubstring, "substring(...)");
        return StringsKt.trimEnd((CharSequence) strSubstring).toString() + "…";
    }

    private final Date safeParseDate(String value) {
        String string = StringsKt.trim((CharSequence) value).toString();
        if (string.length() == 0) {
            return null;
        }
        Iterator<SimpleDateFormat> it = this.dateFormats.iterator();
        while (it.hasNext()) {
            try {
                Date date = it.next().parse(string);
                if (date != null) {
                    return date;
                }
            } catch (Exception unused) {
            }
        }
        return null;
    }

    private final String normalizeForMatch(String input) {
        return EpgDataStore.INSTANCE.normalizeForMatch(input);
    }
}

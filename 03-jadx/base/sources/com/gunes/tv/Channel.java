package com.gunes.tv;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.google.android.gms.common.internal.ImagesContract;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\r\n\u0002\u0010$\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\bA\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B\u0091\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0003\u0012\u0016\b\u0002\u0010\u0015\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0016\u0012\b\b\u0002\u0010\u0017\u001a\u00020\u0018\u0012\n\b\u0002\u0010\u0019\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u0003\u0012\u0010\b\u0002\u0010\u001c\u001a\n\u0012\u0004\u0012\u00020\u001e\u0018\u00010\u001d¢\u0006\u0004\b\u001f\u0010 J\t\u0010E\u001a\u00020\u0003HÆ\u0003J\t\u0010F\u001a\u00020\u0003HÆ\u0003J\t\u0010G\u001a\u00020\u0003HÆ\u0003J\t\u0010H\u001a\u00020\u0003HÆ\u0003J\t\u0010I\u001a\u00020\bHÆ\u0003J\u000b\u0010J\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010K\u001a\u00020\u0003HÆ\u0003J\u000b\u0010L\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010M\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010N\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010O\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010P\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010Q\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010R\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010S\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010T\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010U\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0017\u0010V\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0016HÆ\u0003J\t\u0010W\u001a\u00020\u0018HÆ\u0003J\u000b\u0010X\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010Y\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010Z\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0011\u0010[\u001a\n\u0012\u0004\u0012\u00020\u001e\u0018\u00010\u001dHÆ\u0003J¡\u0002\u0010\\\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\n\u001a\u00020\u00032\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00032\u0016\b\u0002\u0010\u0015\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u00162\b\b\u0002\u0010\u0017\u001a\u00020\u00182\n\b\u0002\u0010\u0019\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u00032\u0010\b\u0002\u0010\u001c\u001a\n\u0012\u0004\u0012\u00020\u001e\u0018\u00010\u001dHÆ\u0001J\u0006\u0010]\u001a\u00020\bJ\u0013\u0010^\u001a\u00020\u00182\b\u0010_\u001a\u0004\u0018\u00010`HÖ\u0003J\t\u0010a\u001a\u00020\bHÖ\u0001J\t\u0010b\u001a\u00020\u0003HÖ\u0001J\u0016\u0010c\u001a\u00020d2\u0006\u0010e\u001a\u00020f2\u0006\u0010g\u001a\u00020\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b#\u0010\"R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b$\u0010\"R\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b%\u0010\"R\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b&\u0010'\"\u0004\b(\u0010)R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b*\u0010\"R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b+\u0010\"R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b,\u0010\"R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b-\u0010\"R\u0013\u0010\r\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b.\u0010\"R\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b/\u0010\"R\u0013\u0010\u000f\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b0\u0010\"R\u0013\u0010\u0010\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b1\u0010\"R\u0013\u0010\u0011\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b2\u0010\"R\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b3\u0010\"R\u0013\u0010\u0013\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b4\u0010\"R\u0013\u0010\u0014\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b5\u0010\"R\u001f\u0010\u0015\u001a\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0016¢\u0006\b\n\u0000\u001a\u0004\b6\u00107R\u001a\u0010\u0017\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0017\u00108\"\u0004\b9\u0010:R\u001c\u0010\u0019\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b;\u0010\"\"\u0004\b<\u0010=R\"\u0010\u001a\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u0014\n\u0000\u0012\u0004\b>\u0010?\u001a\u0004\b@\u0010\"\"\u0004\bA\u0010=R\u0013\u0010\u001b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\bB\u0010\"R\u0019\u0010\u001c\u001a\n\u0012\u0004\u0012\u00020\u001e\u0018\u00010\u001d¢\u0006\b\n\u0000\u001a\u0004\bC\u0010D¨\u0006h"}, d2 = {"Lcom/gunes/tv/Channel;", "Landroid/os/Parcelable;", "id", "", "name", ImagesContract.URL, "country", "p", "", TvContractCompat.Channels.Logo.CONTENT_DIRECTORY, "category", "userAgent", "referrer", "origin", "stream_type", "youtube_channel_id", "tvgId", "group", "cookie", "drmLicenseType", "drmLicenseUrl", "drmKeyRequestProperties", "", "isFavorite", "", "currentEpg", "currentEpgFull", "macPortalUrl", "backupSources", "", "Lcom/gunes/tv/ChannelStreamSource;", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V", "getId", "()Ljava/lang/String;", "getName", "getUrl", "getCountry", "getP", "()I", "setP", "(I)V", "getLogo", "getCategory", "getUserAgent", "getReferrer", "getOrigin", "getStream_type", "getYoutube_channel_id", "getTvgId", "getGroup", "getCookie", "getDrmLicenseType", "getDrmLicenseUrl", "getDrmKeyRequestProperties", "()Ljava/util/Map;", "()Z", "setFavorite", "(Z)V", "getCurrentEpg", "setCurrentEpg", "(Ljava/lang/String;)V", "getCurrentEpgFull$annotations", "()V", "getCurrentEpgFull", "setCurrentEpgFull", "getMacPortalUrl", "getBackupSources", "()Ljava/util/List;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "component14", "component15", "component16", "component17", "component18", "component19", "component20", "component21", "component22", "component23", "copy", "describeContents", "equals", "other", "", "hashCode", "toString", "writeToParcel", "", "dest", "Landroid/os/Parcel;", "flags", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class Channel implements Parcelable {
    public static final int $stable = 8;
    public static final Parcelable.Creator<Channel> CREATOR = new Creator();
    private final List<ChannelStreamSource> backupSources;
    private final String category;
    private final String cookie;
    private final String country;
    private String currentEpg;
    private transient String currentEpgFull;
    private final Map<String, String> drmKeyRequestProperties;
    private final String drmLicenseType;
    private final String drmLicenseUrl;
    private final String group;
    private final String id;
    private boolean isFavorite;
    private final String logo;
    private final String macPortalUrl;
    private final String name;
    private final String origin;
    private int p;
    private final String referrer;
    private final String stream_type;
    private final String tvgId;
    private final String url;
    private final String userAgent;
    private final String youtube_channel_id;

    /* JADX INFO: compiled from: MainActivity.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    public static final class Creator implements Parcelable.Creator<Channel> {
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final Channel createFromParcel(Parcel parcel) {
            LinkedHashMap linkedHashMap;
            ArrayList arrayList;
            Intrinsics.checkNotNullParameter(parcel, "parcel");
            String string = parcel.readString();
            String string2 = parcel.readString();
            String string3 = parcel.readString();
            String string4 = parcel.readString();
            int i = parcel.readInt();
            String string5 = parcel.readString();
            String string6 = parcel.readString();
            String string7 = parcel.readString();
            String string8 = parcel.readString();
            String string9 = parcel.readString();
            String string10 = parcel.readString();
            String string11 = parcel.readString();
            String string12 = parcel.readString();
            String string13 = parcel.readString();
            String string14 = parcel.readString();
            String string15 = parcel.readString();
            String string16 = parcel.readString();
            if (parcel.readInt() == 0) {
                linkedHashMap = null;
            } else {
                int i2 = parcel.readInt();
                linkedHashMap = new LinkedHashMap(i2);
                int i3 = 0;
                while (i3 != i2) {
                    linkedHashMap.put(parcel.readString(), parcel.readString());
                    i3++;
                    i2 = i2;
                }
            }
            LinkedHashMap linkedHashMap2 = linkedHashMap;
            boolean z = parcel.readInt() != 0;
            String string17 = parcel.readString();
            String string18 = parcel.readString();
            boolean z2 = z;
            if (parcel.readInt() == 0) {
                arrayList = null;
            } else {
                int i4 = parcel.readInt();
                arrayList = new ArrayList(i4);
                int i5 = 0;
                while (i5 != i4) {
                    arrayList.add(ChannelStreamSource.CREATOR.createFromParcel(parcel));
                    i5++;
                    i4 = i4;
                }
            }
            return new Channel(string, string2, string3, string4, i, string5, string6, string7, string8, string9, string10, string11, string12, string13, string14, string15, string16, linkedHashMap2, z2, string17, null, string18, arrayList, 1048576, null);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final Channel[] newArray(int i) {
            return new Channel[i];
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Channel copy$default(Channel channel, String str, String str2, String str3, String str4, int i, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, String str13, String str14, String str15, String str16, Map map, boolean z, String str17, String str18, String str19, List list, int i2, Object obj) {
        List list2;
        String str20;
        String str21 = (i2 & 1) != 0 ? channel.id : str;
        String str22 = (i2 & 2) != 0 ? channel.name : str2;
        String str23 = (i2 & 4) != 0 ? channel.url : str3;
        String str24 = (i2 & 8) != 0 ? channel.country : str4;
        int i3 = (i2 & 16) != 0 ? channel.p : i;
        String str25 = (i2 & 32) != 0 ? channel.logo : str5;
        String str26 = (i2 & 64) != 0 ? channel.category : str6;
        String str27 = (i2 & 128) != 0 ? channel.userAgent : str7;
        String str28 = (i2 & 256) != 0 ? channel.referrer : str8;
        String str29 = (i2 & 512) != 0 ? channel.origin : str9;
        String str30 = (i2 & 1024) != 0 ? channel.stream_type : str10;
        String str31 = (i2 & 2048) != 0 ? channel.youtube_channel_id : str11;
        String str32 = (i2 & 4096) != 0 ? channel.tvgId : str12;
        String str33 = (i2 & 8192) != 0 ? channel.group : str13;
        String str34 = str21;
        String str35 = (i2 & 16384) != 0 ? channel.cookie : str14;
        String str36 = (i2 & 32768) != 0 ? channel.drmLicenseType : str15;
        String str37 = (i2 & 65536) != 0 ? channel.drmLicenseUrl : str16;
        Map map2 = (i2 & 131072) != 0 ? channel.drmKeyRequestProperties : map;
        boolean z2 = (i2 & 262144) != 0 ? channel.isFavorite : z;
        String str38 = (i2 & 524288) != 0 ? channel.currentEpg : str17;
        String str39 = (i2 & 1048576) != 0 ? channel.currentEpgFull : str18;
        String str40 = (i2 & 2097152) != 0 ? channel.macPortalUrl : str19;
        if ((i2 & 4194304) != 0) {
            str20 = str40;
            list2 = channel.backupSources;
        } else {
            list2 = list;
            str20 = str40;
        }
        return channel.copy(str34, str22, str23, str24, i3, str25, str26, str27, str28, str29, str30, str31, str32, str33, str35, str36, str37, map2, z2, str38, str39, str20, list2);
    }

    public static /* synthetic */ void getCurrentEpgFull$annotations() {
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getId() {
        return this.id;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final String getOrigin() {
        return this.origin;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final String getStream_type() {
        return this.stream_type;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final String getYoutube_channel_id() {
        return this.youtube_channel_id;
    }

    /* JADX INFO: renamed from: component13, reason: from getter */
    public final String getTvgId() {
        return this.tvgId;
    }

    /* JADX INFO: renamed from: component14, reason: from getter */
    public final String getGroup() {
        return this.group;
    }

    /* JADX INFO: renamed from: component15, reason: from getter */
    public final String getCookie() {
        return this.cookie;
    }

    /* JADX INFO: renamed from: component16, reason: from getter */
    public final String getDrmLicenseType() {
        return this.drmLicenseType;
    }

    /* JADX INFO: renamed from: component17, reason: from getter */
    public final String getDrmLicenseUrl() {
        return this.drmLicenseUrl;
    }

    public final Map<String, String> component18() {
        return this.drmKeyRequestProperties;
    }

    /* JADX INFO: renamed from: component19, reason: from getter */
    public final boolean getIsFavorite() {
        return this.isFavorite;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component20, reason: from getter */
    public final String getCurrentEpg() {
        return this.currentEpg;
    }

    /* JADX INFO: renamed from: component21, reason: from getter */
    public final String getCurrentEpgFull() {
        return this.currentEpgFull;
    }

    /* JADX INFO: renamed from: component22, reason: from getter */
    public final String getMacPortalUrl() {
        return this.macPortalUrl;
    }

    public final List<ChannelStreamSource> component23() {
        return this.backupSources;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getUrl() {
        return this.url;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getCountry() {
        return this.country;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final int getP() {
        return this.p;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getLogo() {
        return this.logo;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getCategory() {
        return this.category;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getUserAgent() {
        return this.userAgent;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final String getReferrer() {
        return this.referrer;
    }

    public final Channel copy(String id, String name, String url, String country, int p, String logo, String category, String userAgent, String referrer, String origin, String stream_type, String youtube_channel_id, String tvgId, String group, String cookie, String drmLicenseType, String drmLicenseUrl, Map<String, String> drmKeyRequestProperties, boolean isFavorite, String currentEpg, String currentEpgFull, String macPortalUrl, List<ChannelStreamSource> backupSources) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(country, "country");
        Intrinsics.checkNotNullParameter(category, "category");
        return new Channel(id, name, url, country, p, logo, category, userAgent, referrer, origin, stream_type, youtube_channel_id, tvgId, group, cookie, drmLicenseType, drmLicenseUrl, drmKeyRequestProperties, isFavorite, currentEpg, currentEpgFull, macPortalUrl, backupSources);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Channel)) {
            return false;
        }
        Channel channel = (Channel) other;
        return Intrinsics.areEqual(this.id, channel.id) && Intrinsics.areEqual(this.name, channel.name) && Intrinsics.areEqual(this.url, channel.url) && Intrinsics.areEqual(this.country, channel.country) && this.p == channel.p && Intrinsics.areEqual(this.logo, channel.logo) && Intrinsics.areEqual(this.category, channel.category) && Intrinsics.areEqual(this.userAgent, channel.userAgent) && Intrinsics.areEqual(this.referrer, channel.referrer) && Intrinsics.areEqual(this.origin, channel.origin) && Intrinsics.areEqual(this.stream_type, channel.stream_type) && Intrinsics.areEqual(this.youtube_channel_id, channel.youtube_channel_id) && Intrinsics.areEqual(this.tvgId, channel.tvgId) && Intrinsics.areEqual(this.group, channel.group) && Intrinsics.areEqual(this.cookie, channel.cookie) && Intrinsics.areEqual(this.drmLicenseType, channel.drmLicenseType) && Intrinsics.areEqual(this.drmLicenseUrl, channel.drmLicenseUrl) && Intrinsics.areEqual(this.drmKeyRequestProperties, channel.drmKeyRequestProperties) && this.isFavorite == channel.isFavorite && Intrinsics.areEqual(this.currentEpg, channel.currentEpg) && Intrinsics.areEqual(this.currentEpgFull, channel.currentEpgFull) && Intrinsics.areEqual(this.macPortalUrl, channel.macPortalUrl) && Intrinsics.areEqual(this.backupSources, channel.backupSources);
    }

    public int hashCode() {
        int iHashCode = ((((((((this.id.hashCode() * 31) + this.name.hashCode()) * 31) + this.url.hashCode()) * 31) + this.country.hashCode()) * 31) + Integer.hashCode(this.p)) * 31;
        String str = this.logo;
        int iHashCode2 = (((iHashCode + (str == null ? 0 : str.hashCode())) * 31) + this.category.hashCode()) * 31;
        String str2 = this.userAgent;
        int iHashCode3 = (iHashCode2 + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.referrer;
        int iHashCode4 = (iHashCode3 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.origin;
        int iHashCode5 = (iHashCode4 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.stream_type;
        int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
        String str6 = this.youtube_channel_id;
        int iHashCode7 = (iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31;
        String str7 = this.tvgId;
        int iHashCode8 = (iHashCode7 + (str7 == null ? 0 : str7.hashCode())) * 31;
        String str8 = this.group;
        int iHashCode9 = (iHashCode8 + (str8 == null ? 0 : str8.hashCode())) * 31;
        String str9 = this.cookie;
        int iHashCode10 = (iHashCode9 + (str9 == null ? 0 : str9.hashCode())) * 31;
        String str10 = this.drmLicenseType;
        int iHashCode11 = (iHashCode10 + (str10 == null ? 0 : str10.hashCode())) * 31;
        String str11 = this.drmLicenseUrl;
        int iHashCode12 = (iHashCode11 + (str11 == null ? 0 : str11.hashCode())) * 31;
        Map<String, String> map = this.drmKeyRequestProperties;
        int iHashCode13 = (((iHashCode12 + (map == null ? 0 : map.hashCode())) * 31) + Boolean.hashCode(this.isFavorite)) * 31;
        String str12 = this.currentEpg;
        int iHashCode14 = (iHashCode13 + (str12 == null ? 0 : str12.hashCode())) * 31;
        String str13 = this.currentEpgFull;
        int iHashCode15 = (iHashCode14 + (str13 == null ? 0 : str13.hashCode())) * 31;
        String str14 = this.macPortalUrl;
        int iHashCode16 = (iHashCode15 + (str14 == null ? 0 : str14.hashCode())) * 31;
        List<ChannelStreamSource> list = this.backupSources;
        return iHashCode16 + (list != null ? list.hashCode() : 0);
    }

    public String toString() {
        return "Channel(id=" + this.id + ", name=" + this.name + ", url=" + this.url + ", country=" + this.country + ", p=" + this.p + ", logo=" + this.logo + ", category=" + this.category + ", userAgent=" + this.userAgent + ", referrer=" + this.referrer + ", origin=" + this.origin + ", stream_type=" + this.stream_type + ", youtube_channel_id=" + this.youtube_channel_id + ", tvgId=" + this.tvgId + ", group=" + this.group + ", cookie=" + this.cookie + ", drmLicenseType=" + this.drmLicenseType + ", drmLicenseUrl=" + this.drmLicenseUrl + ", drmKeyRequestProperties=" + this.drmKeyRequestProperties + ", isFavorite=" + this.isFavorite + ", currentEpg=" + this.currentEpg + ", currentEpgFull=" + this.currentEpgFull + ", macPortalUrl=" + this.macPortalUrl + ", backupSources=" + this.backupSources + ")";
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel dest, int flags) {
        Intrinsics.checkNotNullParameter(dest, "dest");
        dest.writeString(this.id);
        dest.writeString(this.name);
        dest.writeString(this.url);
        dest.writeString(this.country);
        dest.writeInt(this.p);
        dest.writeString(this.logo);
        dest.writeString(this.category);
        dest.writeString(this.userAgent);
        dest.writeString(this.referrer);
        dest.writeString(this.origin);
        dest.writeString(this.stream_type);
        dest.writeString(this.youtube_channel_id);
        dest.writeString(this.tvgId);
        dest.writeString(this.group);
        dest.writeString(this.cookie);
        dest.writeString(this.drmLicenseType);
        dest.writeString(this.drmLicenseUrl);
        Map<String, String> map = this.drmKeyRequestProperties;
        if (map == null) {
            dest.writeInt(0);
        } else {
            dest.writeInt(1);
            dest.writeInt(map.size());
            for (Map.Entry<String, String> entry : map.entrySet()) {
                dest.writeString(entry.getKey());
                dest.writeString(entry.getValue());
            }
        }
        dest.writeInt(this.isFavorite ? 1 : 0);
        dest.writeString(this.currentEpg);
        dest.writeString(this.macPortalUrl);
        List<ChannelStreamSource> list = this.backupSources;
        if (list == null) {
            dest.writeInt(0);
            return;
        }
        dest.writeInt(1);
        dest.writeInt(list.size());
        Iterator<ChannelStreamSource> it = list.iterator();
        while (it.hasNext()) {
            it.next().writeToParcel(dest, flags);
        }
    }

    public Channel(String id, String name, String url, String country, int i, String str, String category, String str2, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, Map<String, String> map, boolean z, String str12, String str13, String str14, List<ChannelStreamSource> list) {
        Intrinsics.checkNotNullParameter(id, "id");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(country, "country");
        Intrinsics.checkNotNullParameter(category, "category");
        this.id = id;
        this.name = name;
        this.url = url;
        this.country = country;
        this.p = i;
        this.logo = str;
        this.category = category;
        this.userAgent = str2;
        this.referrer = str3;
        this.origin = str4;
        this.stream_type = str5;
        this.youtube_channel_id = str6;
        this.tvgId = str7;
        this.group = str8;
        this.cookie = str9;
        this.drmLicenseType = str10;
        this.drmLicenseUrl = str11;
        this.drmKeyRequestProperties = map;
        this.isFavorite = z;
        this.currentEpg = str12;
        this.currentEpgFull = str13;
        this.macPortalUrl = str14;
        this.backupSources = list;
    }

    public final String getId() {
        return this.id;
    }

    public final String getName() {
        return this.name;
    }

    public final String getUrl() {
        return this.url;
    }

    public final String getCountry() {
        return this.country;
    }

    public final int getP() {
        return this.p;
    }

    public final void setP(int i) {
        this.p = i;
    }

    public final String getLogo() {
        return this.logo;
    }

    public final String getCategory() {
        return this.category;
    }

    public final String getUserAgent() {
        return this.userAgent;
    }

    public final String getReferrer() {
        return this.referrer;
    }

    public final String getOrigin() {
        return this.origin;
    }

    public final String getStream_type() {
        return this.stream_type;
    }

    public final String getYoutube_channel_id() {
        return this.youtube_channel_id;
    }

    public final String getTvgId() {
        return this.tvgId;
    }

    public final String getGroup() {
        return this.group;
    }

    public final String getCookie() {
        return this.cookie;
    }

    public final String getDrmLicenseType() {
        return this.drmLicenseType;
    }

    public final String getDrmLicenseUrl() {
        return this.drmLicenseUrl;
    }

    public final Map<String, String> getDrmKeyRequestProperties() {
        return this.drmKeyRequestProperties;
    }

    public final boolean isFavorite() {
        return this.isFavorite;
    }

    public final void setFavorite(boolean z) {
        this.isFavorite = z;
    }

    public final String getCurrentEpg() {
        return this.currentEpg;
    }

    public final void setCurrentEpg(String str) {
        this.currentEpg = str;
    }

    public final String getCurrentEpgFull() {
        return this.currentEpgFull;
    }

    public final void setCurrentEpgFull(String str) {
        this.currentEpgFull = str;
    }

    public final String getMacPortalUrl() {
        return this.macPortalUrl;
    }

    public /* synthetic */ Channel(String str, String str2, String str3, String str4, int i, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, String str13, String str14, String str15, String str16, Map map, boolean z, String str17, String str18, String str19, List list, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, str3, str4, i, str5, str6, (i2 & 128) != 0 ? null : str7, (i2 & 256) != 0 ? null : str8, (i2 & 512) != 0 ? null : str9, (i2 & 1024) != 0 ? null : str10, (i2 & 2048) != 0 ? null : str11, (i2 & 4096) != 0 ? null : str12, (i2 & 8192) != 0 ? null : str13, (i2 & 16384) != 0 ? null : str14, (32768 & i2) != 0 ? null : str15, (65536 & i2) != 0 ? null : str16, (131072 & i2) != 0 ? null : map, (262144 & i2) != 0 ? false : z, (524288 & i2) != 0 ? null : str17, (1048576 & i2) != 0 ? null : str18, (2097152 & i2) != 0 ? null : str19, (i2 & 4194304) != 0 ? CollectionsKt.emptyList() : list);
    }

    public final List<ChannelStreamSource> getBackupSources() {
        return this.backupSources;
    }
}

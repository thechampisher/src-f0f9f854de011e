package com.gunes.tv;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0010\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003\u001a\u0010\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003¨\u0006\u0005"}, d2 = {"safeBackupSources", "", "Lcom/gunes/tv/ChannelStreamSource;", "Lcom/gunes/tv/Channel;", "allStreamSources", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class MainActivityKt {
    public static final List<ChannelStreamSource> safeBackupSources(Channel channel) {
        Intrinsics.checkNotNullParameter(channel, "<this>");
        List<ChannelStreamSource> backupSources = channel.getBackupSources();
        return backupSources == null ? CollectionsKt.emptyList() : backupSources;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x009b  */
    /* JADX WARN: Code duplicated, block: B:33:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:41:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:48:0x00e2  */
    public static final List<ChannelStreamSource> allStreamSources(Channel channel) {
        String cookie;
        Intrinsics.checkNotNullParameter(channel, "<this>");
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        String string = StringsKt.trim((CharSequence) channel.getUrl()).toString();
        if (string.length() > 0) {
            hashSet.add(string);
            arrayList.add(new ChannelStreamSource(string, null, channel.getUserAgent(), channel.getReferrer(), channel.getOrigin(), channel.getCookie()));
        }
        for (ChannelStreamSource channelStreamSource : safeBackupSources(channel)) {
            String string2 = StringsKt.trim((CharSequence) channelStreamSource.getUrl()).toString();
            if (string2.length() > 0 && hashSet.add(string2)) {
                String label = channelStreamSource.getLabel();
                String str = (label == null || StringsKt.isBlank(label)) ? null : label;
                String userAgent = channelStreamSource.getUserAgent();
                if (userAgent == null) {
                    userAgent = channel.getUserAgent();
                } else {
                    if (StringsKt.isBlank(userAgent)) {
                        userAgent = null;
                    }
                    if (userAgent == null) {
                        userAgent = channel.getUserAgent();
                    }
                }
                String str2 = userAgent;
                String referrer = channelStreamSource.getReferrer();
                if (referrer == null) {
                    referrer = channel.getReferrer();
                } else {
                    if (StringsKt.isBlank(referrer)) {
                        referrer = null;
                    }
                    if (referrer == null) {
                        referrer = channel.getReferrer();
                    }
                }
                String str3 = referrer;
                String origin = channelStreamSource.getOrigin();
                if (origin == null) {
                    origin = channel.getOrigin();
                } else {
                    if (StringsKt.isBlank(origin)) {
                        origin = null;
                    }
                    if (origin == null) {
                        origin = channel.getOrigin();
                    }
                }
                String str4 = origin;
                String cookie2 = channelStreamSource.getCookie();
                if (cookie2 == null) {
                    cookie = channel.getCookie();
                } else {
                    cookie = StringsKt.isBlank(cookie2) ? null : cookie2;
                    if (cookie == null) {
                        cookie = channel.getCookie();
                    }
                }
                arrayList.add(new ChannelStreamSource(string2, str, str2, str3, str4, cookie));
            }
        }
        return arrayList;
    }
}

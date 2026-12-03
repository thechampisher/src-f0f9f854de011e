package com.gunes.tv;

import android.content.Context;
import android.util.Log;
import android.view.View;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.media3.common.PlaybackException;
import androidx.media3.common.Player;
import androidx.media3.exoplayer.DefaultLoadControl;
import androidx.media3.exoplayer.DefaultRenderersFactory;
import androidx.media3.exoplayer.ExoPlayer;
import androidx.media3.exoplayer.trackselection.DefaultTrackSelector;
import androidx.media3.ui.PlayerView;
import androidx.tvprovider.media.tv.TvContractCompat;
import com.bumptech.glide.Glide;
import com.google.common.net.HttpHeaders;
import com.google.gson.reflect.TypeToken;
import com.gunes.tv.databinding.FragmentChannelListBinding;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import org.mozilla.geckoview.WebRequestError;

/* JADX INFO: compiled from: ChannelListFragmentPreview.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000*\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0010$\n\u0002\b\u0007\u001a\u000e\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\u0000\u001a\u001e\u0010\u0003\u001a\u00020\u0004*\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u00012\b\b\u0002\u0010\u0006\u001a\u00020\u0007H\u0001\u001a2\u0010\b\u001a\u001a\u0012\u0004\u0012\u00020\n\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u000b0\t*\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u0001H\u0083@¢\u0006\u0002\u0010\f\u001a2\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n0\u000b2\u0006\u0010\u0005\u001a\u00020\u00012\u0014\u0010\u000e\u001a\u0010\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\n\u0018\u00010\u000bH\u0002\u001a\f\u0010\u000f\u001a\u00020\u0004*\u00020\u0002H\u0003\u001a\f\u0010\u0010\u001a\u00020\u0004*\u00020\u0002H\u0000\u001a\f\u0010\u0011\u001a\u00020\u0004*\u00020\u0002H\u0000¨\u0006\u0012"}, d2 = {"findInitialPreviewChannel", "Lcom/gunes/tv/Channel;", "Lcom/gunes/tv/ChannelListFragment;", "setupLivePreview", "", TvContractCompat.PARAM_CHANNEL, "debounceMs", "", "resolvePreviewStream", "Lkotlin/Pair;", "", "", "(Lcom/gunes/tv/ChannelListFragment;Lcom/gunes/tv/Channel;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "buildPreviewHeaders", "customHeaders", "ensurePreviewPlayerInitialized", "stopLivePreview", "releaseLivePreview", "app_release"}, k = 2, mv = {2, 2, 0}, xi = 48)
public final class ChannelListFragmentPreviewKt {

    /* JADX INFO: renamed from: com.gunes.tv.ChannelListFragmentPreviewKt$resolvePreviewStream$1, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelListFragmentPreview.kt */
    @Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelListFragmentPreviewKt", f = "ChannelListFragmentPreview.kt", i = {0, 0, 0, 0}, l = {WebRequestError.ERROR_BAD_HSTS_CERT}, m = "resolvePreviewStream", n = {"$this$resolvePreviewStream", TvContractCompat.PARAM_CHANNEL, "rawUrl", "extraHeaders"}, s = {"L$0", "L$1", "L$2", "L$3"}, v = 1)
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return ChannelListFragmentPreviewKt.resolvePreviewStream(null, null, this);
        }
    }

    public static final Channel findInitialPreviewChannel(ChannelListFragment channelListFragment) {
        Object next;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Object obj = null;
        if (channelListFragment.getAllChannels$app_release().isEmpty()) {
            return null;
        }
        String lastPlayedChannelId = channelListFragment.getPlayerViewModel$app_release().getLastPlayedChannelId();
        String str = lastPlayedChannelId;
        if (str != null && !StringsKt.isBlank(str)) {
            Iterator<T> it = channelListFragment.getAllChannels$app_release().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(((Channel) next).getId(), lastPlayedChannelId));
            Channel channel = (Channel) next;
            if (channel != null) {
                return channel;
            }
        }
        try {
            String string = channelListFragment.requireContext().getSharedPreferences("recently_watched", 0).getString(channelListFragment.getRECENTLY_WATCHED_KEY(), null);
            String str2 = string;
            if (str2 != null && !StringsKt.isBlank(str2)) {
                List list = (List) channelListFragment.getGson().fromJson(string, new TypeToken<List<? extends Channel>>() { // from class: com.gunes.tv.ChannelListFragmentPreviewKt$findInitialPreviewChannel$recents$1
                }.getType());
                Channel channel2 = list != null ? (Channel) CollectionsKt.firstOrNull(list) : null;
                if (channel2 != null) {
                    for (Object obj2 : channelListFragment.getAllChannels$app_release()) {
                        if (Intrinsics.areEqual(((Channel) obj2).getId(), channel2.getId())) {
                            obj = obj2;
                            break;
                        }
                    }
                    Channel channel3 = (Channel) obj;
                    if (channel3 != null) {
                        return channel3;
                    }
                }
            }
        } catch (Exception e) {
            Log.w("ChannelPreview", "Son izlenen kanal okunamadı: " + e.getMessage());
        }
        return (Channel) CollectionsKt.firstOrNull((List) channelListFragment.getAllChannels$app_release());
    }

    public static /* synthetic */ void setupLivePreview$default(ChannelListFragment channelListFragment, Channel channel, long j, int i, Object obj) {
        if ((i & 2) != 0) {
            j = 0;
        }
        setupLivePreview(channelListFragment, channel, j);
    }

    public static final void setupLivePreview(final ChannelListFragment channelListFragment, final Channel channel, long j) {
        ExoPlayer previewPlayer$app_release;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        Intrinsics.checkNotNullParameter(channel, "channel");
        if (!channelListFragment.isAdded() || channelListFragment.get_binding() == null) {
            return;
        }
        Channel currentPreviewChannel$app_release = channelListFragment.getCurrentPreviewChannel();
        boolean zAreEqual = Intrinsics.areEqual(currentPreviewChannel$app_release != null ? currentPreviewChannel$app_release.getId() : null, channel.getId());
        channelListFragment.setCurrentPreviewChannel$app_release(channel);
        String str = channelListFragment.getChannelEpgCache$app_release().get(channel.getId());
        if (str == null) {
            str = "Canlı Akış Devam Ediyor";
        }
        channelListFragment.getBinding$app_release().tvPreviewChannelEpg.setText(channel.getName() + " — " + str);
        channelListFragment.getBinding$app_release().btnPreviewFullscreen.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelListFragmentPreviewKt$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelListFragmentChannelsKt.handleChannelClick(channelListFragment, channel);
            }
        });
        channelListFragment.getBinding$app_release().liveMiniPlayerCard.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.ChannelListFragmentPreviewKt$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ChannelListFragmentChannelsKt.handleChannelClick(channelListFragment, channel);
            }
        });
        String logo = channel.getLogo();
        if (logo != null && logo.length() != 0) {
            Glide.with(channelListFragment).load(channel.getLogo()).into(channelListFragment.getBinding$app_release().ivPreviewBackdrop);
        }
        if (zAreEqual && (previewPlayer$app_release = channelListFragment.getPreviewPlayer()) != null && previewPlayer$app_release.isPlaying()) {
            return;
        }
        if (StringsKt.isBlank(channel.getUrl()) || Intrinsics.areEqual(channel.getStream_type(), "youtube")) {
            stopLivePreview(channelListFragment);
            channelListFragment.getBinding$app_release().previewLoadingSpinner.setVisibility(8);
            channelListFragment.getBinding$app_release().tvPreviewStreamInfo.setText("YouTube / Web");
        } else {
            Job previewJob$app_release = channelListFragment.getPreviewJob();
            if (previewJob$app_release != null) {
                Job.DefaultImpls.cancel$default(previewJob$app_release, (CancellationException) null, 1, (Object) null);
            }
            LifecycleOwner viewLifecycleOwner = channelListFragment.getViewLifecycleOwner();
            Intrinsics.checkNotNullExpressionValue(viewLifecycleOwner, "getViewLifecycleOwner(...)");
            channelListFragment.setPreviewJob$app_release(BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(viewLifecycleOwner), Dispatchers.getMain(), null, new AnonymousClass3(j, channelListFragment, channel, null), 2, null));
        }
    }

    /* JADX INFO: renamed from: com.gunes.tv.ChannelListFragmentPreviewKt$setupLivePreview$3, reason: invalid class name */
    /* JADX INFO: compiled from: ChannelListFragmentPreview.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 2, 0}, xi = 48)
    @DebugMetadata(c = "com.gunes.tv.ChannelListFragmentPreviewKt$setupLivePreview$3", f = "ChannelListFragmentPreview.kt", i = {}, l = {106, 113}, m = "invokeSuspend", n = {}, s = {}, v = 1)
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Channel $channel;
        final /* synthetic */ long $debounceMs;
        final /* synthetic */ ChannelListFragment $this_setupLivePreview;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(long j, ChannelListFragment channelListFragment, Channel channel, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$debounceMs = j;
            this.$this_setupLivePreview = channelListFragment;
            this.$channel = channel;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.$debounceMs, this.$this_setupLivePreview, this.$channel, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass3) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Code restructure failed: missing block: B:16:0x006b, code lost:
        
            if (r15 == r0) goto L17;
         */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r15) {
            /*
                Method dump skipped, instruction units count: 471
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.gunes.tv.ChannelListFragmentPreviewKt.AnonymousClass3.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:43:0x00c7 A[PHI: r4 r11 r12 r13
      0x00c7: PHI (r4v1 java.lang.String) = (r4v0 java.lang.String), (r4v0 java.lang.String), (r4v2 java.lang.String), (r4v2 java.lang.String) binds: [B:35:0x00a8, B:37:0x00b4, B:29:0x0096, B:32:0x009e] A[DONT_GENERATE, DONT_INLINE]
      0x00c7: PHI (r11v2 com.gunes.tv.ChannelListFragment) = 
      (r11v0 com.gunes.tv.ChannelListFragment)
      (r11v0 com.gunes.tv.ChannelListFragment)
      (r11v10 com.gunes.tv.ChannelListFragment)
      (r11v10 com.gunes.tv.ChannelListFragment)
     binds: [B:35:0x00a8, B:37:0x00b4, B:29:0x0096, B:32:0x009e] A[DONT_GENERATE, DONT_INLINE]
      0x00c7: PHI (r12v4 com.gunes.tv.Channel) = (r12v0 com.gunes.tv.Channel), (r12v0 com.gunes.tv.Channel), (r12v9 com.gunes.tv.Channel), (r12v9 com.gunes.tv.Channel) binds: [B:35:0x00a8, B:37:0x00b4, B:29:0x0096, B:32:0x009e] A[DONT_GENERATE, DONT_INLINE]
      0x00c7: PHI (r13v11 java.util.Map<java.lang.String, java.lang.String>) = 
      (r13v5 java.util.Map<java.lang.String, java.lang.String>)
      (r13v5 java.util.Map<java.lang.String, java.lang.String>)
      (r13v17 java.util.Map<java.lang.String, java.lang.String>)
      (r13v17 java.util.Map<java.lang.String, java.lang.String>)
     binds: [B:35:0x00a8, B:37:0x00b4, B:29:0x0096, B:32:0x009e] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:7:0x0014  */
    public static final Object resolvePreviewStream(ChannelListFragment channelListFragment, Channel channel, Continuation<? super Pair<String, ? extends Map<String, String>>> continuation) {
        AnonymousClass1 anonymousClass1;
        String string;
        Map<String, String> mapEmptyMap;
        ChannelListFragment channelListFragment2;
        Exception exc;
        Channel channel2;
        String str;
        KoolPlaybackResolveResult koolPlaybackResolveResultResolveKoolPlaybackUrl$default;
        Map<String, String> headers;
        Object objResolveMacStbUrl;
        String str2;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            if ((anonymousClass1.label & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label -= Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = anonymousClass1.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            string = StringsKt.trim((CharSequence) channel.getUrl()).toString();
            mapEmptyMap = MapsKt.emptyMap();
            try {
                if (channel.getMacPortalUrl() != null && (StringsKt.startsWith$default(string, "http://localhost/", false, 2, (Object) null) || StringsKt.contains$default((CharSequence) string, (CharSequence) "/stalker_portal/", false, 2, (Object) null))) {
                    anonymousClass1.L$0 = channelListFragment;
                    anonymousClass1.L$1 = channel;
                    anonymousClass1.L$2 = string;
                    anonymousClass1.L$3 = mapEmptyMap;
                    anonymousClass1.label = 1;
                    objResolveMacStbUrl = MainActivityMacStbKt.resolveMacStbUrl(channel, anonymousClass1);
                    if (objResolveMacStbUrl == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    String str3 = (String) objResolveMacStbUrl;
                    str2 = str3;
                    if (str2 != null) {
                        headers = mapEmptyMap;
                        channel2 = channel;
                        str = string;
                    } else {
                        headers = mapEmptyMap;
                        channel2 = channel;
                        str = string;
                    }
                    return new Pair(PlayerFragmentSetupKt.normalizeLiveStreamUrl(str), MapsKt.plus(buildPreviewHeaders(channel2, channelListFragment.getCustomHeaders$app_release()), headers));
                }
                if (!KoolResolverKt.isMediaHubMxUrl(string) || (koolPlaybackResolveResultResolveKoolPlaybackUrl$default = KoolResolverKt.resolveKoolPlaybackUrl$default(string, null, false, false, 14, null)) == null) {
                    headers = mapEmptyMap;
                    channel2 = channel;
                    str = string;
                } else {
                    String url = koolPlaybackResolveResultResolveKoolPlaybackUrl$default.getUrl();
                    try {
                        headers = koolPlaybackResolveResultResolveKoolPlaybackUrl$default.getHeaders();
                        channel2 = channel;
                        str = url;
                    } catch (Exception e) {
                        e = e;
                        channel2 = channel;
                        str = url;
                        channelListFragment2 = channelListFragment;
                        exc = e;
                        Log.w("ChannelPreview", "Akış çözümlenirken hata: " + exc.getMessage());
                        return new Pair(str, buildPreviewHeaders(channel2, channelListFragment2.getCustomHeaders$app_release()));
                    }
                }
                return new Pair(PlayerFragmentSetupKt.normalizeLiveStreamUrl(str), MapsKt.plus(buildPreviewHeaders(channel2, channelListFragment.getCustomHeaders$app_release()), headers));
            } catch (Exception e2) {
                channelListFragment2 = channelListFragment;
                exc = e2;
                channel2 = channel;
                str = string;
            }
        } else {
            if (i != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            Map<String, String> map = (Map) anonymousClass1.L$3;
            str = (String) anonymousClass1.L$2;
            Channel channel3 = (Channel) anonymousClass1.L$1;
            channelListFragment2 = (ChannelListFragment) anonymousClass1.L$0;
            try {
                ResultKt.throwOnFailure(obj);
                string = str;
                objResolveMacStbUrl = obj;
                channel = channel3;
                mapEmptyMap = map;
                channelListFragment = channelListFragment2;
                String str4 = (String) objResolveMacStbUrl;
                str2 = str4;
                if (str2 != null || StringsKt.isBlank(str2)) {
                    headers = mapEmptyMap;
                    channel2 = channel;
                    str = string;
                } else {
                    Map<String, String> map2 = mapEmptyMap;
                    channel2 = channel;
                    str = str4;
                    headers = map2;
                }
                try {
                    return new Pair(PlayerFragmentSetupKt.normalizeLiveStreamUrl(str), MapsKt.plus(buildPreviewHeaders(channel2, channelListFragment.getCustomHeaders$app_release()), headers));
                } catch (Exception e3) {
                    e = e3;
                    channelListFragment2 = channelListFragment;
                    exc = e;
                    Log.w("ChannelPreview", "Akış çözümlenirken hata: " + exc.getMessage());
                    return new Pair(str, buildPreviewHeaders(channel2, channelListFragment2.getCustomHeaders$app_release()));
                }
            } catch (Exception e4) {
                exc = e4;
                channel2 = channel3;
            }
        }
        Log.w("ChannelPreview", "Akış çözümlenirken hata: " + exc.getMessage());
        return new Pair(str, buildPreviewHeaders(channel2, channelListFragment2.getCustomHeaders$app_release()));
    }

    private static final Map<String, String> buildPreviewHeaders(Channel channel, Map<String, String> map) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (map != null && !map.isEmpty()) {
            linkedHashMap.putAll(map);
        }
        String userAgent = channel.getUserAgent();
        if (userAgent != null) {
            if (StringsKt.isBlank(userAgent)) {
                userAgent = null;
            }
            if (userAgent != null) {
                linkedHashMap.put("User-Agent", userAgent);
            }
        }
        String referrer = channel.getReferrer();
        if (referrer != null) {
            if (StringsKt.isBlank(referrer)) {
                referrer = null;
            }
            if (referrer != null) {
                linkedHashMap.put(HttpHeaders.REFERER, referrer);
            }
        }
        String origin = channel.getOrigin();
        if (origin != null) {
            if (StringsKt.isBlank(origin)) {
                origin = null;
            }
            if (origin != null) {
                linkedHashMap.put(HttpHeaders.ORIGIN, origin);
            }
        }
        String cookie = channel.getCookie();
        if (cookie != null) {
            String str = StringsKt.isBlank(cookie) ? null : cookie;
            if (str != null) {
                linkedHashMap.put(HttpHeaders.COOKIE, str);
            }
        }
        return linkedHashMap;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void ensurePreviewPlayerInitialized(final ChannelListFragment channelListFragment) {
        if (channelListFragment.getPreviewPlayer() != null) {
            return;
        }
        Context contextRequireContext = channelListFragment.requireContext();
        Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext(...)");
        DefaultRenderersFactory enableDecoderFallback = new DefaultRenderersFactory(contextRequireContext).setEnableDecoderFallback(true);
        Intrinsics.checkNotNullExpressionValue(enableDecoderFallback, "setEnableDecoderFallback(...)");
        DefaultLoadControl defaultLoadControlBuild = new DefaultLoadControl.Builder().setBufferDurationsMs(1500, 3500, 1000, 1500).setPrioritizeTimeOverSizeThresholds(true).build();
        Intrinsics.checkNotNullExpressionValue(defaultLoadControlBuild, "build(...)");
        DefaultTrackSelector defaultTrackSelector = new DefaultTrackSelector(contextRequireContext);
        defaultTrackSelector.setParameters(defaultTrackSelector.buildUponParameters().setTrackTypeDisabled(1, true).setMaxVideoSize(1920, 1080).build());
        final ExoPlayer exoPlayerBuild = new ExoPlayer.Builder(contextRequireContext).setRenderersFactory(enableDecoderFallback).setLoadControl(defaultLoadControlBuild).setTrackSelector(defaultTrackSelector).build();
        exoPlayerBuild.setVolume(0.0f);
        exoPlayerBuild.setPlayWhenReady(true);
        exoPlayerBuild.setRepeatMode(0);
        exoPlayerBuild.addListener(new Player.Listener() { // from class: com.gunes.tv.ChannelListFragmentPreviewKt$ensurePreviewPlayerInitialized$1$1
            @Override // androidx.media3.common.Player.Listener
            public void onPlaybackStateChanged(int state) {
                ProgressBar progressBar;
                ProgressBar progressBar2;
                TextView textView;
                TextView textView2;
                TextView textView3;
                ProgressBar progressBar3;
                if (state != 1) {
                    if (state == 2) {
                        FragmentChannelListBinding fragmentChannelListBinding = channelListFragment.get_binding();
                        if (fragmentChannelListBinding == null || (progressBar2 = fragmentChannelListBinding.previewLoadingSpinner) == null) {
                            return;
                        }
                        progressBar2.setVisibility(0);
                        return;
                    }
                    if (state == 3) {
                        FragmentChannelListBinding fragmentChannelListBinding2 = channelListFragment.get_binding();
                        if (fragmentChannelListBinding2 != null && (progressBar3 = fragmentChannelListBinding2.previewLoadingSpinner) != null) {
                            progressBar3.setVisibility(8);
                        }
                        FragmentChannelListBinding fragmentChannelListBinding3 = channelListFragment.get_binding();
                        if (fragmentChannelListBinding3 != null && (textView3 = fragmentChannelListBinding3.tvPreviewBadgeLive) != null) {
                            textView3.setVisibility(0);
                        }
                        int i = exoPlayerBuild.getVideoSize().height;
                        if (i > 0) {
                            FragmentChannelListBinding fragmentChannelListBinding4 = channelListFragment.get_binding();
                            if (fragmentChannelListBinding4 == null || (textView2 = fragmentChannelListBinding4.tvPreviewStreamInfo) == null) {
                                return;
                            }
                            textView2.setText(i + "p · CANLI");
                            return;
                        }
                        FragmentChannelListBinding fragmentChannelListBinding5 = channelListFragment.get_binding();
                        if (fragmentChannelListBinding5 == null || (textView = fragmentChannelListBinding5.tvPreviewStreamInfo) == null) {
                            return;
                        }
                        textView.setText("CANLI");
                        return;
                    }
                    if (state != 4) {
                        return;
                    }
                }
                FragmentChannelListBinding fragmentChannelListBinding6 = channelListFragment.get_binding();
                if (fragmentChannelListBinding6 == null || (progressBar = fragmentChannelListBinding6.previewLoadingSpinner) == null) {
                    return;
                }
                progressBar.setVisibility(8);
            }

            @Override // androidx.media3.common.Player.Listener
            public void onPlayerError(PlaybackException error) {
                TextView textView;
                ProgressBar progressBar;
                Intrinsics.checkNotNullParameter(error, "error");
                Log.w("ChannelPreview", "Önizleme akış hatası: " + error.getMessage());
                FragmentChannelListBinding fragmentChannelListBinding = channelListFragment.get_binding();
                if (fragmentChannelListBinding != null && (progressBar = fragmentChannelListBinding.previewLoadingSpinner) != null) {
                    progressBar.setVisibility(8);
                }
                FragmentChannelListBinding fragmentChannelListBinding2 = channelListFragment.get_binding();
                if (fragmentChannelListBinding2 == null || (textView = fragmentChannelListBinding2.tvPreviewStreamInfo) == null) {
                    return;
                }
                textView.setText("Tıkla ve İzle");
            }
        });
        channelListFragment.setPreviewPlayer$app_release(exoPlayerBuild);
        channelListFragment.getBinding$app_release().liveMiniPlayerView.setPlayer(channelListFragment.getPreviewPlayer());
    }

    public static final void stopLivePreview(ChannelListFragment channelListFragment) {
        ProgressBar progressBar;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        try {
            Job previewJob$app_release = channelListFragment.getPreviewJob();
            if (previewJob$app_release != null) {
                Job.DefaultImpls.cancel$default(previewJob$app_release, (CancellationException) null, 1, (Object) null);
            }
            ExoPlayer previewPlayer$app_release = channelListFragment.getPreviewPlayer();
            if (previewPlayer$app_release != null) {
                previewPlayer$app_release.stop();
            }
            ExoPlayer previewPlayer$app_release2 = channelListFragment.getPreviewPlayer();
            if (previewPlayer$app_release2 != null) {
                previewPlayer$app_release2.clearMediaItems();
            }
            FragmentChannelListBinding fragmentChannelListBinding = channelListFragment.get_binding();
            if (fragmentChannelListBinding == null || (progressBar = fragmentChannelListBinding.previewLoadingSpinner) == null) {
                return;
            }
            progressBar.setVisibility(8);
        } catch (Exception unused) {
        }
    }

    public static final void releaseLivePreview(ChannelListFragment channelListFragment) {
        ProgressBar progressBar;
        PlayerView playerView;
        Intrinsics.checkNotNullParameter(channelListFragment, "<this>");
        try {
            Job previewJob$app_release = channelListFragment.getPreviewJob();
            if (previewJob$app_release != null) {
                Job.DefaultImpls.cancel$default(previewJob$app_release, (CancellationException) null, 1, (Object) null);
            }
            ExoPlayer previewPlayer$app_release = channelListFragment.getPreviewPlayer();
            if (previewPlayer$app_release != null) {
                previewPlayer$app_release.release();
            }
            channelListFragment.setPreviewPlayer$app_release(null);
            FragmentChannelListBinding fragmentChannelListBinding = channelListFragment.get_binding();
            if (fragmentChannelListBinding != null && (playerView = fragmentChannelListBinding.liveMiniPlayerView) != null) {
                playerView.setPlayer(null);
            }
            FragmentChannelListBinding fragmentChannelListBinding2 = channelListFragment.get_binding();
            if (fragmentChannelListBinding2 == null || (progressBar = fragmentChannelListBinding2.previewLoadingSpinner) == null) {
                return;
            }
            progressBar.setVisibility(8);
        } catch (Exception unused) {
        }
    }
}

package com.gunes.tv;

import androidx.lifecycle.LiveData;
import androidx.lifecycle.MutableLiveData;
import androidx.lifecycle.ViewModel;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.HashMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;

/* JADX INFO: compiled from: PlayerViewModel.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0005\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003JL\u0010\u001c\u001a\u00020\u001d2\b\u0010\u0004\u001a\u0004\u0018\u00010\u00052&\u0010\n\u001a\"\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007j\u0010\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b\u0018\u0001`\t2\u0006\u0010\u000e\u001a\u00020\r2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\bJ\b\u0010\u001e\u001a\u00020\u001dH\u0002J\u0006\u0010\u001f\u001a\u00020\u001dJ\u0006\u0010 \u001a\u00020\u001dJ\u000e\u0010!\u001a\u00020\u001d2\u0006\u0010\"\u001a\u00020#J\u0006\u0010$\u001a\u00020#J\f\u0010%\u001a\b\u0012\u0004\u0012\u00020'0&J\u0006\u0010(\u001a\u00020\u001dR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R^\u0010\n\u001a\"\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007j\u0010\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b\u0018\u0001`\t2&\u0010\u0006\u001a\"\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b\u0018\u00010\u0007j\u0010\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\b\u0018\u0001`\t@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u001e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\r@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\"\u0010\u0010\u001a\u0004\u0018\u00010\b2\b\u0010\u0006\u001a\u0004\u0018\u00010\b@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\"\u0010\u0013\u001a\u0004\u0018\u00010\b2\b\u0010\u0006\u001a\u0004\u0018\u00010\b@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0012R\u0014\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00170\u0016X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u00170\u0019¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001b¨\u0006)"}, d2 = {"Lcom/gunes/tv/PlayerViewModel;", "Landroidx/lifecycle/ViewModel;", "<init>", "()V", "generator", "Lcom/gunes/tv/ChannelGenerator;", "value", "Ljava/util/HashMap;", "", "Lkotlin/collections/HashMap;", "customHeaders", "getCustomHeaders", "()Ljava/util/HashMap;", "", "isRadio", "()Z", "providerId", "getProviderId", "()Ljava/lang/String;", "lastPlayedChannelId", "getLastPlayedChannelId", "_playerState", "Landroidx/lifecycle/MutableLiveData;", "Lcom/gunes/tv/PlayerState;", "playerState", "Landroidx/lifecycle/LiveData;", "getPlayerState", "()Landroidx/lifecycle/LiveData;", "load", "", "loadCurrentChannel", "next", "prev", "playChannelAtIndex", FirebaseAnalytics.Param.INDEX, "", "getCurrentIndex", "getChannelList", "", "Lcom/gunes/tv/Channel;", "clearLastPlayedChannelId", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class PlayerViewModel extends ViewModel {
    public static final int $stable = 8;
    private final MutableLiveData<PlayerState> _playerState;
    private HashMap<String, String> customHeaders;
    private ChannelGenerator generator;
    private boolean isRadio;
    private String lastPlayedChannelId;
    private final LiveData<PlayerState> playerState;
    private String providerId;

    public PlayerViewModel() {
        MutableLiveData<PlayerState> mutableLiveData = new MutableLiveData<>();
        this._playerState = mutableLiveData;
        this.playerState = mutableLiveData;
    }

    public final HashMap<String, String> getCustomHeaders() {
        return this.customHeaders;
    }

    /* JADX INFO: renamed from: isRadio, reason: from getter */
    public final boolean getIsRadio() {
        return this.isRadio;
    }

    public final String getProviderId() {
        return this.providerId;
    }

    public final String getLastPlayedChannelId() {
        return this.lastPlayedChannelId;
    }

    public final LiveData<PlayerState> getPlayerState() {
        return this.playerState;
    }

    public static /* synthetic */ void load$default(PlayerViewModel playerViewModel, ChannelGenerator channelGenerator, HashMap map, boolean z, String str, int i, Object obj) {
        if ((i & 8) != 0) {
            str = null;
        }
        playerViewModel.load(channelGenerator, map, z, str);
    }

    public final void load(ChannelGenerator generator, HashMap<String, String> customHeaders, boolean isRadio, String providerId) {
        Channel current;
        this.generator = generator;
        this.customHeaders = customHeaders;
        this.isRadio = isRadio;
        this.providerId = providerId;
        this.lastPlayedChannelId = (generator == null || (current = generator.getCurrent()) == null) ? null : current.getId();
        loadCurrentChannel();
    }

    private final void loadCurrentChannel() {
        this._playerState.setValue(PlayerState.Loading.INSTANCE);
        ChannelGenerator channelGenerator = this.generator;
        Channel current = channelGenerator != null ? channelGenerator.getCurrent() : null;
        if (current != null) {
            this._playerState.postValue(new PlayerState.Content(current));
        } else {
            this._playerState.postValue(new PlayerState.Error("Oynatılacak kanal bulunamadı."));
        }
    }

    public final void next() {
        ChannelGenerator channelGenerator = this.generator;
        if (channelGenerator != null) {
            channelGenerator.next();
        }
        loadCurrentChannel();
    }

    public final void prev() {
        ChannelGenerator channelGenerator = this.generator;
        if (channelGenerator != null) {
            channelGenerator.prev();
        }
        loadCurrentChannel();
    }

    public final void playChannelAtIndex(int index) {
        ChannelGenerator channelGenerator = this.generator;
        if (channelGenerator != null) {
            channelGenerator.goTo(index);
        }
        loadCurrentChannel();
    }

    public final int getCurrentIndex() {
        ChannelGenerator channelGenerator = this.generator;
        if (channelGenerator != null) {
            return channelGenerator.getCurrentIndex();
        }
        return 0;
    }

    public final List<Channel> getChannelList() {
        List<Channel> channels;
        ChannelGenerator channelGenerator = this.generator;
        return (channelGenerator == null || (channels = channelGenerator.getChannels()) == null) ? CollectionsKt.emptyList() : channels;
    }

    public final void clearLastPlayedChannelId() {
        this.lastPlayedChannelId = null;
    }
}

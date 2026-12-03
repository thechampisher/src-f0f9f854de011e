package com.gunes.tv;

import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AddChannelListFragment.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(k = 3, mv = {2, 2, 0}, xi = 48)
final /* synthetic */ class AddChannelListFragment$setupStandardButtons$4$1 extends FunctionReferenceImpl implements Function0<Unit> {
    final /* synthetic */ MainActivity $activity;
    final /* synthetic */ String $epg;
    final /* synthetic */ String $finalUrl;
    final /* synthetic */ String $name;
    final /* synthetic */ String $org;
    final /* synthetic */ String $poster;
    final /* synthetic */ String $ref;
    final /* synthetic */ String $ua;
    final /* synthetic */ AddChannelListFragment this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    AddChannelListFragment$setupStandardButtons$4$1(String str, String str2, String str3, String str4, String str5, MainActivity mainActivity, AddChannelListFragment addChannelListFragment, String str6, String str7) {
        super(0, Intrinsics.Kotlin.class, "saveAsNormalJson", "setupStandardButtons$lambda$4$saveAsNormalJson(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/gunes/tv/MainActivity;Lcom/gunes/tv/AddChannelListFragment;Ljava/lang/String;Ljava/lang/String;)V", 0);
        this.$name = str;
        this.$finalUrl = str2;
        this.$ua = str3;
        this.$ref = str4;
        this.$org = str5;
        this.$activity = mainActivity;
        this.this$0 = addChannelListFragment;
        this.$poster = str6;
        this.$epg = str7;
    }

    @Override // kotlin.jvm.functions.Function0
    public /* bridge */ /* synthetic */ Unit invoke() {
        invoke2();
        return Unit.INSTANCE;
    }

    /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
    public final void invoke2() {
        AddChannelListFragment.setupStandardButtons$lambda$4$saveAsNormalJson(this.$name, this.$finalUrl, this.$ua, this.$ref, this.$org, this.$activity, this.this$0, this.$poster, this.$epg);
    }
}

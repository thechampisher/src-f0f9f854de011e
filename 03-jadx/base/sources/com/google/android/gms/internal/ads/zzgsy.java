package com.google.android.gms.internal.ads;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads-api@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgsy {
    private final zzgsx zza;

    private zzgsy(zzgsx zzgsxVar) {
        int i = zzgrw.zzb;
        this.zza = zzgsxVar;
    }

    public static zzgsy zza(final zzgrx zzgrxVar) {
        return new zzgsy(new zzgsx() { // from class: com.google.android.gms.internal.ads.zzgsv
            @Override // com.google.android.gms.internal.ads.zzgsx
            public final /* synthetic */ Iterator zza(zzgsy zzgsyVar, CharSequence charSequence) {
                return new zzgsp(zzgsyVar, charSequence, zzgrxVar);
            }
        });
    }

    public static zzgsy zzb(Pattern pattern) {
        final zzgsc zzgscVar = new zzgsc(pattern);
        zzgsj.zzf(!((zzgsb) zzgscVar.zza("")).zza.matches(), "The pattern may not match the empty string: %s", zzgscVar);
        return new zzgsy(new zzgsx() { // from class: com.google.android.gms.internal.ads.zzgst
            @Override // com.google.android.gms.internal.ads.zzgsx
            public final /* synthetic */ Iterator zza(zzgsy zzgsyVar, CharSequence charSequence) {
                return new zzgsq(zzgsyVar, charSequence, zzgscVar.zza(charSequence));
            }
        });
    }

    public static zzgsy zzc(int i) {
        final int i2 = 4000;
        return new zzgsy(new zzgsx(i2) { // from class: com.google.android.gms.internal.ads.zzgsu
            @Override // com.google.android.gms.internal.ads.zzgsx
            public final /* synthetic */ Iterator zza(zzgsy zzgsyVar, CharSequence charSequence) {
                return new zzgsr(zzgsyVar, charSequence, 4000);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: zzg, reason: merged with bridge method [inline-methods] */
    public final Iterator zzf(CharSequence charSequence) {
        return this.zza.zza(this, charSequence);
    }

    public final Iterable zzd(CharSequence charSequence) {
        charSequence.getClass();
        return new zzgss(this, charSequence);
    }

    public final List zze(CharSequence charSequence) {
        charSequence.getClass();
        Iterator itZzf = zzf(charSequence);
        ArrayList arrayList = new ArrayList();
        while (itZzf.hasNext()) {
            arrayList.add((String) itZzf.next());
        }
        return Collections.unmodifiableList(arrayList);
    }
}

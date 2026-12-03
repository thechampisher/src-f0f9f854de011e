package com.google.android.gms.internal.ads;

import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlinx.serialization.json.internal.AbstractJsonLexerKt;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzgvx extends zzgvs {
    public final zzgvx zzb(Object obj, Object... objArr) {
        List listAsList = Arrays.asList(objArr);
        if (obj == null) {
            Iterator it = listAsList.iterator();
            StringBuilder sb = new StringBuilder("[");
            boolean z = true;
            while (it.hasNext()) {
                if (!z) {
                    sb.append(", ");
                }
                sb.append(it.next());
                z = false;
            }
            sb.append(AbstractJsonLexerKt.END_LIST);
            throw new NullPointerException("null key in entry: null=".concat(sb.toString()));
        }
        Iterator it2 = listAsList.iterator();
        if (it2.hasNext()) {
            zzgvh zzgvhVarZzs = (zzgvh) zza().get(obj);
            if (zzgvhVarZzs == null) {
                zzgvhVarZzs = zzgvw.zzs(listAsList instanceof Set ? Math.max(4, ((Set) listAsList).size()) : 4);
                zza().put(obj, zzgvhVarZzs);
            }
            while (it2.hasNext()) {
                Object next = it2.next();
                zzgui.zza(obj, next);
                zzgvhVarZzs.zzd(next);
            }
        }
        return this;
    }

    public final zzgvz zzc() {
        Map map = this.zza;
        if (map == null) {
            return zzgva.zza;
        }
        Set<Map.Entry> setEntrySet = map.entrySet();
        if (setEntrySet.isEmpty()) {
            return zzgva.zza;
        }
        zzgvo zzgvoVar = new zzgvo(setEntrySet.size());
        int size = 0;
        for (Map.Entry entry : setEntrySet) {
            Object key = entry.getKey();
            zzgvw zzgvwVarZzo = zzgvw.zzo(((zzgvv) entry.getValue()).zzi());
            if (!zzgvwVarZzo.isEmpty()) {
                zzgvoVar.zza(key, zzgvwVarZzo);
                size += zzgvwVarZzo.size();
            }
        }
        return new zzgvz(zzgvoVar.zzc(), size, null);
    }
}

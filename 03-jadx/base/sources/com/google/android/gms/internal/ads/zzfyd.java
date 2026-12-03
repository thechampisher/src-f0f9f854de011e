package com.google.android.gms.internal.ads;

import android.content.Context;
import android.os.IBinder;
import android.os.IInterface;
import android.os.RemoteException;
import android.util.Log;
import com.google.android.gms.dynamic.ObjectWrapper;
import com.google.android.gms.dynamite.DynamiteModule;
import com.google.android.gms.dynamite.descriptors.com.google.android.gms.ads.dynamite.ModuleDescriptor;

/* JADX INFO: compiled from: com.google.android.gms:play-services-ads@@25.0.0 */
/* JADX INFO: loaded from: classes7.dex */
public final class zzfyd {
    final zzfyg zza;
    final boolean zzb;

    private zzfyd(zzfyg zzfygVar) {
        this.zza = zzfygVar;
        this.zzb = zzfygVar != null;
    }

    public static zzfyd zzb(Context context, String str, String str2) {
        zzfyg zzfyeVar;
        try {
            try {
                try {
                    IBinder iBinderInstantiate = DynamiteModule.load(context, DynamiteModule.PREFER_REMOTE, ModuleDescriptor.MODULE_ID).instantiate("com.google.android.gms.gass.internal.clearcut.GassDynamiteClearcutLogger");
                    IBinder iBinder = iBinderInstantiate;
                    if (iBinderInstantiate == null) {
                        zzfyeVar = null;
                    } else {
                        IInterface iInterfaceQueryLocalInterface = iBinderInstantiate.queryLocalInterface("com.google.android.gms.gass.internal.clearcut.IGassClearcut");
                        zzfyeVar = iInterfaceQueryLocalInterface instanceof zzfyg ? (zzfyg) iInterfaceQueryLocalInterface : new zzfye(iBinderInstantiate);
                    }
                    zzfyg zzfygVar = zzfyeVar;
                    zzfyeVar.zzj(ObjectWrapper.wrap(context), str, null);
                    Log.i("GASS", "GassClearcutLogger Initialized.");
                    return new zzfyd(zzfyeVar);
                } catch (Exception e) {
                    throw new zzfxg(e);
                }
            } catch (RemoteException | zzfxg | NullPointerException | SecurityException unused) {
                Log.d("GASS", "Cannot dynamite load clearcut");
                return new zzfyd(new zzfyh());
            }
        } catch (Exception e2) {
            throw new zzfxg(e2);
        }
    }

    public static zzfyd zzc() {
        zzfyh zzfyhVar = new zzfyh();
        Log.d("GASS", "Clearcut logging disabled");
        return new zzfyd(zzfyhVar);
    }

    public final zzfyc zza(byte[] bArr) {
        return new zzfyc(this, bArr, null);
    }
}

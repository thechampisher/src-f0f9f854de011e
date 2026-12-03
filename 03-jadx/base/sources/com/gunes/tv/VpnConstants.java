package com.gunes.tv;

import kotlin.Metadata;

/* JADX INFO: compiled from: VpnHelper.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u000b\bÇ\u0002\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/VpnConstants;", "", "<init>", "()V", "ACTION_VPN_STATE_CHANGED", "", "VPN_PACKAGE_NAME", "ACTION_START_VPN", "ACTION_STOP_VPN", "VPN_RECEIVER_CLASS", "ACTION_BIND_VPN", "VPN_BINDING_SERVICE_CLASS", "PREFS_NAME", "IS_VPN_ACTIVATED_KEY", "AUTH_TOKEN_KEY", "AUTH_TOKEN_VALUE", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VpnConstants {
    public static final int $stable = 0;
    public static final String ACTION_BIND_VPN = "app.sundnsguard.action.BIND_VPN";
    public static final String ACTION_START_VPN = "app.sundnsguard.intent.action.START_VPN";
    public static final String ACTION_STOP_VPN = "app.sundnsguard.intent.action.STOP_VPN";
    public static final String ACTION_VPN_STATE_CHANGED = "app.sundnsguard.intent.action.VPN_STATE_CHANGED";
    public static final String AUTH_TOKEN_KEY = "VPN_AUTH_TOKEN";
    public static final String AUTH_TOKEN_VALUE = "Gb002617";
    public static final VpnConstants INSTANCE = new VpnConstants();
    public static final String IS_VPN_ACTIVATED_KEY = "is_vpn_activated";
    public static final String PREFS_NAME = "vpn_status_local";
    public static final String VPN_BINDING_SERVICE_CLASS = "app.sundnsguard.sys.VpnBindingService";
    public static final String VPN_PACKAGE_NAME = "app.sundnsguard";
    public static final String VPN_RECEIVER_CLASS = "app.sundnsguard.sys.VpnControlReceiver";

    private VpnConstants() {
    }
}

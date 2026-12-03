package com.gunes.tv;

import java.io.File;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\bf\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J3\u0010\u0007\u001a\u00020\u00032\u0006\u0010\b\u001a\u00020\t2!\u0010\n\u001a\u001d\u0012\u0013\u0012\u00110\f¢\u0006\f\b\r\u0012\b\b\u000e\u0012\u0004\b\b(\u000f\u0012\u0004\u0012\u00020\u00030\u000bH&J\u0010\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u0012H&J \u0010\u0013\u001a\u00020\u00032\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019H&J\u0010\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u0018\u001a\u00020\u0019H&J\u0010\u0010\u001b\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020\u0019H&¨\u0006\u001dÀ\u0006\u0003"}, d2 = {"Lcom/gunes/tv/WifiTransferListener;", "", "onDeviceDiscovered", "", "device", "Lcom/gunes/tv/DiscoveredDevice;", "onDeviceLost", "onIncomingTransferRequest", "request", "Lcom/gunes/tv/IncomingTransferRequest;", "onDecision", "Lkotlin/Function1;", "", "Lkotlin/ParameterName;", "name", "accepted", "onTransferProgress", "progress", "Lcom/gunes/tv/TransferProgress;", "onTransferCompleted", "savedFile", "Ljava/io/File;", "fileType", "Lcom/gunes/tv/TransferredFileType;", "fileName", "", "onSendCompleted", "onError", "errorMessage", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public interface WifiTransferListener {
    void onDeviceDiscovered(DiscoveredDevice device);

    void onDeviceLost(DiscoveredDevice device);

    void onError(String errorMessage);

    void onIncomingTransferRequest(IncomingTransferRequest request, Function1<? super Boolean, Unit> onDecision);

    void onSendCompleted(String fileName);

    void onTransferCompleted(File savedFile, TransferredFileType fileType, String fileName);

    void onTransferProgress(TransferProgress progress);
}

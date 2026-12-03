package com.gunes.tv;

import java.io.File;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: WifiTransferManager.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0014\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0087\b\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0006HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001c\u001a\u00020\tHÆ\u0003J\t\u0010\u001d\u001a\u00020\u000bHÆ\u0003JE\u0010\u001e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000bHÆ\u0001J\u0013\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\"\u001a\u00020#HÖ\u0001J\t\u0010$\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000fR\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\n\u001a\u00020\u000b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017¨\u0006%"}, d2 = {"Lcom/gunes/tv/IncomingTransferRequest;", "", "transferId", "", "fileName", "fileSize", "", "senderName", "fileType", "Lcom/gunes/tv/TransferredFileType;", "tempFile", "Ljava/io/File;", "<init>", "(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/gunes/tv/TransferredFileType;Ljava/io/File;)V", "getTransferId", "()Ljava/lang/String;", "getFileName", "getFileSize", "()J", "getSenderName", "getFileType", "()Lcom/gunes/tv/TransferredFileType;", "getTempFile", "()Ljava/io/File;", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "", "other", "hashCode", "", "toString", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final /* data */ class IncomingTransferRequest {
    public static final int $stable = 8;
    private final String fileName;
    private final long fileSize;
    private final TransferredFileType fileType;
    private final String senderName;
    private final File tempFile;
    private final String transferId;

    public static /* synthetic */ IncomingTransferRequest copy$default(IncomingTransferRequest incomingTransferRequest, String str, String str2, long j, String str3, TransferredFileType transferredFileType, File file, int i, Object obj) {
        if ((i & 1) != 0) {
            str = incomingTransferRequest.transferId;
        }
        if ((i & 2) != 0) {
            str2 = incomingTransferRequest.fileName;
        }
        if ((i & 4) != 0) {
            j = incomingTransferRequest.fileSize;
        }
        if ((i & 8) != 0) {
            str3 = incomingTransferRequest.senderName;
        }
        if ((i & 16) != 0) {
            transferredFileType = incomingTransferRequest.fileType;
        }
        if ((i & 32) != 0) {
            file = incomingTransferRequest.tempFile;
        }
        File file2 = file;
        String str4 = str3;
        long j2 = j;
        return incomingTransferRequest.copy(str, str2, j2, str4, transferredFileType, file2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getTransferId() {
        return this.transferId;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getFileName() {
        return this.fileName;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final long getFileSize() {
        return this.fileSize;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getSenderName() {
        return this.senderName;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final TransferredFileType getFileType() {
        return this.fileType;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final File getTempFile() {
        return this.tempFile;
    }

    public final IncomingTransferRequest copy(String transferId, String fileName, long fileSize, String senderName, TransferredFileType fileType, File tempFile) {
        Intrinsics.checkNotNullParameter(transferId, "transferId");
        Intrinsics.checkNotNullParameter(fileName, "fileName");
        Intrinsics.checkNotNullParameter(senderName, "senderName");
        Intrinsics.checkNotNullParameter(fileType, "fileType");
        Intrinsics.checkNotNullParameter(tempFile, "tempFile");
        return new IncomingTransferRequest(transferId, fileName, fileSize, senderName, fileType, tempFile);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof IncomingTransferRequest)) {
            return false;
        }
        IncomingTransferRequest incomingTransferRequest = (IncomingTransferRequest) other;
        return Intrinsics.areEqual(this.transferId, incomingTransferRequest.transferId) && Intrinsics.areEqual(this.fileName, incomingTransferRequest.fileName) && this.fileSize == incomingTransferRequest.fileSize && Intrinsics.areEqual(this.senderName, incomingTransferRequest.senderName) && this.fileType == incomingTransferRequest.fileType && Intrinsics.areEqual(this.tempFile, incomingTransferRequest.tempFile);
    }

    public int hashCode() {
        return (((((((((this.transferId.hashCode() * 31) + this.fileName.hashCode()) * 31) + Long.hashCode(this.fileSize)) * 31) + this.senderName.hashCode()) * 31) + this.fileType.hashCode()) * 31) + this.tempFile.hashCode();
    }

    public String toString() {
        return "IncomingTransferRequest(transferId=" + this.transferId + ", fileName=" + this.fileName + ", fileSize=" + this.fileSize + ", senderName=" + this.senderName + ", fileType=" + this.fileType + ", tempFile=" + this.tempFile + ")";
    }

    public IncomingTransferRequest(String transferId, String fileName, long j, String senderName, TransferredFileType fileType, File tempFile) {
        Intrinsics.checkNotNullParameter(transferId, "transferId");
        Intrinsics.checkNotNullParameter(fileName, "fileName");
        Intrinsics.checkNotNullParameter(senderName, "senderName");
        Intrinsics.checkNotNullParameter(fileType, "fileType");
        Intrinsics.checkNotNullParameter(tempFile, "tempFile");
        this.transferId = transferId;
        this.fileName = fileName;
        this.fileSize = j;
        this.senderName = senderName;
        this.fileType = fileType;
        this.tempFile = tempFile;
    }

    public final String getTransferId() {
        return this.transferId;
    }

    public final String getFileName() {
        return this.fileName;
    }

    public final long getFileSize() {
        return this.fileSize;
    }

    public final String getSenderName() {
        return this.senderName;
    }

    public final TransferredFileType getFileType() {
        return this.fileType;
    }

    public final File getTempFile() {
        return this.tempFile;
    }
}

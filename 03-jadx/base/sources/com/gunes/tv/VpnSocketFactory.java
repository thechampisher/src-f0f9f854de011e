package com.gunes.tv;

import android.net.VpnService;
import java.io.IOException;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.Socket;
import javax.net.SocketFactory;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: SocketFactory.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0002\b\u0007\u0018\u00002\u00020\u0001B\u0011\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\b\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J(\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000bH\u0016J\u0018\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000bH\u0016J(\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000bH\u0016J\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0007H\u0002R\u0010\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/gunes/tv/VpnSocketFactory;", "Ljavax/net/SocketFactory;", "vpnService", "Landroid/net/VpnService;", "<init>", "(Landroid/net/VpnService;)V", "createSocket", "Ljava/net/Socket;", "host", "", "port", "", "localHost", "Ljava/net/InetAddress;", "localPort", "address", "localAddress", "protectSocket", "", "socket", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class VpnSocketFactory extends SocketFactory {
    public static final int $stable = 8;
    private final VpnService vpnService;

    public VpnSocketFactory(VpnService vpnService) {
        this.vpnService = vpnService;
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket() throws IOException {
        Socket socket = new Socket();
        protectSocket(socket);
        return socket;
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(String host, int port) throws IOException {
        Intrinsics.checkNotNullParameter(host, "host");
        Socket socketCreateSocket = createSocket();
        socketCreateSocket.connect(new InetSocketAddress(host, port));
        return socketCreateSocket;
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(String host, int port, InetAddress localHost, int localPort) throws IOException {
        Intrinsics.checkNotNullParameter(host, "host");
        Intrinsics.checkNotNullParameter(localHost, "localHost");
        Socket socketCreateSocket = createSocket();
        socketCreateSocket.bind(new InetSocketAddress(localHost, localPort));
        socketCreateSocket.connect(new InetSocketAddress(host, port));
        return socketCreateSocket;
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(InetAddress address, int port) throws IOException {
        Intrinsics.checkNotNullParameter(address, "address");
        Socket socketCreateSocket = createSocket();
        socketCreateSocket.connect(new InetSocketAddress(address, port));
        return socketCreateSocket;
    }

    @Override // javax.net.SocketFactory
    public Socket createSocket(InetAddress address, int port, InetAddress localAddress, int localPort) throws IOException {
        Intrinsics.checkNotNullParameter(address, "address");
        Intrinsics.checkNotNullParameter(localAddress, "localAddress");
        Socket socketCreateSocket = createSocket();
        socketCreateSocket.bind(new InetSocketAddress(localAddress, localPort));
        socketCreateSocket.connect(new InetSocketAddress(address, port));
        return socketCreateSocket;
    }

    private final void protectSocket(Socket socket) {
        try {
            VpnService vpnService = this.vpnService;
            if (vpnService != null) {
                vpnService.protect(socket);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

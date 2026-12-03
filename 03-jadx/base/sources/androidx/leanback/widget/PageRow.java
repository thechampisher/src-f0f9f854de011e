package androidx.leanback.widget;

/* JADX INFO: loaded from: classes5.dex */
public class PageRow extends Row {
    @Override // androidx.leanback.widget.Row
    public final boolean isRenderedAsRowView() {
        return false;
    }

    public PageRow(HeaderItem headerItem) {
        super(headerItem);
    }
}

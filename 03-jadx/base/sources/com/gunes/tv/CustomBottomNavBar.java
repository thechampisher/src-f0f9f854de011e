package com.gunes.tv;

import android.content.Context;
import android.content.res.ColorStateList;
import android.text.TextPaint;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.google.android.gms.common.internal.ServiceSpecificExtraArgs;
import com.google.android.gms.measurement.api.AppMeasurementSdk;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: CustomBottomNavBar.kt */
/* JADX INFO: loaded from: classes9.dex */
@Metadata(d1 = {"\u0000p\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u000f\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0010\u0007\n\u0002\b\u0004\b\u0007\u0018\u00002\u00020\u0001:\u0003GHIB'\b\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\b\u00108\u001a\u00020\u001bH\u0002J\u0010\u00109\u001a\u00020\u001b2\u0006\u0010:\u001a\u00020\u0007H\u0016J)\u0010;\u001a\u00020\u001b2!\u0010<\u001a\u001d\u0012\u0013\u0012\u00110\u0007¢\u0006\f\b\u0016\u0012\b\b\u0017\u0012\u0004\b\b(\u0018\u0012\u0004\u0012\u00020\u00190\u0015J)\u0010=\u001a\u00020\u001b2!\u0010<\u001a\u001d\u0012\u0013\u0012\u00110\u0007¢\u0006\f\b\u0016\u0012\b\b\u0017\u0012\u0004\b\b(\u0018\u0012\u0004\u0012\u00020\u001b0\u0015J&\u0010>\u001a\u00020\u001b2\u0006\u0010?\u001a\u00020\u00072\u0006\u0010@\u001a\u00020\u00072\u0006\u0010A\u001a\u00020\u00072\u0006\u0010B\u001a\u00020\u0007J\b\u0010C\u001a\u00020\u001bH\u0002J\u0010\u0010D\u001a\u00020\u00072\u0006\u0010E\u001a\u00020FH\u0002R\u0014\u0010\n\u001a\b\u0012\u0004\u0012\u00020\f0\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000f0\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00110\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00130\u000eX\u0082\u0004¢\u0006\u0002\n\u0000R+\u0010\u0014\u001a\u001f\u0012\u0013\u0012\u00110\u0007¢\u0006\f\b\u0016\u0012\b\b\u0017\u0012\u0004\b\b(\u0018\u0012\u0004\u0012\u00020\u0019\u0018\u00010\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R+\u0010\u001a\u001a\u001f\u0012\u0013\u0012\u00110\u0007¢\u0006\f\b\u0016\u0012\b\b\u0017\u0012\u0004\b\b(\u0018\u0012\u0004\u0012\u00020\u001b\u0018\u00010\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R$\u0010 \u001a\u00020\u00072\u0006\u0010\u001f\u001a\u00020\u0007@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b!\u0010\"\"\u0004\b#\u0010$R(\u0010&\u001a\u0004\u0018\u00010%2\b\u0010\u001f\u001a\u0004\u0018\u00010%@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b'\u0010(\"\u0004\b)\u0010*R(\u0010+\u001a\u0004\u0018\u00010%2\b\u0010\u001f\u001a\u0004\u0018\u00010%@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b,\u0010(\"\u0004\b-\u0010*R\u001c\u0010.\u001a\u0004\u0018\u00010%X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b/\u0010(\"\u0004\b0\u0010*R\u001c\u00101\u001a\u0004\u0018\u00010%X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b2\u0010(\"\u0004\b3\u0010*R\u0011\u00104\u001a\u000205¢\u0006\b\n\u0000\u001a\u0004\b6\u00107¨\u0006J"}, d2 = {"Lcom/gunes/tv/CustomBottomNavBar;", "Landroid/widget/LinearLayout;", "context", "Landroid/content/Context;", "attrs", "Landroid/util/AttributeSet;", "defStyleAttr", "", "<init>", "(Landroid/content/Context;Landroid/util/AttributeSet;I)V", "navItems", "", "Lcom/gunes/tv/CustomBottomNavBar$NavItem;", "itemViews", "", "Landroid/view/View;", "itemIcons", "Landroid/widget/ImageView;", "itemTexts", "Landroid/widget/TextView;", "onItemSelectedListener", "Lkotlin/Function1;", "Lkotlin/ParameterName;", "name", "itemId", "", "onItemReselectedListener", "", "activeColor", "focusColor", "inactiveColor", "value", "selectedItemId", "getSelectedItemId", "()I", "setSelectedItemId", "(I)V", "Landroid/content/res/ColorStateList;", "itemTextColor", "getItemTextColor", "()Landroid/content/res/ColorStateList;", "setItemTextColor", "(Landroid/content/res/ColorStateList;)V", "itemIconTintList", "getItemIconTintList", "setItemIconTintList", "itemRippleColor", "getItemRippleColor", "setItemRippleColor", "itemActiveIndicatorColor", "getItemActiveIndicatorColor", "setItemActiveIndicatorColor", "menu", "Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;", "getMenu", "()Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;", "buildItems", "setNextFocusUpId", "nextFocusUpId", "setOnItemSelectedListener", ServiceSpecificExtraArgs.CastExtraArgs.LISTENER, "setOnItemReselectedListener", "applyColors", AppMeasurementSdk.ConditionalUserProperty.ACTIVE, "focus", "inactive", "surface", "updateSelectionState", "dpToPx", "dp", "", "NavItem", "FakeMenu", "FakeMenuItem", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
public final class CustomBottomNavBar extends LinearLayout {
    public static final int $stable = 8;
    private int activeColor;
    private int focusColor;
    private int inactiveColor;
    private ColorStateList itemActiveIndicatorColor;
    private ColorStateList itemIconTintList;
    private final Map<Integer, ImageView> itemIcons;
    private ColorStateList itemRippleColor;
    private ColorStateList itemTextColor;
    private final Map<Integer, TextView> itemTexts;
    private final Map<Integer, View> itemViews;
    private final FakeMenu menu;
    private final List<NavItem> navItems;
    private Function1<? super Integer, Unit> onItemReselectedListener;
    private Function1<? super Integer, Boolean> onItemSelectedListener;
    private int selectedItemId;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public CustomBottomNavBar(Context context) {
        this(context, null, 0, 6, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public CustomBottomNavBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
        Intrinsics.checkNotNullParameter(context, "context");
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CustomBottomNavBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Intrinsics.checkNotNullParameter(context, "context");
        this.navItems = CollectionsKt.listOf((Object[]) new NavItem[]{new NavItem(R.id.nav_home, R.string.ui_ana_sayfa, R.drawable.home), new NavItem(R.id.nav_live_tv, R.string.ui_canl_tv, R.drawable.tv), new NavItem(R.id.nav_radio, R.string.ui_radyo, R.drawable.radio), new NavItem(R.id.nav_movies_series, R.string.ui_dizi_film, R.drawable.movies), new NavItem(R.id.nav_web, R.string.ui_web, R.drawable.ic_nav_web)});
        this.itemViews = new LinkedHashMap();
        this.itemIcons = new LinkedHashMap();
        this.itemTexts = new LinkedHashMap();
        this.activeColor = AppColors.INSTANCE.accent(context);
        this.focusColor = AppColors.INSTANCE.focus(context);
        this.inactiveColor = AppColors.INSTANCE.textMuted(context);
        this.selectedItemId = R.id.nav_home;
        this.menu = new FakeMenu(this);
        setOrientation(0);
        setGravity(16);
        setMinimumHeight(dpToPx(56.0f));
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        buildItems();
    }

    public /* synthetic */ CustomBottomNavBar(Context context, AttributeSet attributeSet, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, (i2 & 2) != 0 ? null : attributeSet, (i2 & 4) != 0 ? 0 : i);
    }

    /* JADX INFO: compiled from: CustomBottomNavBar.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0087\b\u0018\u00002\u00020\u0001B%\u0012\b\b\u0001\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0001\u0010\u0005\u001a\u00020\u0003¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J'\u0010\u000f\u001a\u00020\u00002\b\b\u0003\u0010\u0002\u001a\u00020\u00032\b\b\u0003\u0010\u0004\u001a\u00020\u00032\b\b\u0003\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0010\u001a\u00020\u00112\b\u0010\u0012\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t¨\u0006\u0016"}, d2 = {"Lcom/gunes/tv/CustomBottomNavBar$NavItem;", "", "id", "", "titleRes", "iconRes", "<init>", "(III)V", "getId", "()I", "getTitleRes", "getIconRes", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final /* data */ class NavItem {
        public static final int $stable = 0;
        private final int iconRes;
        private final int id;
        private final int titleRes;

        public static /* synthetic */ NavItem copy$default(NavItem navItem, int i, int i2, int i3, int i4, Object obj) {
            if ((i4 & 1) != 0) {
                i = navItem.id;
            }
            if ((i4 & 2) != 0) {
                i2 = navItem.titleRes;
            }
            if ((i4 & 4) != 0) {
                i3 = navItem.iconRes;
            }
            return navItem.copy(i, i2, i3);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getId() {
            return this.id;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final int getTitleRes() {
            return this.titleRes;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final int getIconRes() {
            return this.iconRes;
        }

        public final NavItem copy(int id, int titleRes, int iconRes) {
            return new NavItem(id, titleRes, iconRes);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof NavItem)) {
                return false;
            }
            NavItem navItem = (NavItem) other;
            return this.id == navItem.id && this.titleRes == navItem.titleRes && this.iconRes == navItem.iconRes;
        }

        public int hashCode() {
            return (((Integer.hashCode(this.id) * 31) + Integer.hashCode(this.titleRes)) * 31) + Integer.hashCode(this.iconRes);
        }

        public String toString() {
            return "NavItem(id=" + this.id + ", titleRes=" + this.titleRes + ", iconRes=" + this.iconRes + ")";
        }

        public NavItem(int i, int i2, int i3) {
            this.id = i;
            this.titleRes = i2;
            this.iconRes = i3;
        }

        public final int getId() {
            return this.id;
        }

        public final int getTitleRes() {
            return this.titleRes;
        }

        public final int getIconRes() {
            return this.iconRes;
        }
    }

    public final int getSelectedItemId() {
        return this.selectedItemId;
    }

    public final void setSelectedItemId(int i) {
        if (this.selectedItemId != i) {
            this.selectedItemId = i;
            updateSelectionState();
        }
    }

    public final ColorStateList getItemTextColor() {
        return this.itemTextColor;
    }

    public final void setItemTextColor(ColorStateList colorStateList) {
        this.itemTextColor = colorStateList;
        if (colorStateList != null) {
            this.activeColor = colorStateList.getColorForState(new int[]{android.R.attr.state_checked}, this.activeColor);
            this.focusColor = colorStateList.getColorForState(new int[]{android.R.attr.state_focused}, this.focusColor);
            this.inactiveColor = colorStateList.getColorForState(new int[0], this.inactiveColor);
            updateSelectionState();
        }
    }

    public final ColorStateList getItemIconTintList() {
        return this.itemIconTintList;
    }

    public final void setItemIconTintList(ColorStateList colorStateList) {
        this.itemIconTintList = colorStateList;
        updateSelectionState();
    }

    public final ColorStateList getItemRippleColor() {
        return this.itemRippleColor;
    }

    public final void setItemRippleColor(ColorStateList colorStateList) {
        this.itemRippleColor = colorStateList;
    }

    public final ColorStateList getItemActiveIndicatorColor() {
        return this.itemActiveIndicatorColor;
    }

    public final void setItemActiveIndicatorColor(ColorStateList colorStateList) {
        this.itemActiveIndicatorColor = colorStateList;
    }

    public final FakeMenu getMenu() {
        return this.menu;
    }

    private final void buildItems() {
        removeAllViews();
        this.itemViews.clear();
        this.itemIcons.clear();
        this.itemTexts.clear();
        MainActivity.Companion companion = MainActivity.INSTANCE;
        Context context = getContext();
        Intrinsics.checkNotNullExpressionValue(context, "getContext(...)");
        boolean zIsTvDevice = companion.isTvDevice(context);
        for (final NavItem navItem : this.navItems) {
            final LinearLayout linearLayout = new LinearLayout(getContext());
            linearLayout.setId(navItem.getId());
            linearLayout.setOrientation(1);
            linearLayout.setGravity(17);
            linearLayout.setFocusable(true);
            linearLayout.setClickable(true);
            linearLayout.setLayoutParams(new LinearLayout.LayoutParams(0, -1, 1.0f));
            linearLayout.setBackgroundResource(R.drawable.bg_nav_item_selector);
            int iDpToPx = dpToPx(zIsTvDevice ? 8.0f : 6.0f);
            int iDpToPx2 = dpToPx(2.0f);
            linearLayout.setPadding(iDpToPx2, iDpToPx, iDpToPx2, iDpToPx);
            if (getNextFocusUpId() != -1) {
                linearLayout.setNextFocusUpId(getNextFocusUpId());
            }
            final ImageView imageView = new ImageView(getContext());
            int iDpToPx3 = dpToPx(24.0f);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(iDpToPx3, iDpToPx3);
            layoutParams.gravity = 1;
            imageView.setLayoutParams(layoutParams);
            imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
            imageView.setImageDrawable(ContextCompat.getDrawable(imageView.getContext(), navItem.getIconRes()));
            final TextView textView = new TextView(getContext());
            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
            layoutParams2.gravity = 1;
            layoutParams2.topMargin = dpToPx(2.0f);
            textView.setLayoutParams(layoutParams2);
            textView.setText(textView.getContext().getString(navItem.getTitleRes()));
            textView.setTextSize(2, zIsTvDevice ? 12.0f : 10.0f);
            textView.setSingleLine(true);
            textView.setMaxLines(1);
            textView.setGravity(17);
            linearLayout.addView(imageView);
            linearLayout.addView(textView);
            linearLayout.setOnClickListener(new View.OnClickListener() { // from class: com.gunes.tv.CustomBottomNavBar$$ExternalSyntheticLambda0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    CustomBottomNavBar.buildItems$lambda$3(this.f$0, navItem, view);
                }
            });
            linearLayout.setOnFocusChangeListener(new View.OnFocusChangeListener() { // from class: com.gunes.tv.CustomBottomNavBar$$ExternalSyntheticLambda1
                @Override // android.view.View.OnFocusChangeListener
                public final void onFocusChange(View view, boolean z) {
                    CustomBottomNavBar.buildItems$lambda$4(linearLayout, imageView, this, textView, navItem, view, z);
                }
            });
            addView(linearLayout);
            this.itemViews.put(Integer.valueOf(navItem.getId()), linearLayout);
            this.itemIcons.put(Integer.valueOf(navItem.getId()), imageView);
            this.itemTexts.put(Integer.valueOf(navItem.getId()), textView);
        }
        updateSelectionState();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void buildItems$lambda$3(CustomBottomNavBar customBottomNavBar, NavItem navItem, View view) {
        if (customBottomNavBar.selectedItemId == navItem.getId()) {
            Function1<? super Integer, Unit> function1 = customBottomNavBar.onItemReselectedListener;
            if (function1 != null) {
                function1.invoke(Integer.valueOf(navItem.getId()));
                return;
            }
            return;
        }
        Function1<? super Integer, Boolean> function2 = customBottomNavBar.onItemSelectedListener;
        if (function2 != null ? function2.invoke(Integer.valueOf(navItem.getId())).booleanValue() : true) {
            customBottomNavBar.setSelectedItemId(navItem.getId());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void buildItems$lambda$4(LinearLayout linearLayout, ImageView imageView, CustomBottomNavBar customBottomNavBar, TextView textView, NavItem navItem, View view, boolean z) {
        if (z) {
            linearLayout.animate().scaleX(1.08f).scaleY(1.08f).setDuration(150L).start();
            imageView.setColorFilter(customBottomNavBar.focusColor);
            textView.setTextColor(customBottomNavBar.focusColor);
        } else {
            linearLayout.animate().scaleX(1.0f).scaleY(1.0f).setDuration(150L).start();
            int i = customBottomNavBar.selectedItemId == navItem.getId() ? customBottomNavBar.activeColor : customBottomNavBar.inactiveColor;
            imageView.setColorFilter(i);
            textView.setTextColor(i);
        }
    }

    @Override // android.view.View
    public void setNextFocusUpId(int nextFocusUpId) {
        super.setNextFocusUpId(nextFocusUpId);
        Iterator<T> it = this.itemViews.values().iterator();
        while (it.hasNext()) {
            ((View) it.next()).setNextFocusUpId(nextFocusUpId);
        }
    }

    public final void setOnItemSelectedListener(Function1<? super Integer, Boolean> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        this.onItemSelectedListener = listener;
    }

    public final void setOnItemReselectedListener(Function1<? super Integer, Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        this.onItemReselectedListener = listener;
    }

    public final void applyColors(int active, int focus, int inactive, int surface) {
        this.activeColor = active;
        this.focusColor = focus;
        this.inactiveColor = inactive;
        setBackgroundColor(surface);
        updateSelectionState();
    }

    private final void updateSelectionState() {
        ImageView imageView;
        TextView textView;
        int i;
        for (NavItem navItem : this.navItems) {
            boolean z = true;
            boolean z2 = navItem.getId() == this.selectedItemId;
            View view = this.itemViews.get(Integer.valueOf(navItem.getId()));
            if (view != null && (imageView = this.itemIcons.get(Integer.valueOf(navItem.getId()))) != null && (textView = this.itemTexts.get(Integer.valueOf(navItem.getId()))) != null) {
                view.setSelected(z2);
                boolean zHasFocus = view.hasFocus();
                if (zHasFocus) {
                    i = this.focusColor;
                } else if (z2) {
                    i = this.activeColor;
                } else {
                    i = this.inactiveColor;
                }
                imageView.setColorFilter(i);
                textView.setTextColor(i);
                TextPaint paint = textView.getPaint();
                if (!z2 && !zHasFocus) {
                    z = false;
                }
                paint.setFakeBoldText(z);
            }
        }
    }

    private final int dpToPx(float dp) {
        return (int) TypedValue.applyDimension(1, dp, getContext().getResources().getDisplayMetrics());
    }

    /* JADX INFO: compiled from: CustomBottomNavBar.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\b\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\b\u001a\u00020\tR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\n"}, d2 = {"Lcom/gunes/tv/CustomBottomNavBar$FakeMenu;", "", "bar", "Lcom/gunes/tv/CustomBottomNavBar;", "<init>", "(Lcom/gunes/tv/CustomBottomNavBar;)V", "findItem", "Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;", "id", "", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class FakeMenu {
        public static final int $stable = 8;
        private final CustomBottomNavBar bar;

        public FakeMenu(CustomBottomNavBar bar) {
            Intrinsics.checkNotNullParameter(bar, "bar");
            this.bar = bar;
        }

        public final FakeMenuItem findItem(int id) {
            if (this.bar.itemViews.containsKey(Integer.valueOf(id))) {
                return new FakeMenuItem(this.bar, id);
            }
            return null;
        }
    }

    /* JADX INFO: compiled from: CustomBottomNavBar.kt */
    @Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0002\b\u0005\b\u0007\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR$\u0010\f\u001a\u00020\u000b2\u0006\u0010\n\u001a\u00020\u000b8F@FX\u0086\u000e¢\u0006\f\u001a\u0004\b\f\u0010\r\"\u0004\b\u000e\u0010\u000f¨\u0006\u0010"}, d2 = {"Lcom/gunes/tv/CustomBottomNavBar$FakeMenuItem;", "", "bar", "Lcom/gunes/tv/CustomBottomNavBar;", "itemId", "", "<init>", "(Lcom/gunes/tv/CustomBottomNavBar;I)V", "getItemId", "()I", "value", "", "isChecked", "()Z", "setChecked", "(Z)V", "app_release"}, k = 1, mv = {2, 2, 0}, xi = 48)
    public static final class FakeMenuItem {
        public static final int $stable = 8;
        private final CustomBottomNavBar bar;
        private final int itemId;

        public FakeMenuItem(CustomBottomNavBar bar, int i) {
            Intrinsics.checkNotNullParameter(bar, "bar");
            this.bar = bar;
            this.itemId = i;
        }

        public final int getItemId() {
            return this.itemId;
        }

        public final boolean isChecked() {
            return this.bar.getSelectedItemId() == this.itemId;
        }

        public final void setChecked(boolean z) {
            if (z) {
                this.bar.setSelectedItemId(this.itemId);
            }
        }
    }
}

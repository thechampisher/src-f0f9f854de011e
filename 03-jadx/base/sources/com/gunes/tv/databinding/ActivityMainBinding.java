package com.gunes.tv.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.FragmentContainerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.gunes.tv.CustomBottomNavBar;
import com.gunes.tv.R;

/* JADX INFO: loaded from: classes9.dex */
public final class ActivityMainBinding implements ViewBinding {
    public final CustomBottomNavBar bottomNavigation;
    public final DrawerLayout drawerLayout;
    public final FragmentContainerView mainContent;
    private final DrawerLayout rootView;

    private ActivityMainBinding(DrawerLayout rootView, CustomBottomNavBar bottomNavigation, DrawerLayout drawerLayout, FragmentContainerView mainContent) {
        this.rootView = rootView;
        this.bottomNavigation = bottomNavigation;
        this.drawerLayout = drawerLayout;
        this.mainContent = mainContent;
    }

    @Override // androidx.viewbinding.ViewBinding
    public DrawerLayout getRoot() {
        return this.rootView;
    }

    public static ActivityMainBinding inflate(LayoutInflater inflater) {
        return inflate(inflater, null, false);
    }

    public static ActivityMainBinding inflate(LayoutInflater inflater, ViewGroup parent, boolean attachToParent) {
        View viewInflate = inflater.inflate(R.layout.activity_main, parent, false);
        if (attachToParent) {
            parent.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ActivityMainBinding bind(View rootView) {
        int i = R.id.bottom_navigation;
        CustomBottomNavBar customBottomNavBar = (CustomBottomNavBar) ViewBindings.findChildViewById(rootView, i);
        if (customBottomNavBar != null) {
            DrawerLayout drawerLayout = (DrawerLayout) rootView;
            int i2 = R.id.main_content;
            FragmentContainerView fragmentContainerView = (FragmentContainerView) ViewBindings.findChildViewById(rootView, i2);
            if (fragmentContainerView != null) {
                return new ActivityMainBinding(drawerLayout, customBottomNavBar, drawerLayout, fragmentContainerView);
            }
            i = i2;
        }
        throw new NullPointerException("Missing required view with ID: ".concat(rootView.getResources().getResourceName(i)));
    }
}

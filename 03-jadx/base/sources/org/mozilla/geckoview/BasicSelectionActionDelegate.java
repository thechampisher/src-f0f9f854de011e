package org.mozilla.geckoview;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Matrix;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Build;
import android.os.TransactionTooLargeException;
import android.text.TextUtils;
import android.util.Log;
import android.view.ActionMode;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.mozilla.gecko.util.ThreadUtils;

/* JADX INFO: loaded from: classes8.dex */
public class BasicSelectionActionDelegate implements ActionMode.Callback, GeckoSession.SelectionActionDelegate {
    private static final String LOGTAG = "BasicSelectionAction";
    private static final int MAX_INTENT_TEXT_LENGTH = 100000;
    protected ActionMode mActionMode;
    private ActionMode mActionModeForClipboardPermission;
    protected final Activity mActivity;
    private boolean mExternalActionsEnabled;
    protected boolean mRepopulatedMenu;
    protected GeckoSession.SelectionActionDelegate.Selection mSelection;
    protected GeckoSession mSession;
    protected final boolean mUseFloatingToolbar;
    protected static final String ACTION_PROCESS_TEXT = "android.intent.action.PROCESS_TEXT";
    private static final String[] FLOATING_TOOLBAR_ACTIONS = {GeckoSession.SelectionActionDelegate.ACTION_CUT, GeckoSession.SelectionActionDelegate.ACTION_COPY, GeckoSession.SelectionActionDelegate.ACTION_PASTE, GeckoSession.SelectionActionDelegate.ACTION_SELECT_ALL, GeckoSession.SelectionActionDelegate.ACTION_PASTE_AS_PLAIN_TEXT, ACTION_PROCESS_TEXT};
    private static final String[] FIXED_TOOLBAR_ACTIONS = {GeckoSession.SelectionActionDelegate.ACTION_SELECT_ALL, GeckoSession.SelectionActionDelegate.ACTION_CUT, GeckoSession.SelectionActionDelegate.ACTION_COPY, GeckoSession.SelectionActionDelegate.ACTION_PASTE};

    private class Callback2Wrapper extends ActionMode.Callback2 {
        private Callback2Wrapper() {
        }

        @Override // android.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            return BasicSelectionActionDelegate.this.onCreateActionMode(actionMode, menu);
        }

        @Override // android.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            return BasicSelectionActionDelegate.this.onPrepareActionMode(actionMode, menu);
        }

        @Override // android.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            return BasicSelectionActionDelegate.this.onActionItemClicked(actionMode, menuItem);
        }

        @Override // android.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) throws Throwable {
            BasicSelectionActionDelegate.this.onDestroyActionMode(actionMode);
        }

        @Override // android.view.ActionMode.Callback2
        public void onGetContentRect(ActionMode actionMode, View view, Rect rect) {
            super.onGetContentRect(actionMode, view, rect);
            BasicSelectionActionDelegate.this.onGetContentRect(actionMode, view, rect);
        }
    }

    public BasicSelectionActionDelegate(Activity activity) {
        this(activity, true);
    }

    public BasicSelectionActionDelegate(Activity activity, boolean z) {
        this.mActivity = activity;
        this.mUseFloatingToolbar = z;
        this.mExternalActionsEnabled = true;
    }

    public void enableExternalActions(boolean z) {
        ThreadUtils.assertOnUiThread();
        this.mExternalActionsEnabled = z;
        ActionMode actionMode = this.mActionMode;
        if (actionMode != null) {
            actionMode.invalidate();
        }
    }

    public boolean areExternalActionsEnabled() {
        return this.mExternalActionsEnabled;
    }

    protected String[] getAllActions() {
        return this.mUseFloatingToolbar ? FLOATING_TOOLBAR_ACTIONS : FIXED_TOOLBAR_ACTIONS;
    }

    protected boolean isActionAvailable(String str) {
        if (this.mSelection == null) {
            return false;
        }
        if (Build.VERSION.SDK_INT < 26 && GeckoSession.SelectionActionDelegate.ACTION_PASTE_AS_PLAIN_TEXT.equals(str)) {
            return false;
        }
        if (this.mExternalActionsEnabled && !this.mSelection.text.isEmpty() && ACTION_PROCESS_TEXT.equals(str)) {
            return !getProcessTextExportedActivities().isEmpty();
        }
        return this.mSelection.isActionAvailable(str);
    }

    private List<ResolveInfo> getProcessTextExportedActivities() {
        List<ResolveInfo> listQueryIntentActivityOptions = this.mActivity.getPackageManager().queryIntentActivityOptions((ComponentName) null, (Intent[]) null, getProcessTextIntent(null), 65536);
        ArrayList arrayList = new ArrayList();
        for (ResolveInfo resolveInfo : listQueryIntentActivityOptions) {
            if (resolveInfo.activityInfo.exported) {
                arrayList.add(resolveInfo);
            }
        }
        return arrayList;
    }

    public boolean isActionAvailable() {
        if (this.mSelection == null) {
            return false;
        }
        return isActionAvailable(ACTION_PROCESS_TEXT) || !this.mSelection.availableActions.isEmpty();
    }

    protected void prepareAction(String str, MenuItem menuItem) {
        str.hashCode();
        switch (str) {
            case "org.mozilla.geckoview.PASTE_AS_PLAIN_TEXT":
                if (Build.VERSION.SDK_INT < 26) {
                    throw new IllegalStateException("Unexpected version for action");
                }
                menuItem.setTitle(android.R.string.paste_as_plain_text);
                return;
            case "org.mozilla.geckoview.CUT":
                menuItem.setTitle(android.R.string.cut);
                return;
            case "org.mozilla.geckoview.COPY":
                menuItem.setTitle(android.R.string.copy);
                return;
            case "android.intent.action.PROCESS_TEXT":
                throw new IllegalStateException("Unexpected action");
            case "org.mozilla.geckoview.PASTE":
                menuItem.setTitle(android.R.string.paste);
                return;
            case "org.mozilla.geckoview.SELECT_ALL":
                menuItem.setTitle(android.R.string.selectAll);
                return;
            default:
                return;
        }
    }

    protected boolean performAction(String str, MenuItem menuItem) throws Throwable {
        if (ACTION_PROCESS_TEXT.equals(str)) {
            try {
                this.mActivity.startActivity(menuItem.getIntent());
                return true;
            } catch (ActivityNotFoundException e) {
                Log.e(LOGTAG, "Cannot perform action", e);
                return false;
            }
        }
        GeckoSession.SelectionActionDelegate.Selection selection = this.mSelection;
        if (selection == null) {
            return false;
        }
        selection.execute(str);
        if (GeckoSession.SelectionActionDelegate.ACTION_COPY.equals(str)) {
            if (this.mUseFloatingToolbar) {
                clearSelection();
            } else {
                this.mActionMode.finish();
            }
        }
        return true;
    }

    public GeckoSession.SelectionActionDelegate.Selection getSelection() {
        return this.mSelection;
    }

    public void clearSelection() throws Throwable {
        if (this.mSelection == null) {
            return;
        }
        if (isActionAvailable(GeckoSession.SelectionActionDelegate.ACTION_COLLAPSE_TO_END)) {
            this.mSelection.collapseToEnd();
        } else if (isActionAvailable(GeckoSession.SelectionActionDelegate.ACTION_UNSELECT)) {
            this.mSelection.unselect();
        } else {
            this.mSelection.hide();
        }
    }

    private String getSelectedText(int i) {
        GeckoSession.SelectionActionDelegate.Selection selection = this.mSelection;
        if (selection == null) {
            return "";
        }
        if (TextUtils.isEmpty(selection.text) || this.mSelection.text.length() < i) {
            return this.mSelection.text;
        }
        return this.mSelection.text.substring(0, i);
    }

    private Intent getProcessTextIntent(ResolveInfo resolveInfo) {
        Intent intent = new Intent(ACTION_PROCESS_TEXT);
        if (resolveInfo != null) {
            intent.setComponent(new ComponentName(resolveInfo.activityInfo.packageName, resolveInfo.activityInfo.name));
        }
        intent.addCategory("android.intent.category.DEFAULT");
        intent.setType("text/plain");
        intent.putExtra("android.intent.extra.PROCESS_TEXT", getSelectedText(100000));
        intent.putExtra("android.intent.extra.PROCESS_TEXT_READONLY", true);
        return intent;
    }

    @Override // android.view.ActionMode.Callback
    public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
        ThreadUtils.assertOnUiThread();
        for (String str : getAllActions()) {
            if (isActionAvailable(str)) {
                return true;
            }
        }
        return false;
    }

    @Override // android.view.ActionMode.Callback
    public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
        GeckoSession.SelectionActionDelegate.Selection selection;
        ThreadUtils.assertOnUiThread();
        String[] allActions = getAllActions();
        this.mRepopulatedMenu = menu.size() != 0;
        int i = 0;
        boolean z = false;
        while (i < allActions.length) {
            String str = allActions[i];
            i++;
            if (ACTION_PROCESS_TEXT.equals(str)) {
                if (this.mExternalActionsEnabled && (selection = this.mSelection) != null && !selection.text.isEmpty()) {
                    List<ResolveInfo> processTextExportedActivities = getProcessTextExportedActivities();
                    if (!processTextExportedActivities.isEmpty()) {
                        Iterator<ResolveInfo> it = processTextExportedActivities.iterator();
                        while (it.hasNext()) {
                            if (addProcessTextMenuItem(menu, i, it.next())) {
                                z = true;
                            }
                        }
                    }
                } else if (menu.findItem(i) != null) {
                    menu.removeGroup(i);
                    z = true;
                }
            } else if (isActionAvailable(str)) {
                if (menu.findItem(i) == null) {
                    prepareAction(str, menu.add(0, i, i, ""));
                    z = true;
                }
            } else if (menu.findItem(i) != null) {
                menu.removeItem(i);
                z = true;
            }
        }
        return z;
    }

    private boolean addProcessTextMenuItem(Menu menu, int i, ResolveInfo resolveInfo) {
        PackageManager packageManager = this.mActivity.getPackageManager();
        try {
            menu.add(i, i, i, resolveInfo.loadLabel(packageManager)).setIcon(resolveInfo.loadIcon(packageManager)).setIntent(getProcessTextIntent(resolveInfo));
            return true;
        } catch (RuntimeException e) {
            if (e.getCause() instanceof TransactionTooLargeException) {
                Log.e(LOGTAG, "Cannot add intent option", e);
                return false;
            }
            throw e;
        }
    }

    @Override // android.view.ActionMode.Callback
    public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
        ThreadUtils.assertOnUiThread();
        if (this.mRepopulatedMenu) {
            Menu menu = actionMode.getMenu();
            int size = menu.size();
            for (int i = 0; i < size; i++) {
                MenuItem item = menu.getItem(i);
                if (item == menuItem || (item.getItemId() == menuItem.getItemId() && item.getTitle().equals(menuItem.getTitle()))) {
                    menuItem = item;
                }
            }
            menuItem = null;
        }
        if (menuItem == null) {
            return false;
        }
        return performAction(getAllActions()[menuItem.getItemId() - 1], menuItem);
    }

    @Override // android.view.ActionMode.Callback
    public void onDestroyActionMode(ActionMode actionMode) throws Throwable {
        ThreadUtils.assertOnUiThread();
        if (!this.mUseFloatingToolbar) {
            clearSelection();
        }
        this.mSession = null;
        this.mSelection = null;
        this.mActionMode = null;
    }

    public void onGetContentRect(ActionMode actionMode, View view, Rect rect) {
        ThreadUtils.assertOnUiThread();
        GeckoSession.SelectionActionDelegate.Selection selection = this.mSelection;
        if (selection == null || selection.screenRect == null) {
            return;
        }
        Matrix matrix = new Matrix();
        this.mSession.getScreenToWindowManagerOffsetMatrix(matrix);
        RectF rectF = new RectF();
        matrix.mapRect(rectF, this.mSelection.screenRect);
        rectF.roundOut(rect);
    }

    @Override // org.mozilla.geckoview.GeckoSession.SelectionActionDelegate
    public void onShowActionRequest(GeckoSession geckoSession, GeckoSession.SelectionActionDelegate.Selection selection) {
        ThreadUtils.assertOnUiThread();
        this.mSession = geckoSession;
        this.mSelection = selection;
        if (this.mActionMode != null) {
            if (isActionAvailable()) {
                this.mActionMode.invalidate();
                return;
            } else {
                this.mActionMode.finish();
                return;
            }
        }
        ActionMode actionMode = this.mActionModeForClipboardPermission;
        if (actionMode != null) {
            actionMode.finish();
        } else if (this.mUseFloatingToolbar) {
            this.mActionMode = this.mActivity.startActionMode(new Callback2Wrapper(), 1);
        } else {
            this.mActionMode = this.mActivity.startActionMode(this);
        }
    }

    @Override // org.mozilla.geckoview.GeckoSession.SelectionActionDelegate
    public void onHideAction(GeckoSession geckoSession, int i) {
        ThreadUtils.assertOnUiThread();
        ActionMode actionMode = this.mActionMode;
        if (actionMode == null) {
            return;
        }
        if (i != 0) {
            if ((i == 1 || i == 2 || i == 3) && this.mUseFloatingToolbar) {
                actionMode.finish();
                return;
            }
            return;
        }
        actionMode.finish();
    }

    private class ClipboardPermissionCallback implements ActionMode.Callback {
        private GeckoResult<AllowOrDeny> mResult;

        @Override // android.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            return false;
        }

        public ClipboardPermissionCallback(GeckoResult<AllowOrDeny> geckoResult) {
            this.mResult = geckoResult;
        }

        @Override // android.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            return BasicSelectionActionDelegate.this.onCreateActionModeForClipboardPermission(actionMode, menu);
        }

        @Override // android.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            this.mResult.complete(AllowOrDeny.ALLOW);
            this.mResult = null;
            actionMode.finish();
            return true;
        }

        @Override // android.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            GeckoResult<AllowOrDeny> geckoResult = this.mResult;
            if (geckoResult != null) {
                geckoResult.complete(AllowOrDeny.DENY);
            }
            BasicSelectionActionDelegate.this.onDestroyActionModeForClipboardPermission(actionMode);
        }
    }

    private class ClipboardPermissionCallbackM extends ActionMode.Callback2 {
        private final Point mPoint;
        private GeckoResult<AllowOrDeny> mResult;
        private final GeckoSession mSession;

        @Override // android.view.ActionMode.Callback
        public boolean onPrepareActionMode(ActionMode actionMode, Menu menu) {
            return false;
        }

        public ClipboardPermissionCallbackM(GeckoSession geckoSession, Point point, GeckoResult<AllowOrDeny> geckoResult) {
            this.mSession = geckoSession;
            this.mPoint = point;
            this.mResult = geckoResult;
        }

        @Override // android.view.ActionMode.Callback
        public boolean onCreateActionMode(ActionMode actionMode, Menu menu) {
            return BasicSelectionActionDelegate.this.onCreateActionModeForClipboardPermission(actionMode, menu);
        }

        @Override // android.view.ActionMode.Callback
        public boolean onActionItemClicked(ActionMode actionMode, MenuItem menuItem) {
            this.mResult.complete(AllowOrDeny.ALLOW);
            this.mResult = null;
            actionMode.finish();
            return true;
        }

        @Override // android.view.ActionMode.Callback
        public void onDestroyActionMode(ActionMode actionMode) {
            GeckoResult<AllowOrDeny> geckoResult = this.mResult;
            if (geckoResult != null) {
                geckoResult.complete(AllowOrDeny.DENY);
            }
            BasicSelectionActionDelegate.this.onDestroyActionModeForClipboardPermission(actionMode);
        }

        @Override // android.view.ActionMode.Callback2
        public void onGetContentRect(ActionMode actionMode, View view, Rect rect) {
            super.onGetContentRect(actionMode, view, rect);
            Point point = this.mPoint;
            if (point == null) {
                return;
            }
            rect.set(point.x, this.mPoint.y, this.mPoint.x + 1, this.mPoint.y + 1);
        }
    }

    @Override // org.mozilla.geckoview.GeckoSession.SelectionActionDelegate
    public GeckoResult<AllowOrDeny> onShowClipboardPermissionRequest(GeckoSession geckoSession, GeckoSession.SelectionActionDelegate.ClipboardPermission clipboardPermission) {
        ThreadUtils.assertOnUiThread();
        GeckoResult<AllowOrDeny> geckoResult = new GeckoResult<>();
        ActionMode actionMode = this.mActionMode;
        if (actionMode != null) {
            actionMode.finish();
            this.mActionMode = null;
        }
        ActionMode actionMode2 = this.mActionModeForClipboardPermission;
        if (actionMode2 != null) {
            actionMode2.finish();
            this.mActionModeForClipboardPermission = null;
        }
        if (this.mUseFloatingToolbar) {
            this.mActionModeForClipboardPermission = this.mActivity.startActionMode(new ClipboardPermissionCallbackM(geckoSession, clipboardPermission.screenPoint, geckoResult), 1);
            return geckoResult;
        }
        this.mActionModeForClipboardPermission = this.mActivity.startActionMode(new ClipboardPermissionCallback(geckoResult));
        return geckoResult;
    }

    @Override // org.mozilla.geckoview.GeckoSession.SelectionActionDelegate
    public void onDismissClipboardPermissionRequest(GeckoSession geckoSession) {
        ThreadUtils.assertOnUiThread();
        ActionMode actionMode = this.mActionModeForClipboardPermission;
        if (actionMode != null) {
            actionMode.finish();
            this.mActionModeForClipboardPermission = null;
        }
    }

    boolean onCreateActionModeForClipboardPermission(ActionMode actionMode, Menu menu) {
        menu.add(0, 1, 1, "").setTitle(android.R.string.paste);
        return true;
    }

    void onDestroyActionModeForClipboardPermission(ActionMode actionMode) {
        this.mActionModeForClipboardPermission = null;
    }
}

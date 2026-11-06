package com.smartisanos.smartfolder.aoa.view;

import android.app.Dialog;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowInsets;

/** Stretch the custom dialog artwork to the window edges before the first frame is drawn. */
public final class DialogFill {
    private DialogFill() {}

    public static void apply(final Dialog dialog, final View content) {
        if (dialog == null || content == null) return;
        final Window window = dialog.getWindow();
        if (window == null) return;
        prepare(window, content);
        final View decor = window.getDecorView();
        if (Build.VERSION.SDK_INT >= 30) window.setDecorFitsSystemWindows(true);
        if (Build.VERSION.SDK_INT >= 20) {
            decor.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
                @Override
                public WindowInsets onApplyWindowInsets(View view, WindowInsets insets) {
                    view.setPadding(0, 0, 0, 0);
                    return insets;
                }
            });
        }
        decor.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() {
            @Override
            public boolean onPreDraw() {
                ViewTreeObserver observer = decor.getViewTreeObserver();
                if (observer.isAlive()) observer.removeOnPreDrawListener(this);
                boolean changed = stretch(content);
                return !changed;
            }
        });
    }

    private static void prepare(Window window, View content) {
        boolean night = (content.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES;
        int background = night ? content.getResources().getColor(0x7f0d0007) : Color.WHITE;
        window.setBackgroundDrawable(new ColorDrawable(background));
        float density = content.getResources().getDisplayMetrics().density;
        int side = Math.round(16f * density);
        int width = content.getResources().getDisplayMetrics().widthPixels - side * 2;
        window.setLayout(width, ViewGroup.LayoutParams.WRAP_CONTENT);
    }

    private static boolean stretch(View content) {
        boolean changed = false;
        View view = content;
        while (view != null) {
            if (view.getPaddingLeft() != 0 || view.getPaddingTop() != 0
                    || view.getPaddingRight() != 0 || view.getPaddingBottom() != 0) {
                view.setPadding(0, 0, 0, 0);
                changed = true;
            }
            ViewGroup.LayoutParams params = view.getLayoutParams();
            if (params != null) {
                if (params.width != ViewGroup.LayoutParams.MATCH_PARENT) {
                    params.width = ViewGroup.LayoutParams.MATCH_PARENT;
                    changed = true;
                }
                if (params instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams margin = (ViewGroup.MarginLayoutParams) params;
                    if (margin.leftMargin != 0 || margin.topMargin != 0
                            || margin.rightMargin != 0 || margin.bottomMargin != 0) {
                        margin.leftMargin = 0;
                        margin.topMargin = 0;
                        margin.rightMargin = 0;
                        margin.bottomMargin = 0;
                        changed = true;
                    }
                }
                if (changed) view.setLayoutParams(params);
            }
            ViewParent parent = view.getParent();
            if (!(parent instanceof View) || parent == content.getRootView()) break;
            view = (View) parent;
        }
        return changed;
    }
}

package com.smartisanos.smartfolder.aoa.h;

import android.app.Activity;
import android.app.Application;
import android.app.Dialog;
import android.app.UiModeManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.TextView;

/** Follow the system appearance, or keep a chosen light or dark appearance. */
public final class ThemeMode {
    public static final int FOLLOW = 0;
    public static final int LIGHT = 1;
    public static final int DARK = 2;

    private static final String PREFS = "handshaker_theme";
    private static final String KEY = "mode";
    private static final String APPLIED_AT = "applied_at";
    private static boolean sWatching;

    private ThemeMode() {}

    public static void apply(Context context) {
        if (context instanceof Application && !sWatching) {
            sWatching = true;
            ((Application) context).registerActivityLifecycleCallbacks(new ApplyBeforeCreate());
        }
        int mode = mode(context);
        if (mode == FOLLOW) {
            return;
        }
        int want = mode == DARK ? Configuration.UI_MODE_NIGHT_YES : Configuration.UI_MODE_NIGHT_NO;
        int have = context.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
        if (want == have) {
            return;
        }
        long now = System.currentTimeMillis();
        if (now - prefs(context).getLong(APPLIED_AT, 0L) < 4000L) {
            return;
        }
        requestSystemMode(context, mode);
    }

    public static void bind(final Activity activity) {
        int rowId = activity.getResources().getIdentifier(
                "setting_theme", "id", activity.getPackageName());
        int valueId = activity.getResources().getIdentifier(
                "setting_theme_value", "id", activity.getPackageName());
        if (rowId == 0 || valueId == 0) {
            return;
        }
        final TextView value = activity.findViewById(valueId);
        View row = activity.findViewById(rowId);
        if (value == null || row == null) {
            return;
        }
        value.setText(label(activity, mode(activity)));
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showChooser(activity, value);
            }
        });
    }

    private static void showChooser(final Activity activity, final TextView value) {
        int layout = activity.getResources().getIdentifier(
                "dialog_theme_mode", "layout", activity.getPackageName());
        if (layout == 0) {
            return;
        }
        final Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dialog.setContentView(layout);
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }
        int current = mode(activity);
        wire(dialog, "theme_follow", FOLLOW, current, activity, value);
        wire(dialog, "theme_light", LIGHT, current, activity, value);
        wire(dialog, "theme_dark", DARK, current, activity, value);
        dialog.show();
        if (dialog.getWindow() != null) {
            int side = Math.round(24f * activity.getResources().getDisplayMetrics().density);
            int width = activity.getResources().getDisplayMetrics().widthPixels - side * 2;
            dialog.getWindow().setLayout(width, ViewGroup.LayoutParams.WRAP_CONTENT);
        }
    }

    private static void wire(Dialog dialog, String name, final int choice, int current,
            final Activity activity, final TextView value) {
        int id = activity.getResources().getIdentifier(name, "id", activity.getPackageName());
        TextView row = dialog.findViewById(id);
        if (row == null) {
            return;
        }
        if (choice == current) {
            int color = activity.getResources().getIdentifier(
                    "setting_item_text_rigth_color", "color", activity.getPackageName());
            if (color != 0) {
                row.setTextColor(activity.getResources().getColor(color));
            }
        }
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dialog.dismiss();
                if (choice == mode(activity)) {
                    return;
                }
                prefs(activity).edit().putInt(KEY, choice).putLong(APPLIED_AT, System.currentTimeMillis()).commit();
                value.setText(label(activity, choice));
                requestSystemMode(activity, choice);
                force(activity);
                activity.recreate();
            }
        });
    }

    private static void requestSystemMode(Context context, int mode) {
        if (Build.VERSION.SDK_INT < 31) {
            return;
        }
        UiModeManager manager = (UiModeManager) context.getSystemService(Context.UI_MODE_SERVICE);
        if (manager == null) {
            return;
        }
        int system;
        if (mode == DARK) {
            system = UiModeManager.MODE_NIGHT_YES;
        } else if (mode == LIGHT) {
            system = UiModeManager.MODE_NIGHT_NO;
        } else {
            system = UiModeManager.MODE_NIGHT_AUTO;
        }
        manager.setApplicationNightMode(system);
    }

    private static void force(Activity activity) {
        int mode = mode(activity);
        if (mode == FOLLOW) {
            return;
        }
        int want = mode == DARK ? Configuration.UI_MODE_NIGHT_YES : Configuration.UI_MODE_NIGHT_NO;
        Configuration config = new Configuration(activity.getResources().getConfiguration());
        int have = config.uiMode & Configuration.UI_MODE_NIGHT_MASK;
        if (have == want) {
            return;
        }
        config.uiMode = (config.uiMode & ~Configuration.UI_MODE_NIGHT_MASK) | want;
        activity.getResources().updateConfiguration(config, activity.getResources().getDisplayMetrics());
    }

    private static int mode(Context context) {
        int mode = prefs(context).getInt(KEY, FOLLOW);
        if (mode != LIGHT && mode != DARK) {
            return FOLLOW;
        }
        return mode;
    }

    private static int label(Context context, int mode) {
        String name = mode == DARK ? "settings_theme_dark"
                : mode == LIGHT ? "settings_theme_light" : "settings_theme_system";
        return context.getResources().getIdentifier(name, "string", context.getPackageName());
    }

    private static SharedPreferences prefs(Context context) {
        return context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static final class ApplyBeforeCreate implements Application.ActivityLifecycleCallbacks {
        @Override
        public void onActivityPreCreated(Activity activity, Bundle savedInstanceState) {
            int mode = mode(activity);
            if (mode == FOLLOW) {
                return;
            }
            int want = mode == DARK ? Configuration.UI_MODE_NIGHT_YES : Configuration.UI_MODE_NIGHT_NO;
            Configuration config = new Configuration(
                    activity.getApplicationContext().getResources().getConfiguration());
            config.uiMode = (config.uiMode & ~Configuration.UI_MODE_NIGHT_MASK) | want;
            try {
                activity.applyOverrideConfiguration(config);
            } catch (IllegalStateException ignored) {
                force(activity);
            }
        }

        @Override public void onActivityCreated(Activity activity, Bundle savedInstanceState) {}
        @Override public void onActivityStarted(Activity activity) {}
        @Override public void onActivityResumed(Activity activity) {}
        @Override public void onActivityPaused(Activity activity) {}
        @Override public void onActivityStopped(Activity activity) {}
        @Override public void onActivitySaveInstanceState(Activity activity, Bundle outState) {}
        @Override public void onActivityDestroyed(Activity activity) {}
    }
}

package com.smartisanos.smartfolder.aoa.h;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.view.View;

/** Opens the Mac and Windows project pages from settings. */
public final class DesktopClients {
    private DesktopClients() {}

    public static void bind(final Activity activity) {
        open(activity, "setting_desktop_mac", "https://github.com/rianlu/handshaker-mac-maintained");
        open(activity, "setting_desktop_windows", "https://github.com/rianlu/handshaker-windows-maintained");
    }

    private static void open(final Activity activity, String idName, final String url) {
        int id = activity.getResources().getIdentifier(idName, "id", activity.getPackageName());
        if (id == 0) return;
        View row = activity.findViewById(id);
        if (row == null) return;
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
                intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
                activity.startActivity(intent);
            }
        });
    }
}

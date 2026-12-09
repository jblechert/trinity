/*
    SPDX-FileCopyrightText: 2026 Janis Blechert <janis@blechert.at>
    SPDX-License-Identifier: LGPL-2.0-or-later
*/

package org.kde.itinerary;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.util.Log;

import java.io.File;
import java.io.FileWriter;
import java.nio.charset.StandardCharsets;
import java.util.Date;

/** Ends the process once the Android main thread has stopped responding.
 *
 *  Qt for Android can deadlock the main thread while tearing down a window
 *  in the background (QTBUG-139004, fixed in Qt 6.12.1). The process then
 *  lives on without being able to show an activity, and every later start
 *  of the app shows nothing but its launch screen, until the user removes
 *  the app from the recent apps. Ending the process instead makes Android
 *  start the app afresh.
 *
 *  Where the main thread got stuck is logged, kept in the process state
 *  summary Android reports in the app's exit info, and appended to
 *  main-thread-hangs.txt in the app's external files directory.
 */
final class MainThreadWatchdog extends Thread
{
    private static final String TAG = "org.kde.itinerary";
    private static final long CHECK_INTERVAL_MS = 1000;
    /** How long the main thread may be unresponsive, in check intervals. */
    private static final int MAX_UNRESPONSIVE_CHECKS = 10;

    private static MainThreadWatchdog s_instance;

    private final Context m_context;
    private final Handler m_mainHandler = new Handler(Looper.getMainLooper());
    private volatile long m_answeredPing = 0;

    static synchronized void start(Context context)
    {
        if (s_instance == null) {
            s_instance = new MainThreadWatchdog(context.getApplicationContext());
            s_instance.start();
        }
    }

    private MainThreadWatchdog(Context context)
    {
        super("MainThreadWatchdog");
        setDaemon(true);
        m_context = context;
    }

    @Override
    public void run()
    {
        try {
            for (long ping = 1;; ++ping) {
                final long thisPing = ping;
                m_mainHandler.postAtFrontOfQueue(() -> m_answeredPing = thisPing);
                int unresponsiveChecks = 0;
                while (m_answeredPing != thisPing) {
                    final long before = SystemClock.uptimeMillis();
                    Thread.sleep(CHECK_INTERVAL_MS);
                    // a much longer sleep means the process was frozen in the background,
                    // give the main thread time to catch up after that
                    if (SystemClock.uptimeMillis() - before > 3 * CHECK_INTERVAL_MS) {
                        unresponsiveChecks = 0;
                    } else if (++unresponsiveChecks >= MAX_UNRESPONSIVE_CHECKS && m_answeredPing != thisPing) {
                        reportAndExit();
                    }
                }
                Thread.sleep(CHECK_INTERVAL_MS);
            }
        } catch (InterruptedException e) {
            // process is going away
        }
    }

    private void reportAndExit()
    {
        final StackTraceElement[] stack = Looper.getMainLooper().getThread().getStackTrace();
        final StringBuilder trace = new StringBuilder();
        for (StackTraceElement frame : stack) {
            trace.append("    at ").append(frame).append('\n');
        }
        Log.e(TAG, "Main thread unresponsive for " + MAX_UNRESPONSIVE_CHECKS * CHECK_INTERVAL_MS / 1000 + "s, ending the process:\n" + trace);

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            final StringBuilder summary = new StringBuilder("main thread hang:");
            for (StackTraceElement frame : stack) {
                summary.append(' ').append(frame.getClassName().replaceAll(".*\\.", "")).append('.').append(frame.getMethodName());
            }
            final byte[] bytes = summary.toString().getBytes(StandardCharsets.UTF_8);
            final byte[] truncated = java.util.Arrays.copyOf(bytes, Math.min(bytes.length, 128));
            try {
                m_context.getSystemService(ActivityManager.class).setProcessStateSummary(truncated);
            } catch (Exception e) {
                Log.w(TAG, "Failed to set process state summary: " + e);
            }
        }

        final File dir = m_context.getExternalFilesDir(null);
        if (dir != null) {
            try (FileWriter writer = new FileWriter(new File(dir, "main-thread-hangs.txt"), true)) {
                writer.write(new Date() + ": main thread unresponsive, ending the process\n" + trace + '\n');
            } catch (Exception e) {
                Log.w(TAG, "Failed to record main thread hang: " + e);
            }
        }

        Process.killProcess(Process.myPid());
    }
}

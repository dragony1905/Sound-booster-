package com.dragony.sesyukseltici;

import android.content.Context;
import android.content.SharedPreferences;

/** Tüm ayarlar tek yerde. Boost 0..200 (%), efekt güçleri 0..1000, EQ bantları milibel. */
final class Prefs {
    static final int MAX_BOOST = 200;
    static final int MB_PER_PERCENT = 10; // %100 = +10 dB

    static SharedPreferences of(Context c) { return c.getSharedPreferences("ayarlar", Context.MODE_PRIVATE); }
    static final int SAFE = 60;
    static int limit(Context c) { return of(c).getBoolean("loudOk", false) ? MAX_BOOST : SAFE; }
    static int boost(Context c) { return of(c).getInt("boost", 30); }
    static void setBoost(Context c, int v) { of(c).edit().putInt("boost", Math.max(0, Math.min(MAX_BOOST, v))).apply(); }
}

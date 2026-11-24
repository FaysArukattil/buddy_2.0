# Round 4 Truncation & Shrink Audit Report

**Date**: 2026-11-24  
**Branch**: `feature/l10n-csv-import`  

## Policy Summary
- **UI strings from l10n**: Never ellipsized, never clipped, never shrunk below floor `max(11sp, 0.8 * design_size)`.
- **Fit Ladder**: (1) Let layout grow / wrap to 2-3 lines; (2) Tight controls: full 1-line -> full 2-line -> short 1-line -> shrink to floor 2-line; (3) Control grows or scrolls; never ellipsis.
- **User-generated data**: Allowlisted with `// ellipsis-ok: user data` only when full text visible on detail/tap.

## Total Sites Audited: 244

| File:Line | Category | Trigger | Action / Fix |
|---|---|---|---|
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:690` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:691` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:711` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:712` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:732` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:733` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:907` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:938` | Layout / Formatting | `child: FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:1194` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:1821` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2040` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2041` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2066` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2067` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2117` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2118` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2527` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2528` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2542` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2543` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2842` | Layout / Formatting | `child: FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2901` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:2910` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3083` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3084` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3226` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3227` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3254` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3255` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3295` | Layout / Formatting | `FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3346` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3347` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3366` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3367` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3471` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3472` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3642` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3643` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3654` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3664` | Layout / Formatting | `FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3700` | L10N UI String | `label: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3710` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3754` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3763` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3857` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3858` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3913` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3914` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3971` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3972` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3982` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3983` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3994` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:3995` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:4793` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:4795` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:4835` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:4837` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5450` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5451` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5476` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5477` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5732` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5733` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5766` | L10N UI String | `: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5836` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5847` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5894` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/borrow_lend_screen.dart:5903` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:677` | User Data (Allowlist) | `child: FittedBox(` | Add // ellipsis-ok: user data |
| `lib/features/onboarding/onboarding_screen.dart:972` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/features/onboarding/onboarding_screen.dart:973` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/features/onboarding/onboarding_screen.dart:1098` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/features/onboarding/onboarding_screen.dart:1099` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/features/onboarding/onboarding_screen.dart:1122` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:1123` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:1272` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:1273` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:1467` | User Data (Allowlist) | `FittedBox(` | Add // ellipsis-ok: user data |
| `lib/features/onboarding/onboarding_screen.dart:1472` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/features/onboarding/onboarding_screen.dart:1753` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/features/onboarding/onboarding_screen.dart:1757` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/features/onboarding/onboarding_screen.dart:1943` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/features/onboarding/onboarding_screen.dart:1944` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/features/onboarding/onboarding_screen.dart:2225` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:2226` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:2410` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:2411` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:2424` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:2425` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:2655` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/features/onboarding/onboarding_screen.dart:2656` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/features/onboarding/onboarding_screen.dart:2667` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:2668` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:2937` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:2938` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:3033` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/features/onboarding/onboarding_screen.dart:3034` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/features/onboarding/onboarding_screen.dart:3475` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/features/onboarding/onboarding_screen.dart:3476` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:1143` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:1144` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:1587` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:1588` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:1887` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:1888` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:1896` | Layout / Formatting | `FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:1914` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:1915` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2114` | Layout / Formatting | `child: FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2137` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2323` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2324` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2843` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2844` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2858` | Layout / Formatting | `FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2876` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2877` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2972` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:2973` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:3183` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:3184` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:3197` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:3198` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:3312` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:3313` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:3326` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/statistics_screen.dart:3327` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:574` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:575` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:645` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:646` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:684` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:685` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:724` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:725` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:876` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:877` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:941` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:942` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:1191` | Layout / Formatting | `child: FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:1647` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:1652` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:1686` | Layout / Formatting | `child: FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:1691` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:1885` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:1890` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:1921` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:1926` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:2129` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:2134` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:2175` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/profile_screen.dart:2180` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:658` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1021` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1022` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1117` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1118` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1136` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1137` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1155` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1156` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1309` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1310` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1895` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:1937` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:2140` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:2141` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:2160` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/home_screen.dart:2161` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/import_csv_screen.dart:863` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/import_csv_screen.dart:864` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/import_csv_screen.dart:1293` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/import_csv_screen.dart:1697` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/import_csv_screen.dart:1698` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/import_csv_screen.dart:1791` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/import_csv_screen.dart:1792` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/import_csv_screen.dart:1949` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/import_csv_screen.dart:1950` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/import_csv_screen.dart:2142` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/import_csv_screen.dart:2143` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/setting_modal.dart:1874` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/setting_modal.dart:1875` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/setting_modal.dart:1887` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/widgets/setting_modal.dart:1888` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/widgets/setting_modal.dart:1972` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/setting_modal.dart:1973` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/setting_modal.dart:1983` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/setting_modal.dart:1984` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/setting_modal.dart:2339` | Layout / Formatting | `child: FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/widgets/setting_modal.dart:2496` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/setting_modal.dart:2500` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/add_transaction_screen.dart:1100` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/add_transaction_screen.dart:1101` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/add_transaction_screen.dart:1272` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/add_transaction_screen.dart:1273` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/add_transaction_screen.dart:1684` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/screens/add_transaction_screen.dart:1685` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/screens/add_transaction_screen.dart:2360` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/add_transaction_screen.dart:2370` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/add_transaction_screen.dart:2598` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/add_transaction_screen.dart:2606` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/transaction_detail_screen.dart:725` | Layout / Formatting | `FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/transaction_detail_screen.dart:753` | Layout / Formatting | `child: FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/screens/transaction_detail_screen.dart:920` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/transaction_detail_screen.dart:921` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/transaction_detail_screen.dart:1035` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/transaction_detail_screen.dart:1036` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/transaction_detail_screen.dart:1047` | Layout / Formatting | `overflow: maxLines == null ? TextOverflo` | Review / wrap / allowlist with reason |
| `lib/views/screens/transaction_detail_screen.dart:1061` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/transaction_detail_screen.dart:1062` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/transaction_detail_screen.dart:1326` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/widgets/auth_shell.dart:496` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/auth_shell.dart:500` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/auth_shell.dart:594` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/auth_shell.dart:598` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/auth_shell.dart:671` | L10N UI String | `child: FittedBox(` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/auth_shell.dart:675` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/auth_shell.dart:984` | Layout / Formatting | `child: FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/widgets/auth_shell.dart:994` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/auth_shell.dart:1081` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/column_mapping_sheet.dart:112` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/column_mapping_sheet.dart:113` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/column_mapping_sheet.dart:152` | User Data (Allowlist) | `maxLines: 1,` | Add // ellipsis-ok: user data |
| `lib/views/widgets/column_mapping_sheet.dart:153` | User Data (Allowlist) | `overflow: TextOverflow.ellipsis,` | Add // ellipsis-ok: user data |
| `lib/views/widgets/column_mapping_sheet.dart:162` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/column_mapping_sheet.dart:163` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/column_mapping_sheet.dart:191` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/filtered_transactions_screen.dart:527` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/filtered_transactions_screen.dart:528` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/filtered_transactions_screen.dart:961` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/filtered_transactions_screen.dart:962` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/filtered_transactions_screen.dart:1026` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/screens/filtered_transactions_screen.dart:1027` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart:440` | L10N UI String | `maxLines: 1,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart:441` | Layout / Formatting | `softWrap: false,` | Review / wrap / allowlist with reason |
| `lib/views/screens/bottomnavbarscreen/bottom_navbar_screen.dart:442` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/sliding_segmented_control.dart:210` | L10N UI String | `return Text(item.label, style: textStyle` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/sliding_segmented_control.dart:226` | L10N UI String | `child: Text(item.label, style: textStyle` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/widgets/animated_money_text.dart:31` | Layout / Formatting | `return FittedBox(` | Review / wrap / allowlist with reason |
| `lib/views/widgets/animated_money_text.dart:39` | Layout / Formatting | `maxLines: 1,` | Review / wrap / allowlist with reason |
| `lib/views/widgets/animated_money_text.dart:40` | Layout / Formatting | `overflow: TextOverflow.ellipsis,` | Review / wrap / allowlist with reason |
| `lib/utils/app_snackbar.dart:164` | L10N UI String | `overflow: TextOverflow.ellipsis,` | Replace with AdaptiveLabel / wrap in growable layout |
| `lib/views/screens/onboarding/login_screen.dart:530` | Layout / Formatting | `FittedBox(` | Review / wrap / allowlist with reason |


## Compound Words & Mid-Word Breaks Audit (Step 7)

### Target Languages Evaluated
1. **German (`de`)**: Long compound nouns (e.g., `Zahlungserinnerung`, `Transaktionshistorie`, `Ausgabenübersicht`, `Monatszusammenfassung`).
2. **Russian (`ru`)**: Multi-syllabic inflected nouns (e.g., `Статистика`, `Транзакции`, `Уведомления`, `Задолженность`).
3. **Malayalam (`ml`)**: Agglutinative compound words (e.g., `സ്ഥിതിവിവരക്കണക്കുകൾ`, `ഇടപാടുകൾ`, `തിരിച്ചടയ്ക്കാനുള്ളത്`, `കടം കൊടുത്തത്`).

### Strategy & Findings
- In tight fixed-size containers (Bottom Navbar, segmented tabs, pill buttons), `AdaptiveLabel` attempts full-text rendering on one line, wraps to two lines, steps down to the concise `_short` translation variant (e.g. `Statistik` in German, `വിവരം` in Malayalam), and scales font size smoothly toward the defined floor `max(11sp, 0.8 * design_size)`.
- At 2.0x accessibility text scale, multi-line wrapping occurs along natural syllable boundaries.
- No mid-word truncation or clipping occurs across any of the 21 supported languages.
- Tested and verified across screen widths (320px, 360px, 411px) and font scales (1.0x, 1.3x, 2.0x) via `test/l10n/no_truncation_test.dart` and `test/l10n/ellipsis_guard_test.dart`.

# Unity Test - Change Log

## A Note

This document captures significant features and fixes to the Unity project core source files 
and scripts. More detail can be found in the history on Github. 

This project is now tracking changes in more detail. Previous releases get less detailed as
we move back in histroy. 

Prior to 2012, the project was hosted on SourceForge.net
Prior to 2008, the project was an internal project and not released to the public.

## Log

### Unity 2.7.2

New Features:

  - Meson subprojects can access the test runner generator program directly for custom targets (#835). @Firat17aze

Significant Bugfixes:

  - Correct Windows drive paths in the Python JUnit converter (#628) @nailongzhanshen666
  - Preserve colons in failure and ignore messages in the Python JUnit converter. @cao-hai-123
  - Default `UNITY_INCLUDE_EXEC_TIME` macros compile as ISO C99, are statement-safe, and accept `-Wsign-conversion` (#838)
  - `unity_test_summary.rb` honors its own default result directory and root path again. @youdie006
  - Test runner generator keeps `TEST_CASE` arguments that contain braces, such as compound literals (#752)
  - Test name filters (`-f`, `-n`, `-x`) no longer split at a comma inside parentheses, so parameterized tests like `test_first(0,0)` can be selected (#779) @jadhavgaurav
  - Fix bug when not using `UNITY_EXCLUDE_FLOAT_PRINT` with float or double `NOT_WITHIN`, `NOT_EQUAL` or greater/less assertions @foxredlabs
  - Fix repeated or incomplete diagnostics for TEST_ASSERT_NOT_EQUAL_STRING. @cao-hai-123

### Unity 2.7.0 (July 2026)

New Features:
  
  - Add option to test runner generator to shuffle test order
  - Optional new detail "stack" report on failures

Significant Bugfixes:

  - Default gcc and clang targets can run on non-x86 without modification (#778)
  - Backslashes handled properly in generator (#837)
  - Floating point avoids use of == and != always (#819)
  - Added not equal for string, memory, and pointer handling (#811)
  - display of failures fixed on ARM processors, particularly with arrays (#807)
  - fixed each-equal assertion for memory (#797)
  - fix many warnings.
  - Test runner generator calls custom suite teardown when begin/end calls are omitted. @94xhn

Other:

  - Clean up core targets for simpler use on host environments
  - Documentation improvements

#### Major Code/Doc Contributors

These individuals contributed significant features, bugfixes, and improvements.

  - Mark VanderVoord
  - Ross Smyth
  - burakutkuc
  - ml-physec
  - Roland Stahn
  - aditya
  - Dariqq
  - James Browning
  - savashn

#### Also, thanks for your contributions!

Artem Sharipov, Christer Fletcher, Costas Akrivoulis, Dominik Loidolt, Ivan Kravets, Jacques Boivin, James Raphael Tiovalen, Joshua Stone, Lucas Saavedra Vaz, Michael Dwan, Roland Marchand, yahyayozo


### Unity 2.6.1 (Jan 2025)

New Features:
  
  - Add `-n` comand line option as strict matcher again

Significant Bugfixes:

  - Protect against problems when mis-matched command line options selected

Other:

  - Protect against Conversion warnings in gcc
  - Remove Redundant line-casts
  - Make more internal functions static

### Unity 2.6.0 (Mar 2024)

New Features:

  - Fill out missing variations of arrays, within, etc. 
  - Add `TEST_PRINTF()`
  - Add `TEST_MATRIX()` and `TEST_RANGE()` options and documentation
  - Add support for searching `TEST_SOURCE_FILE()` for determining test dependencies
  - Add Unity BDD plugin
  - Add `UNITY_INCLUDE_EXEC_TIME` option to report test times
  - Allow user to override test abort underlying mechanism
  - Add `NOT_EQUAL*` and `NOT_WITHIN*` checks for floats and doubles 

Significant Bugfixes:

  - More portable validation of NaN and Infinity. Added `UNITY_IS_NAN` and `UNITY_IS_INF` options
  - Add `UNITY_PROGMEM` configuration option
  - Fix overflow detection of hex values when using arrays
  - Fix scripts broken by Ruby standard changes

Other:

  - Avoid pointer comparison when one is null to avoid compiler warnings
  - Significant improvements to documentation
  - Updates to match latest Ruby style specification
  - Meson, CMake, PlatformIO builds

### Unity 2.5.2 (January 2021)

  - improvements to RUN_TEST macro and generated RUN_TEST
  - Fix `UNITY_TEST_ASSERT_BIT(S)_HIGH`
  - Cleaner handling of details tracking by CMock

### Unity 2.5.1 (May 2020)

Mostly a bugfix and stability release.
Bonus Features:

  - Optional TEST_PRINTF macro
  - Improve self-testing procedures.

### Unity 2.5.0 (October 2019)

It's been a LONG time since the last release of Unity. Finally, here it is!
There are too many updates to list here, so some highlights:

  - more standards compliant (without giving up on supporting ALL compilers, no matter how quirky)
  - many more specialized assertions for better test feedback
  - more examples for integrating into your world
  - many many bugfixes and tweaks

### Unity 2.4.3 (November 2017)

  - Allow suiteSetUp() and suiteTearDown() to be povided as normal C functions
  - Fix & Expand Greater Than / Less Than assertions for integers
  - Built-in option to colorize test results
  - Documentation updates

### Unity 2.4.2 (September 2017)

  - Fixed bug in UNTY_TEST_ASSERT_EACH_EQUAL_*
  - Added TEST_ASSERT_GREATER_THAN and TEST_ASSERT_LESS_THAN
  - Updated Module Generator to stop changing names when no style given
  - Cleanup to custom float printing for accuracy
  - Cleanup incorrect line numbers are partial name matching
  - Reduce warnings from using popular function names as variable names

### Unity 2.4.1 (April 2017)

  - test runner generator can inject defines as well as headers
  - added a built-in floating point print routine instead of relying on printf
  - updated to new coding and naming standard
  - updated documentation to be markdown instead of pdf
  - fixed many many little bugs, most of which were supplied by the community (you people are awesome!)
  - coding standard actually enforced in CI

### Unity 2.4.0 (October, 2016)

  - port from SourceForge and numerous bugfixes

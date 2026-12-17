/* =========================================================================
    Unity - A Test Framework for C
    ThrowTheSwitch.org
    Copyright (c) 2007-26 Mike Karlesky, Mark VanderVoord, & Greg Williams
    SPDX-License-Identifier: MIT
========================================================================= */

#include "unity_fixture.h"
#include <stdio.h>

/* Passthrough for linking when UNITY_OUTPUT_CHAR_W is overridden by test infrastructure */
void UnityOutputCharSpy(int c);
void UnityOutputCharSpy(int c) { (void)putchar(c); }

static void runAllTests(void)
{
    RUN_TEST_GROUP(UnityFixture);
    RUN_TEST_GROUP(UnityCommandOptions);
}

int main(int argc, const char* argv[])
{
    return UnityMain(argc, argv, runAllTests);
}


/* =========================================================================
    Unity - A Test Framework for C
    ThrowTheSwitch.org
    Copyright (c) 2007-26 Mike Karlesky, Mark VanderVoord, & Greg Williams
    SPDX-License-Identifier: MIT
========================================================================= */

/* This Test File Is Used To Verify The Warning When No Tests Are Found */

#include "unity.h"

void UnityOutputCharSpy(int c) { (void)putchar(c); }

void setUp(void) {}
void tearDown(void) {}

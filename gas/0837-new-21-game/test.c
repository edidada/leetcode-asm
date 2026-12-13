#include <stdio.h>
#include <math.h>
#include "leetcode.h"
#include "test_util.h"

static void near(double a, double b) {
    double d = a - b;
    if (d < 0) d = -d;
    CHECK(d < 1e-5);
}

int main(void) {
    near(new21Game(10, 1, 10), 1.0);
    near(new21Game(6, 1, 10), 0.6);
    near(new21Game(21, 17, 10), 0.73278);
    near(new21Game(0, 0, 1), 1.0);
    puts("837. New 21 Game: OK");
    return 0;
}
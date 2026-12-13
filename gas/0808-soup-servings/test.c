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
    near(soupServings(50), 0.625);
    near(soupServings(100), 0.71875);
    near(soupServings(0), 0.5);
    near(soupServings(10000), 1.0);
    puts("808. Soup Servings: OK");
    return 0;
}
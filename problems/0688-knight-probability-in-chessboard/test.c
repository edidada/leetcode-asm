#include <stdio.h>
#include <math.h>
#include "leetcode.h"
#include "test_util.h"

static void near(double a, double b) {
    double d = a - b;
    if (d < 0) d = -d;
    CHECK(d < 1e-9);
}

int main(void) {
    near(knightProbability(3, 2, 0, 0), 0.0625);
    near(knightProbability(1, 0, 0, 0), 1.0);
    near(knightProbability(1, 1, 0, 0), 0.0);
    near(knightProbability(3, 0, 1, 1), 1.0);
    near(knightProbability(8, 5, 3, 3), 0.47006865543172836);
    puts("688. Knight Probability in Chessboard: OK");
    return 0;
}
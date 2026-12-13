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
    int a[] = {9,1,2,3,9};
    int b[] = {1,2,3,4,5,6,7};
    int c[] = {1};
    near(largestSumOfAverages(a, 5, 3), 20.0);
    near(largestSumOfAverages(b, 7, 4), 20.5);
    near(largestSumOfAverages(c, 1, 1), 1.0);
    puts("813. Largest Sum of Averages: OK");
    return 0;
}
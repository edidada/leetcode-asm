#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int a1[2] = {1, 7};
    int b1[2] = {3, 11};
    int n = 0;
    int *cols = NULL;
    int **r1 = kSmallestPairs(a1, 2, b1, 2, 3, &n, &cols);
    CHECK_EQ_INT(n, 3);
    CHECK_EQ_INT(cols[0], 2);
    CHECK_EQ_INT(r1[0][0], 1); CHECK_EQ_INT(r1[0][1], 3);
    CHECK_EQ_INT(r1[1][0], 1); CHECK_EQ_INT(r1[1][1], 11);
    CHECK_EQ_INT(r1[2][0], 7); CHECK_EQ_INT(r1[2][1], 3);

    int a2[3] = {1, 1, 2};
    int b2[3] = {1, 2, 3};
    int n2 = 0;
    int *cols2 = NULL;
    int **r2 = kSmallestPairs(a2, 3, b2, 3, 2, &n2, &cols2);
    CHECK_EQ_INT(n2, 2);
    CHECK_EQ_INT(r2[0][0], 1); CHECK_EQ_INT(r2[0][1], 1);
    CHECK_EQ_INT(r2[1][0], 1); CHECK_EQ_INT(r2[1][1], 1);

    int a3[1] = {-10};
    int b3[1] = {3};
    int n3 = 0;
    int *cols3 = NULL;
    int **r3 = kSmallestPairs(a3, 1, b3, 1, 5, &n3, &cols3);
    CHECK_EQ_INT(n3, 1);
    CHECK_EQ_INT(r3[0][0], -10); CHECK_EQ_INT(r3[0][1], 3);
    puts("373. Find K Pairs with Smallest Sums: OK");
    return 0;
}
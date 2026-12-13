#include <stdio.h>
#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

static int distinct_diffs(int *a, int n) {
    int seen[64] = {0};
    for (int i = 0; i + 1 < n; i++) {
        int d = a[i] > a[i + 1] ? a[i] - a[i + 1] : a[i + 1] - a[i];
        if (d < 64) seen[d] = 1;
    }
    int c = 0;
    for (int i = 0; i < 64; i++) c += seen[i];
    return c;
}

int main(void) {
    int n1 = 0;
    int *r1 = constructArray(3, 1, &n1);
    CHECK_EQ_INT(n1, 3);
    CHECK_EQ_INT(distinct_diffs(r1, n1), 1);

    int n2 = 0;
    int *r2 = constructArray(3, 2, &n2);
    CHECK_EQ_INT(distinct_diffs(r2, n2), 2);

    int n3 = 0;
    int *r3 = constructArray(5, 3, &n3);
    CHECK_EQ_INT(n3, 5);
    CHECK_EQ_INT(distinct_diffs(r3, n3), 3);
    int used[8] = {0};
    for (int i = 0; i < 5; i++) used[r3[i]] = 1;
    for (int i = 1; i <= 5; i++) CHECK(used[i]);

    puts("667. Beautiful Arrangement II: OK");
    return 0;
}
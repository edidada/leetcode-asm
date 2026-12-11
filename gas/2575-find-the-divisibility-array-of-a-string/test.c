#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *divisibilityArray(char *word, int m, int *returnSize);

int main(void)
{
    static char w1[] = "998244353";
    int e1[] = {1, 1, 0, 0, 0, 1, 1, 0, 0};
    int sz = 0;
    int *r = divisibilityArray(w1, 3, &sz);
    CHECK_EQ_INT(sz, 9);
    CHECK_INT_ARRAY(r, e1, 9);

    static char w2[] = "1010";
    int e2[] = {0, 1, 0, 1};
    r = divisibilityArray(w2, 10, &sz);
    CHECK_EQ_INT(sz, 4);
    CHECK_INT_ARRAY(r, e2, 4);

    static char w3[] = "1";
    int e3[] = {1};
    r = divisibilityArray(w3, 1, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r, e3, 1);

    puts("2575. Find the Divisibility Array of a String: OK");
    return 0;
}

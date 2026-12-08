#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countPairs(int *hours, int hoursSize);

int main(void)
{
    int a1[] = {12, 12, 30, 24, 24};
    int a2[] = {72, 48, 24, 3};
    int a3[] = {1, 23, 1, 23};
    int a4[] = {24};
    static int big[100000];

    CHECK_EQ_INT(countPairs(a1, 5), 2);
    CHECK_EQ_INT(countPairs(a2, 4), 3);
    CHECK_EQ_INT(countPairs(a3, 4), 4);
    CHECK_EQ_INT(countPairs(a4, 1), 0);
    CHECK_EQ_INT(countPairs(a1, 0), 0);

    for (int i = 0; i < 100000; ++i) {
        big[i] = 12;
    }
    CHECK_EQ_INT(countPairs(big, 100000), 4999950000LL);

    puts("3185. Count Pairs That Form a Complete Day II: OK");
    return 0;
}

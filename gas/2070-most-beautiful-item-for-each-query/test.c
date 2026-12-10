#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *maximumBeauty(int **items, int itemsSize, int *itemsColSize,
                   int *queries, int queriesSize, int *returnSize);

int main(void)
{
    int sz = 0;

    int i1[] = {1, 2}, i2[] = {3, 2}, i3[] = {2, 4}, i4[] = {5, 6}, i5[] = {3, 5};
    int *it1[] = {i1, i2, i3, i4, i5};
    int ic1[] = {2, 2, 2, 2, 2};
    int q1[] = {1, 2, 3, 4, 5, 6};
    int *r1 = maximumBeauty(it1, 5, ic1, q1, 6, &sz);
    int e1[] = {2, 4, 5, 5, 6, 6};
    CHECK_EQ_INT(sz, 6);
    CHECK_INT_ARRAY(r1, e1, 6);

    int j1[] = {1, 2}, j2[] = {1, 2}, j3[] = {1, 3}, j4[] = {1, 4};
    int *it2[] = {j1, j2, j3, j4};
    int ic2[] = {2, 2, 2, 2};
    int q2[] = {1};
    int *r2 = maximumBeauty(it2, 4, ic2, q2, 1, &sz);
    int e2[] = {4};
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r2, e2, 1);

    int k1[] = {10, 1000};
    int *it3[] = {k1};
    int ic3[] = {2};
    int q3[] = {5, 10, 15};
    int *r3 = maximumBeauty(it3, 1, ic3, q3, 3, &sz);
    int e3[] = {0, 1000, 1000};
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r3, e3, 3);

    int m1[] = {1, 10}, m2[] = {2, 20}, m3[] = {3, 30}, m4[] = {4, 40};
    int *it4[] = {m1, m2, m3, m4};
    int ic4[] = {2, 2, 2, 2};
    int q4[] = {0, 2, 4, 6};
    int *r4 = maximumBeauty(it4, 4, ic4, q4, 4, &sz);
    int e4[] = {0, 20, 40, 40};
    CHECK_EQ_INT(sz, 4);
    CHECK_INT_ARRAY(r4, e4, 4);

    puts("2070. Most Beautiful Item for Each Query: OK");
    return 0;
}

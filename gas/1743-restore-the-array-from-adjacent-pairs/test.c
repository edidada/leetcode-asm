#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *restoreArray(int **adjacentPairs, int adjacentPairsSize,
                  int *adjacentPairsColSize, int *returnSize);

int main(void)
{
    int a1[] = {2, 1};
    int a2[] = {3, 4};
    int a3[] = {3, 2};
    int *p1[] = {a1, a2, a3};
    int c1[] = {2, 2, 2};
    int n1 = 0;
    int *r1 = restoreArray(p1, 3, c1, &n1);
    int e1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(n1, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int b1[] = {4, -2};
    int b2[] = {1, 4};
    int b3[] = {-3, 1};
    int *p2[] = {b1, b2, b3};
    int c2[] = {2, 2, 2};
    int n2 = 0;
    int *r2 = restoreArray(p2, 3, c2, &n2);
    int e2[] = {-3, 1, 4, -2};
    CHECK_EQ_INT(n2, 4);
    CHECK_INT_ARRAY(r2, e2, 4);

    int d1[] = {100000, -100000};
    int *p3[] = {d1};
    int c3[] = {2};
    int n3 = 0;
    int *r3 = restoreArray(p3, 1, c3, &n3);
    int e3[] = {-100000, 100000};
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, e3, 2);

    puts("1743. Restore the Array From Adjacent Pairs: OK");
    return 0;
}

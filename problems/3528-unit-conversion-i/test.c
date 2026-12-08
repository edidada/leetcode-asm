#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *baseUnitConversions(int **conversions, int conversionsSize,
                         int *conversionsColSize, int *returnSize);

int main(void)
{
    int c0[] = {0, 1, 2};
    int c1[] = {1, 2, 3};
    int *g1[] = {c0, c1};
    int s1[] = {3, 3};
    int n = 0;
    int *r = baseUnitConversions(g1, 2, s1, &n);
    int e1[] = {1, 2, 6};
    CHECK_EQ_INT(n, 3);
    CHECK_INT_ARRAY(r, e1, 3);

    int d0[] = {0, 1, 2};
    int d1[] = {0, 2, 3};
    int d2[] = {1, 3, 5};
    int d3[] = {1, 4, 6};
    int d4[] = {2, 5, 7};
    int d5[] = {4, 6, 30};
    int *g2[] = {d0, d1, d2, d3, d4, d5};
    int s2[] = {3, 3, 3, 3, 3, 3};
    r = baseUnitConversions(g2, 6, s2, &n);
    int e2[] = {1, 2, 3, 10, 12, 21, 360};
    CHECK_EQ_INT(n, 7);
    CHECK_INT_ARRAY(r, e2, 7);

    int f0[] = {0, 1, 1000000000};
    int f1[] = {1, 2, 1000000000};
    int *g3[] = {f0, f1};
    int s3[] = {3, 3};
    r = baseUnitConversions(g3, 2, s3, &n);
    int e3[] = {1, 1000000000, 49};
    CHECK_EQ_INT(n, 3);
    CHECK_INT_ARRAY(r, e3, 3);

    puts("3528. Unit Conversion I: OK");
    return 0;
}

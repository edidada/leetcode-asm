#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *minCosts(int *cost, int costSize, int *returnSize);

int main(void)
{
    int c1[] = {5, 3, 4, 1, 3, 2};
    int size1 = 0;
    int *r1 = minCosts(c1, 6, &size1);
    int e1[] = {5, 3, 3, 1, 1, 1};
    CHECK_EQ_INT(size1, 6);
    CHECK_INT_ARRAY(r1, e1, 6);

    int c2[] = {1, 2, 3};
    int size2 = 0;
    int *r2 = minCosts(c2, 3, &size2);
    int e2[] = {1, 1, 1};
    CHECK_EQ_INT(size2, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    int c3[] = {10};
    int size3 = 0;
    int *r3 = minCosts(c3, 1, &size3);
    int e3[] = {10};
    CHECK_EQ_INT(size3, 1);
    CHECK_INT_ARRAY(r3, e3, 1);

    puts("3502. Minimum Cost to Reach Every Position: OK");
    return 0;
}

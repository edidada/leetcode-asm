#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *maxScoreIndices(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a1[] = {0, 0, 1, 0};
    int e1[] = {2, 4};
    int rs = -1;
    int *r = maxScoreIndices(a1, 4, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(r, e1, 2);

    int a2[] = {0, 0, 0};
    int e2[] = {3};
    r = maxScoreIndices(a2, 3, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(r, e2, 1);

    int a3[] = {1, 1};
    int e3[] = {0};
    r = maxScoreIndices(a3, 2, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(r, e3, 1);

    int a4[] = {1, 0, 1};
    int e4[] = {0, 2};
    r = maxScoreIndices(a4, 3, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(r, e4, 2);

    int a5[] = {0};
    int e5[] = {1};
    r = maxScoreIndices(a5, 1, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(r, e5, 1);

    puts("2155. All Divisions With the Highest Score of a Binary Array: OK");
    return 0;
}

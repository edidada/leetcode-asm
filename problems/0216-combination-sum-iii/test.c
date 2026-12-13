#include "leetcode.h"
#include "test_util.h"

int **combinationSum3(int k, int n, int *returnSize, int **returnColumnSizes);

int main(void)
{
    int n = 0;
    int *cs = NULL;
    int **r = combinationSum3(3, 7, &n, &cs);
    CHECK_EQ_INT(n, 1);
    CHECK_EQ_INT(cs[0], 3);
    int e0[] = {1, 2, 4};
    CHECK_INT_ARRAY(r[0], e0, 3);

    int n2 = 0;
    int *cs2 = NULL;
    int **r2 = combinationSum3(3, 9, &n2, &cs2);
    CHECK_EQ_INT(n2, 3);
    int e1[] = {2, 3, 4}, e2[] = {1, 3, 5}, e3[] = {1, 2, 6};
    CHECK_INT_ARRAY(r2[0], e1, 3);
    CHECK_INT_ARRAY(r2[1], e2, 3);
    CHECK_INT_ARRAY(r2[2], e3, 3);

    int n3 = 99;
    int *cs3 = NULL;
    combinationSum3(4, 1, &n3, &cs3);
    CHECK_EQ_INT(n3, 0);

    int n4 = 0;
    int *cs4 = NULL;
    int **r4 = combinationSum3(9, 45, &n4, &cs4);
    CHECK_EQ_INT(n4, 1);
    int e9[] = {1, 2, 3, 4, 5, 6, 7, 8, 9};
    CHECK_INT_ARRAY(r4[0], e9, 9);

    int n5 = 5;
    int *cs5 = NULL;
    combinationSum3(2, 18, &n5, &cs5);
    CHECK_EQ_INT(n5, 0);

    puts("216. Combination Sum III: OK");
    return 0;
}
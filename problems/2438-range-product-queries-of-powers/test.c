#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *productQueries(int n, int **queries, int queriesSize, int *queriesColSize,
                    int *returnSize);

int main(void)
{
    int q1[] = {0, 1};
    int q2[] = {2, 2};
    int q3[] = {0, 3};
    int *qs1[] = {q1, q2, q3};
    int cs1[] = {2, 2, 2};
    int e1[] = {2, 4, 64};
    int n1 = 0;
    int *r1 = productQueries(15, qs1, 3, cs1, &n1);
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int q4[] = {0, 0};
    int *qs2[] = {q4};
    int cs2[] = {2};
    int e2[] = {2};
    int n2 = 0;
    int *r2 = productQueries(2, qs2, 1, cs2, &n2);
    CHECK_EQ_INT(n2, 1);
    CHECK_INT_ARRAY(r2, e2, 1);

    int q5[] = {0, 2};
    int q6[] = {1, 2};
    int *qs3[] = {q5, q6};
    int cs3[] = {2, 2};
    int e3[] = {8, 8};
    int n3 = 0;
    int *r3 = productQueries(7, qs3, 2, cs3, &n3);
    CHECK_EQ_INT(n3, 2);
    CHECK_INT_ARRAY(r3, e3, 2);

    int q7[] = {0, 0};
    int *qs4[] = {q7};
    int cs4[] = {2};
    int e4[] = {1};
    int n4 = 0;
    int *r4 = productQueries(1, qs4, 1, cs4, &n4);
    CHECK_EQ_INT(n4, 1);
    CHECK_INT_ARRAY(r4, e4, 1);

    puts("2438. Range Product Queries of Powers: OK");
    return 0;
}

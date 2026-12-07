#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *queryResults(int limit, int **queries, int queriesSize,
                  int *queriesColSize, int *returnSize);

int main(void)
{
    int a0[] = {1, 4};
    int a1[] = {2, 5};
    int a2[] = {1, 3};
    int a3[] = {3, 4};
    int *q1[] = {a0, a1, a2, a3};
    int c1[] = {2, 2, 2, 2};
    int rs1 = 0;
    int *r1 = queryResults(4, q1, 4, c1, &rs1);
    int e1[] = {1, 2, 2, 3};
    CHECK_EQ_INT(rs1, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int b0[] = {0, 1};
    int b1[] = {0, 2};
    int b2[] = {1, 3};
    int *q2[] = {b0, b1, b2};
    int c2[] = {2, 2, 2};
    int rs2 = 0;
    int *r2 = queryResults(4, q2, 3, c2, &rs2);
    int e2[] = {1, 1, 2};
    CHECK_EQ_INT(rs2, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    puts("3160. Find the Number of Distinct Colors Among the Balls: OK");
    return 0;
}

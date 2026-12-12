#include <stdbool.h>
#include "test_util.h"

int *sumEvenAfterQueries(int *nums, int numsSize, int **queries, int queriesSize,
                         int *queriesColSize, int *returnSize);

int main(void)
{
    int a[] = {1, 2, 3, 4};
    int q0[] = {1, 0}, q1[] = {-3, 1}, q2[] = {-4, 0}, q3[] = {2, 3};
    int *qs[] = {q0, q1, q2, q3};
    int cols[4] = {2, 2, 2, 2};
    int rs = 0;
    int *ans = sumEvenAfterQueries(a, 4, qs, 4, cols, &rs);
    CHECK_EQ_INT(rs, 4);
    int exp[4] = {8, 6, 2, 4};
    for (int i = 0; i < 4; i++)
        CHECK_EQ_INT(ans[i], exp[i]);

    int b[] = {1};
    int r0[] = {2, 0};
    int *qs2[] = {r0};
    int c2[1] = {2};
    int rs2 = 0;
    int *ans2 = sumEvenAfterQueries(b, 1, qs2, 1, c2, &rs2);
    CHECK_EQ_INT(rs2, 1);
    CHECK_EQ_INT(ans2[0], 0);

    puts("985. Sum of Even Numbers After Queries: OK");
    return 0;
}
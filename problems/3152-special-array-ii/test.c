#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool *isArraySpecial(int *nums, int numsSize, int **queries, int queriesSize,
                     int *queriesColSize, int *returnSize);

int main(void)
{
    int a[] = {3, 4, 1, 2, 6};
    int q1r0[] = {0, 4};
    int *q1[] = {q1r0};
    int qc1[] = {2};
    int rs1 = 0;
    bool *r1 = isArraySpecial(a, 5, q1, 1, qc1, &rs1);
    CHECK_EQ_INT(rs1, 1);
    CHECK(!r1[0]);

    int b[] = {4, 3, 1, 6};
    int q2r0[] = {0, 2};
    int q2r1[] = {2, 3};
    int *q2[] = {q2r0, q2r1};
    int qc2[] = {2, 2};
    int rs2 = 0;
    bool *r2 = isArraySpecial(b, 4, q2, 2, qc2, &rs2);
    CHECK_EQ_INT(rs2, 2);
    CHECK(!r2[0]);
    CHECK(r2[1]);

    int c[] = {2, 2, 2};
    int q3r0[] = {0, 1};
    int q3r1[] = {1, 2};
    int *q3[] = {q3r0, q3r1};
    int qc3[] = {2, 2};
    int rs3 = 0;
    bool *r3 = isArraySpecial(c, 3, q3, 2, qc3, &rs3);
    CHECK_EQ_INT(rs3, 2);
    CHECK(!r3[0]);
    CHECK(!r3[1]);

    puts("3152. Special Array II: OK");
    return 0;
}

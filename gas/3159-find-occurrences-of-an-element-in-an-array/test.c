#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *occurrencesOfElement(int *nums, int numsSize, int *queries,
                          int queriesSize, int x, int *returnSize);

int main(void)
{
    int a[] = {1, 3, 1, 7};
    int qa[] = {1, 3, 2, 4};
    int rs1 = 0;
    int *r1 = occurrencesOfElement(a, 4, qa, 4, 1, &rs1);
    int e1[] = {0, -1, 2, -1};
    CHECK_EQ_INT(rs1, 4);
    CHECK_INT_ARRAY(r1, e1, 4);

    int b[] = {1, 2, 3};
    int qb[] = {10};
    int rs2 = 0;
    int *r2 = occurrencesOfElement(b, 3, qb, 1, 5, &rs2);
    int e2[] = {-1};
    CHECK_EQ_INT(rs2, 1);
    CHECK_INT_ARRAY(r2, e2, 1);

    int c[] = {5, 5, 5};
    int qc[] = {1, 2, 3};
    int rs3 = 0;
    int *r3 = occurrencesOfElement(c, 3, qc, 3, 5, &rs3);
    int e3[] = {0, 1, 2};
    CHECK_EQ_INT(rs3, 3);
    CHECK_INT_ARRAY(r3, e3, 3);

    puts("3159. Find Occurrences of an Element in an Array: OK");
    return 0;
}

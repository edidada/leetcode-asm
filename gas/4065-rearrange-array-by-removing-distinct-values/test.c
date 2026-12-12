#include <stdbool.h>
#include "test_util.h"

int *rearrangeArray(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {3, 1, 3, 2, 1, 3};
    int rs = 0;
    int *r = rearrangeArray(a, 6, &rs);
    int exp[6] = {1, 2, 3, 1, 3, 3};
    CHECK_EQ_INT(rs, 6);
    for (int i = 0; i < 6; i++)
        CHECK_EQ_INT(r[i], exp[i]);

    int b[] = {5};
    int rs2 = 0;
    int *r2 = rearrangeArray(b, 1, &rs2);
    CHECK_EQ_INT(rs2, 1);
    CHECK_EQ_INT(r2[0], 5);

    int c[] = {2, 2, 1, 1};
    int rs3 = 0;
    int *r3 = rearrangeArray(c, 4, &rs3);
    int exp3[4] = {1, 2, 1, 2};
    CHECK_EQ_INT(rs3, 4);
    for (int i = 0; i < 4; i++)
        CHECK_EQ_INT(r3[i], exp3[i]);

    puts("4065. Rearrange Array by Removing Distinct Values: OK");
    return 0;
}
#include <stdbool.h>
#include "test_util.h"

int *addToArrayForm(int *num, int numSize, int k, int *returnSize);

int main(void)
{
    int a[] = {1, 2, 0, 0};
    int rs = 0;
    int *r = addToArrayForm(a, 4, 34, &rs);
    int e1[4] = {1, 2, 3, 4};
    CHECK_EQ_INT(rs, 4);
    for (int i = 0; i < 4; i++)
        CHECK_EQ_INT(r[i], e1[i]);

    int b[] = {2, 7, 4};
    int rs2 = 0;
    int *r2 = addToArrayForm(b, 3, 181, &rs2);
    int e2[3] = {4, 5, 5};
    CHECK_EQ_INT(rs2, 3);
    for (int i = 0; i < 3; i++)
        CHECK_EQ_INT(r2[i], e2[i]);

    int c[] = {2, 1, 5};
    int rs3 = 0;
    int *r3 = addToArrayForm(c, 3, 806, &rs3);
    int e3[4] = {1, 0, 2, 1};
    CHECK_EQ_INT(rs3, 4);
    for (int i = 0; i < 4; i++)
        CHECK_EQ_INT(r3[i], e3[i]);

    int d[] = {0};
    int rs4 = 0;
    int *r4 = addToArrayForm(d, 1, 1000, &rs4);
    CHECK_EQ_INT(rs4, 4);
    CHECK_EQ_INT(r4[0], 1);
    CHECK_EQ_INT(r4[1], 0);
    CHECK_EQ_INT(r4[2], 0);
    CHECK_EQ_INT(r4[3], 0);

    puts("989. Add to Array-Form of Integer: OK");
    return 0;
}
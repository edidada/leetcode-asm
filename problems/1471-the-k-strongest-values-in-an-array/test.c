#include <stdbool.h>
#include "test_util.h"

int *getStrongest(int *arr, int arrSize, int k, int *returnSize);

int main(void)
{
    int a1[5] = {1, 2, 3, 4, 5};
    int rs = 0;
    int *o1 = getStrongest(a1, 5, 2, &rs);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(o1[0], 5);
    CHECK_EQ_INT(o1[1], 1);

    int a2[5] = {1, 1, 3, 5, 5};
    rs = 0;
    int *o2 = getStrongest(a2, 5, 2, &rs);
    CHECK_EQ_INT(o2[0], 5);
    CHECK_EQ_INT(o2[1], 5);

    int a3[6] = {6, 7, 11, 7, 6, 8};
    rs = 0;
    int *o3 = getStrongest(a3, 6, 5, &rs);
    CHECK_EQ_INT(rs, 5);
    CHECK_EQ_INT(o3[0], 11);
    CHECK_EQ_INT(o3[1], 8);

    int a4[1] = {-7};
    rs = 0;
    int *o4 = getStrongest(a4, 1, 1, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(o4[0], -7);

    puts("1471. The k Strongest Values in an Array: OK");
    return 0;
}
#include "test_util.h"

int isGoodArray(int *nums, int numsSize);

int main(void)
{
    int a[3] = {12, 5, 7};
    CHECK_EQ_INT(isGoodArray(a, 3), 1);

    int b[2] = {29, 6};
    CHECK_EQ_INT(isGoodArray(b, 2), 1);

    int c[2] = {3, 6};
    CHECK_EQ_INT(isGoodArray(c, 2), 0);

    int d[1] = {1};
    CHECK_EQ_INT(isGoodArray(d, 1), 1);
    puts("1250. Check If It Is a Good Array: OK");
    return 0;
}
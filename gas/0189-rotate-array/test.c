#include "test_util.h"

void rotate(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5, 6, 7};
    int e1[] = {5, 6, 7, 1, 2, 3, 4};
    rotate(a1, 7, 3);
    CHECK_INT_ARRAY(a1, e1, 7);

    int a2[] = {-1, -100, 3, 99};
    int e2[] = {3, 99, -1, -100};
    rotate(a2, 4, 2);
    CHECK_INT_ARRAY(a2, e2, 4);

    int a3[] = {1, 2};
    int e3[] = {2, 1};
    rotate(a3, 2, 3);
    CHECK_INT_ARRAY(a3, e3, 2);

    int a4[] = {1, 2, 3};
    int e4[] = {1, 2, 3};
    rotate(a4, 3, 3);
    CHECK_INT_ARRAY(a4, e4, 3);

    puts("189. Rotate Array: OK");
    return 0;
}

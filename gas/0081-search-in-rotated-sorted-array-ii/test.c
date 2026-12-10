#include "test_util.h"

int search2(int *nums, int numsSize, int target);

int main(void)
{
    int a[] = {2, 5, 6, 0, 0, 1, 2};
    CHECK_EQ_INT(search2(a, 7, 0), 1);
    CHECK_EQ_INT(search2(a, 7, 3), 0);
    CHECK_EQ_INT(search2(a, 7, 2), 1);
    CHECK_EQ_INT(search2(a, 7, 6), 1);

    int b[] = {1, 0, 1, 1, 1};
    CHECK_EQ_INT(search2(b, 5, 0), 1);

    int c[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(search2(c, 5, 0), 0);
    CHECK_EQ_INT(search2(c, 5, 1), 1);

    puts("81. Search in Rotated Sorted Array II: OK");
    return 0;
}

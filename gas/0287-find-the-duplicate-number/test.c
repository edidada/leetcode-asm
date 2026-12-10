#include "test_util.h"

int findDuplicate(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 4, 2, 2};
    CHECK_EQ_INT(findDuplicate(a1, 5), 2);

    int a2[] = {3, 1, 3, 4, 2};
    CHECK_EQ_INT(findDuplicate(a2, 5), 3);

    int a3[] = {1, 1};
    CHECK_EQ_INT(findDuplicate(a3, 2), 1);

    int a4[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(findDuplicate(a4, 5), 2);

    puts("287. Find the Duplicate Number: OK");
    return 0;
}

#include "test_util.h"

int missingMultiple(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {8, 2, 3, 4, 6};
    CHECK_EQ_INT(missingMultiple(a1, 5, 2), 10);

    int a2[] = {1, 4, 7, 10, 15};
    CHECK_EQ_INT(missingMultiple(a2, 5, 5), 5);

    int a3[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
    CHECK_EQ_INT(missingMultiple(a3, 10, 1), 11);

    int a4[] = {5};
    CHECK_EQ_INT(missingMultiple(a4, 1, 5), 10);

    puts("3718. Smallest Missing Multiple of K: OK");
    return 0;
}

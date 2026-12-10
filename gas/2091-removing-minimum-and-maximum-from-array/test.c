#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumDeletions(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 10, 7, 5, 4, 1, 8, 6};
    CHECK_EQ_INT(minimumDeletions(a1, 8), 5);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minimumDeletions(a2, 4), 2);

    int a3[] = {1};
    CHECK_EQ_INT(minimumDeletions(a3, 1), 1);

    int a4[] = {3, 1, 2};
    CHECK_EQ_INT(minimumDeletions(a4, 3), 2);

    int a5[] = {1, 2};
    CHECK_EQ_INT(minimumDeletions(a5, 2), 2);

    int a6[] = {5, 1, 9, 3, 7};
    CHECK_EQ_INT(minimumDeletions(a6, 5), 3);

    puts("2091. Removing Minimum and Maximum From Array: OK");
    return 0;
}

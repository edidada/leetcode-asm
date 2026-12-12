#include <stdbool.h>
#include "test_util.h"

int findMirrorException(int *nums, int numsSize);

int main(void)
{
    int a[] = {19, 18, 18, 18, 91};
    CHECK_EQ_INT(findMirrorException(a, 5), 18);

    int b[] = {7};
    CHECK_EQ_INT(findMirrorException(b, 1), -1);

    int c[] = {10, 1};
    CHECK_EQ_INT(findMirrorException(c, 2), -1);

    int d[] = {12, 21, 30};
    CHECK_EQ_INT(findMirrorException(d, 3), 30);

    int e[] = {100};
    CHECK_EQ_INT(findMirrorException(e, 1), 100);

    puts("4125. Find the Mirror Exception: OK");
    return 0;
}
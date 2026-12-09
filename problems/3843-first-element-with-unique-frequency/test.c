#include <stdbool.h>
#include "test_util.h"

int firstUniqueFreq(int *nums, int numsSize);

int main(void)
{
    int a[] = {20, 10, 30, 30};
    CHECK_EQ_INT(firstUniqueFreq(a, 4), 30);
    int b[] = {1, 1, 2, 2, 3};
    CHECK_EQ_INT(firstUniqueFreq(b, 5), 3);
    int c[] = {5, 5};
    CHECK_EQ_INT(firstUniqueFreq(c, 2), 5);
    int d[] = {7, 8, 8, 7, 9};
    CHECK_EQ_INT(firstUniqueFreq(d, 5), 9);
    int e[] = {4};
    CHECK_EQ_INT(firstUniqueFreq(e, 1), 4);

    puts("3843. First Element with Unique Frequency: OK");
    return 0;
}
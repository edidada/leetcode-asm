#include "test_util.h"

int longestNiceSubarray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 8, 48, 10};
    CHECK_EQ_INT(longestNiceSubarray(a1, 5), 3);

    int a2[] = {3, 1, 5, 11, 13};
    CHECK_EQ_INT(longestNiceSubarray(a2, 5), 1);

    int a3[] = {744437702, 379056602, 145555074, 392756761, 560864007};
    CHECK_EQ_INT(longestNiceSubarray(a3, 5), 1);

    int a4[] = {1, 2, 4, 8};
    CHECK_EQ_INT(longestNiceSubarray(a4, 4), 4);

    puts("2401. Longest Nice Subarray: OK");
    return 0;
}

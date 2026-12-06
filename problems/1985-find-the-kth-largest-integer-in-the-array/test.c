#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *kthLargestNumber(char **nums, int numsSize, int k);

int main(void)
{
    char *a1[] = {"3", "6", "7", "10"};
    CHECK_STR_EQ(kthLargestNumber(a1, 4, 4), "3");

    char *a2[] = {"2", "21", "12", "1"};
    CHECK_STR_EQ(kthLargestNumber(a2, 4, 3), "2");

    char *a3[] = {"0", "0"};
    CHECK_STR_EQ(kthLargestNumber(a3, 2, 2), "0");

    char *a4[] = {"10", "100", "1000"};
    CHECK_STR_EQ(kthLargestNumber(a4, 3, 2), "100");

    char *a5[] = {"1"};
    CHECK_STR_EQ(kthLargestNumber(a5, 1, 1), "1");

    puts("1985. Find the Kth Largest Integer in the Array: OK");
    return 0;
}

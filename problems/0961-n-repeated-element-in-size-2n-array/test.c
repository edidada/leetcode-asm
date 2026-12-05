#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 2, 3, 3};
    CHECK_EQ_INT(repeatedNTimes(a1, 4), 3);

    int a2[] = {2, 1, 2, 5, 3, 2};
    CHECK_EQ_INT(repeatedNTimes(a2, 6), 2);

    int a3[] = {5, 1, 5, 2, 5, 3, 5, 4};
    CHECK_EQ_INT(repeatedNTimes(a3, 8), 5);

    int a4[] = {9, 9};
    CHECK_EQ_INT(repeatedNTimes(a4, 2), 9);

    puts("961. N-Repeated Element in Size 2N Array: OK");
    return 0;
}

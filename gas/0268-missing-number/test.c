#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {3, 0, 1};
    CHECK_EQ_INT(missingNumber(a1, 3), 2);

    int a2[] = {0, 1};
    CHECK_EQ_INT(missingNumber(a2, 2), 2);

    int a3[] = {9, 6, 4, 2, 3, 5, 7, 0, 1};
    CHECK_EQ_INT(missingNumber(a3, 9), 8);

    int a4[] = {0};
    CHECK_EQ_INT(missingNumber(a4, 1), 1);

    int a5[] = {1};
    CHECK_EQ_INT(missingNumber(a5, 1), 0);

    CHECK_EQ_INT(missingNumber(a5, 0), 0);

    puts("268. Missing Number: OK");
    return 0;
}

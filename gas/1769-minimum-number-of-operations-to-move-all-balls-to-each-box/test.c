#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *minOperations(char *boxes, int *returnSize);

static void check_case(char *boxes, int *expected, int expected_size)
{
    int return_size = -1;
    int *result = minOperations(boxes, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    char b1[] = "110";
    int e1[] = {1, 1, 3};
    check_case(b1, e1, 3);

    char b2[] = "001011";
    int e2[] = {11, 8, 5, 4, 3, 4};
    check_case(b2, e2, 6);

    char b3[] = "0";
    int e3[] = {0};
    check_case(b3, e3, 1);

    char b4[] = "111";
    int e4[] = {3, 2, 3};
    check_case(b4, e4, 3);

    puts("1769. Minimum Number of Operations to Move All Balls to Each Box: OK");
    return 0;
}

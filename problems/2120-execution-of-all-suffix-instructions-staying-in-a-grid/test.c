#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *executeInstructions(int n, int *startPos, int startPosSize, char *s,
                         int *returnSize);

static void check_case(int n, int *start, char *s, int *expected, int m)
{
    int return_size = -1;
    int *result = executeInstructions(n, start, 2, s, &return_size);
    CHECK_EQ_INT(return_size, m);
    CHECK_INT_ARRAY(result, expected, m);
}

int main(void)
{
    int s1[] = {0, 1};
    char in1[] = "RRDDLU";
    int e1[] = {1, 5, 4, 3, 1, 0};
    check_case(3, s1, in1, e1, 6);

    int s2[] = {1, 1};
    char in2[] = "LURD";
    int e2[] = {4, 1, 0, 0};
    check_case(2, s2, in2, e2, 4);

    int s3[] = {0, 0};
    char in3[] = "LR";
    int e3[] = {0, 0};
    check_case(1, s3, in3, e3, 2);

    puts("2120. Execution of All Suffix Instructions Staying in a Grid: OK");
    return 0;
}

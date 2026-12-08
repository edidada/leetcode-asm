#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxScore(int *a, int aSize, int *b, int bSize);

int main(void)
{
    int a1[] = {3, 2, 5, 6};
    int b1[] = {2, -6, 4, -5, -3, 2, -7};
    CHECK_EQ_INT(maxScore(a1, 4, b1, 7), 26);

    int a2[] = {-1, 4, 5, -2};
    int b2[] = {-5, -1, -3, -2, -4};
    CHECK_EQ_INT(maxScore(a2, 4, b2, 5), -1);

    int a3[] = {1, 1, 1, 1};
    int b3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maxScore(a3, 4, b3, 4), 4);

    int a4[] = {1, 2, 3, 4};
    int b4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxScore(a4, 4, b4, 4), 30);

    int a5[] = {0, 0, 0, 0};
    int b5[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxScore(a5, 4, b5, 4), 0);

    int a6[] = {-1, -1, -1, -1};
    int b6[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxScore(a6, 4, b6, 4), -10);

    puts("3290. Maximum Multiplication Score: OK");
    return 0;
}

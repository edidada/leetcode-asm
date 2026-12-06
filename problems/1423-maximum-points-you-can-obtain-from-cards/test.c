#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxScore(int *cardPoints, int cardPointsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5, 6, 1};
    CHECK_EQ_INT(maxScore(a1, 7, 3), 12);

    int a2[] = {2, 2, 2};
    CHECK_EQ_INT(maxScore(a2, 3, 2), 4);

    int a3[] = {9, 7, 7, 9, 7, 7, 9};
    CHECK_EQ_INT(maxScore(a3, 7, 7), 55);

    int a4[] = {1, 1000, 1};
    CHECK_EQ_INT(maxScore(a4, 3, 1), 1);

    int a5[] = {1, 79, 80, 1, 1, 1, 200, 1};
    CHECK_EQ_INT(maxScore(a5, 8, 3), 202);

    int a6[] = {5};
    CHECK_EQ_INT(maxScore(a6, 1, 0), 0);

    puts("1423. Maximum Points You Can Obtain from Cards: OK");
    return 0;
}

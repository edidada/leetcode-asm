#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxPossibleScore(int *start, int startSize, int d);

int main(void)
{
    int a1[] = {6, 0, 3};
    CHECK_EQ_INT(maxPossibleScore(a1, 3, 2), 4);

    int a2[] = {2, 6, 13, 13};
    CHECK_EQ_INT(maxPossibleScore(a2, 4, 5), 5);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(maxPossibleScore(a3, 3, 0), 1);

    int a4[] = {0, 2, 5};
    CHECK_EQ_INT(maxPossibleScore(a4, 3, 10), 7);

    int a5[] = {0, 0};
    CHECK_EQ_INT(maxPossibleScore(a5, 2, 0), 0);

    int a6[] = {0};
    CHECK_EQ_INT(maxPossibleScore(a6, 1, 100), 0);

    int a7[] = {10, 10, 10};
    CHECK_EQ_INT(maxPossibleScore(a7, 3, 5), 2);

    puts("3281. Maximize Score of Numbers in Ranges: OK");
    return 0;
}

#include "test_util.h"

int findWinningPlayer(int *skills, int skillsSize, int k);

int main(void)
{
    int a1[] = {4, 2, 6, 3, 9};
    CHECK_EQ_INT(findWinningPlayer(a1, 5, 2), 2);

    int a2[] = {2, 5, 4};
    CHECK_EQ_INT(findWinningPlayer(a2, 3, 3), 1);

    int a3[] = {1, 2};
    CHECK_EQ_INT(findWinningPlayer(a3, 2, 1), 1);

    int a4[] = {9, 1, 2, 3};
    CHECK_EQ_INT(findWinningPlayer(a4, 4, 100), 0);

    puts("3175. Find the First Player to Win K Games in a Row: OK");
    return 0;
}

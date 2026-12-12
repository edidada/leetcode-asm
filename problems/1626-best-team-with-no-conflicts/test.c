#include "test_util.h"

int bestTeamScore(int *scores, int scoresSize, int *ages, int agesSize);

int main(void)
{
    int s1[] = {1, 3, 5, 10, 15}, a1[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(bestTeamScore(s1, 5, a1, 5), 34);

    int s2[] = {4, 5, 6, 5}, a2[] = {2, 1, 2, 1};
    CHECK_EQ_INT(bestTeamScore(s2, 4, a2, 4), 16);

    int s3[] = {1, 2, 3, 5}, a3[] = {8, 9, 10, 1};
    CHECK_EQ_INT(bestTeamScore(s3, 4, a3, 4), 6);

    int s4[] = {9, 2, 8, 8, 2}, a4[] = {4, 1, 1, 4, 3};
    CHECK_EQ_INT(bestTeamScore(s4, 5, a4, 5), 27);

    puts("1626. Best Team With No Conflicts: OK");
    return 0;
}

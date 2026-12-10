#include "test_util.h"

int minDifficulty(int *jobDifficulty, int jobDifficultySize, int d);

int main(void)
{
    int a[] = {6, 5, 4, 3, 2, 1};
    CHECK_EQ_INT(minDifficulty(a, 6, 2), 7);
    int b[] = {9, 9, 9};
    CHECK_EQ_INT(minDifficulty(b, 3, 4), -1);
    int c[] = {1, 1, 1};
    CHECK_EQ_INT(minDifficulty(c, 3, 3), 3);
    int d[] = {11, 111, 22, 222, 33, 333, 44, 444};
    CHECK_EQ_INT(minDifficulty(d, 8, 6), 843);
    puts("1335. Minimum Difficulty of a Job Schedule: OK");
    return 0;
}
#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int matchPlayersAndTrainers(int *players, int playersSize, int *trainers,
                            int trainersSize);

int main(void)
{
    int p1[] = {4, 7, 9};
    int t1[] = {8, 2, 5, 8};
    CHECK_EQ_INT(matchPlayersAndTrainers(p1, 3, t1, 4), 2);

    int p2[] = {1, 1, 1};
    int t2[] = {10};
    CHECK_EQ_INT(matchPlayersAndTrainers(p2, 3, t2, 1), 1);

    int p3[] = {5, 5, 5};
    int t3[] = {1, 1, 1};
    CHECK_EQ_INT(matchPlayersAndTrainers(p3, 3, t3, 3), 0);

    int p4[] = {10, 10};
    int t4[] = {10, 10, 10};
    CHECK_EQ_INT(matchPlayersAndTrainers(p4, 2, t4, 3), 2);

    int p5[] = {1, 2, 3};
    int t5[] = {3, 2, 1};
    CHECK_EQ_INT(matchPlayersAndTrainers(p5, 3, t5, 3), 3);

    puts("2410. Maximum Matching of Players With Trainers: OK");
    return 0;
}

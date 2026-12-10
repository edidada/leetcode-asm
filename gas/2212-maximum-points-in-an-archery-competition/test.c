#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *maximumBobPoints(int numArrows, int *aliceArrows, int aliceArrowsSize,
                      int *returnSize);

static int total_arrows(const int *bob)
{
    int sum = 0;
    for (int i = 0; i < 12; ++i)
        sum += bob[i];
    return sum;
}

static int bob_score(const int *bob, const int *alice)
{
    int score = 0;
    for (int i = 0; i < 12; ++i)
        if (bob[i] > alice[i])
            score += i;
    return score;
}

static void check(int arrows, const int *alice, int expected_score)
{
    int return_size = -1;
    int *bob = maximumBobPoints(arrows, (int *)alice, 12, &return_size);
    CHECK_EQ_INT(return_size, 12);
    CHECK_EQ_INT(total_arrows(bob), arrows);
    CHECK_EQ_INT(bob_score(bob, alice), expected_score);
}

int main(void)
{
    int alice1[12] = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0};
    check(3, alice1, 30);
    check(2, alice1, 21);
    check(5, alice1, 45);

    int alice2[12] = {1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0};
    check(1, alice2, 11);

    int alice3[12] = {2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2};
    check(1, alice3, 0);

    puts("2212. Maximum Points in an Archery Competition: OK");
    return 0;
}

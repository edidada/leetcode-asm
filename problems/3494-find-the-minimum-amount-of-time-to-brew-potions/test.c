#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minTime(int *skill, int skillSize, int *mana, int manaSize);

int main(void)
{
    int s1[] = {1, 5, 2, 4};
    int m1[] = {5, 1, 4, 2};
    CHECK_EQ_INT(minTime(s1, 4, m1, 4), 110);

    int s2[] = {1, 1, 1};
    int m2[] = {1, 1, 1};
    CHECK_EQ_INT(minTime(s2, 3, m2, 3), 5);

    int s3[] = {1, 2, 3, 4};
    int m3[] = {1, 2};
    CHECK_EQ_INT(minTime(s3, 4, m3, 2), 21);

    int s4[] = {3, 4};
    int m4[] = {2};
    CHECK_EQ_INT(minTime(s4, 2, m4, 1), 14);

    int s5[] = {10};
    int m5[] = {3, 5, 7};
    CHECK_EQ_INT(minTime(s5, 1, m5, 3), 150);

    puts("3494. Find the Minimum Amount of Time to Brew Potions: OK");
    return 0;
}

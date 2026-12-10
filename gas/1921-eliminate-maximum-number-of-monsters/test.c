#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int eliminateMaximum(int *dist, int distSize, int *speed, int speedSize);

int main(void)
{
    int d1[] = {1, 3, 4};
    int s1[] = {1, 1, 1};
    CHECK_EQ_INT(eliminateMaximum(d1, 3, s1, 3), 3);

    int d2[] = {1, 1, 2, 3};
    int s2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(eliminateMaximum(d2, 4, s2, 4), 1);

    int d3[] = {3, 2, 4};
    int s3[] = {5, 3, 2};
    CHECK_EQ_INT(eliminateMaximum(d3, 3, s3, 3), 1);

    int d4[] = {4, 2, 3};
    int s4[] = {2, 1, 1};
    CHECK_EQ_INT(eliminateMaximum(d4, 3, s4, 3), 3);

    int d5[] = {1};
    int s5[] = {1};
    CHECK_EQ_INT(eliminateMaximum(d5, 1, s5, 1), 1);

    int d6[] = {1, 1};
    int s6[] = {1, 1};
    CHECK_EQ_INT(eliminateMaximum(d6, 2, s6, 2), 1);

    puts("1921. Eliminate Maximum Number of Monsters: OK");
    return 0;
}

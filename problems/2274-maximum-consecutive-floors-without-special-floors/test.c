#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxConsecutive(int bottom, int top, int *special, int specialSize);

int main(void)
{
    int s1[] = {4, 6};
    CHECK_EQ_INT(maxConsecutive(2, 9, s1, 2), 3);

    int s2[] = {7, 6, 8};
    CHECK_EQ_INT(maxConsecutive(6, 8, s2, 3), 0);

    CHECK_EQ_INT(maxConsecutive(1, 10, NULL, 0), 10);

    int s3[] = {1, 2};
    CHECK_EQ_INT(maxConsecutive(1, 2, s3, 2), 0);

    int s4[] = {3, 3};
    CHECK_EQ_INT(maxConsecutive(1, 5, s4, 2), 2);

    int s5[] = {5, 1, 9};
    CHECK_EQ_INT(maxConsecutive(1, 10, s5, 3), 3);

    puts("2274. Maximum Consecutive Floors Without Special Floors: OK");
    return 0;
}

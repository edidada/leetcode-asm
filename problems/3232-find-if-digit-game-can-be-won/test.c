#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canAliceWin(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 10};
    CHECK(!canAliceWin(a1, 5));

    int a2[] = {1, 2, 3, 4, 5, 14};
    CHECK(canAliceWin(a2, 6));

    int a3[] = {5, 5, 5, 25};
    CHECK(canAliceWin(a3, 4));

    puts("3232. Find if Digit Game Can Be Won: OK");
    return 0;
}

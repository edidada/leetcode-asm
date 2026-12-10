#include <stdbool.h>
#include "test_util.h"

bool xorGame(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 1, 2};
    CHECK_EQ_INT(xorGame(a1, 3), 0);
    int a2[] = {0, 1};
    CHECK_EQ_INT(xorGame(a2, 2), 1);
    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(xorGame(a3, 3), 1);
    int a4[] = {1, 1};
    CHECK_EQ_INT(xorGame(a4, 2), 1);
    puts("810. Chalkboard XOR Game: OK");
    return 0;
}
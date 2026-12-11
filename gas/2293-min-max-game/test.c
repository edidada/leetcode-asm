#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minMaxGame(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 3, 5, 2, 4, 8, 2, 2};
    CHECK_EQ_INT(minMaxGame(a1, 8), 1);

    int a2[] = {3};
    CHECK_EQ_INT(minMaxGame(a2, 1), 3);

    int a3[] = {1, 2};
    CHECK_EQ_INT(minMaxGame(a3, 2), 1);

    int a4[] = {4, 2, 7, 6};
    CHECK_EQ_INT(minMaxGame(a4, 4), 2);

    int a5[] = {5, 9, 1, 8, 3, 3, 7, 4};
    CHECK_EQ_INT(minMaxGame(a5, 8), 5);

    puts("2293. Min Max Game: OK");
    return 0;
}

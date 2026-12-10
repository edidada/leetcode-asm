#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minSideJumps(int *obstacles, int obstaclesSize);

int main(void)
{
    int a1[] = {0, 1, 2, 3, 0};
    CHECK_EQ_INT(minSideJumps(a1, 5), 2);

    int a2[] = {0, 1, 1, 3, 3, 0};
    CHECK_EQ_INT(minSideJumps(a2, 6), 0);

    int a3[] = {0, 2, 1, 0, 3, 0};
    CHECK_EQ_INT(minSideJumps(a3, 6), 2);

    int a4[] = {0};
    CHECK_EQ_INT(minSideJumps(a4, 1), 0);

    int a5[] = {0, 1, 0};
    CHECK_EQ_INT(minSideJumps(a5, 3), 0);

    int a6[] = {0, 3, 0};
    CHECK_EQ_INT(minSideJumps(a6, 3), 0);

    puts("1824. Minimum Sideway Jumps: OK");
    return 0;
}

#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxJump(int *stones, int stonesSize);

int main(void)
{
    int a1[] = {0, 2, 5, 6, 7};
    CHECK_EQ_INT(maxJump(a1, 5), 5);

    int a2[] = {0, 3, 9};
    CHECK_EQ_INT(maxJump(a2, 3), 9);

    int a3[] = {0, 1, 2, 3};
    CHECK_EQ_INT(maxJump(a3, 4), 2);

    int a4[] = {0, 10};
    CHECK_EQ_INT(maxJump(a4, 2), 10);

    int a5[] = {0, 1, 100};
    CHECK_EQ_INT(maxJump(a5, 3), 100);

    int a6[] = {0, 5, 9, 12, 20, 21};
    CHECK_EQ_INT(maxJump(a6, 6), 11);

    puts("2498. Frog Jump II: OK");
    return 0;
}

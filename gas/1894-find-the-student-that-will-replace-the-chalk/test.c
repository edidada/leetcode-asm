#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int chalkReplacer(int *chalk, int chalkSize, int k);

int main(void)
{
    int a1[] = {5, 1, 5};
    CHECK_EQ_INT(chalkReplacer(a1, 3, 22), 0);

    int a2[] = {3, 4, 1, 2};
    CHECK_EQ_INT(chalkReplacer(a2, 4, 25), 1);

    int a3[] = {1};
    CHECK_EQ_INT(chalkReplacer(a3, 1, 0), 0);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(chalkReplacer(a4, 3, 6), 0);

    int a5[] = {5, 1};
    CHECK_EQ_INT(chalkReplacer(a5, 2, 6), 0);

    puts("1894. Find the Student that Will Replace the Chalk: OK");
    return 0;
}

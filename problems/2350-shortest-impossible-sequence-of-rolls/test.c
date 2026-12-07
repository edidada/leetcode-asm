#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int shortestSequence(int *rolls, int rollsSize, int k);

int main(void)
{
    int a1[] = {4, 2, 1, 2, 3, 3, 2, 4, 1};
    CHECK_EQ_INT(shortestSequence(a1, 9, 4), 3);

    int a2[] = {1, 1, 2, 2};
    CHECK_EQ_INT(shortestSequence(a2, 4, 2), 2);

    int a3[] = {1, 1, 3, 2, 2, 2, 3, 3};
    CHECK_EQ_INT(shortestSequence(a3, 8, 4), 1);

    int a4[] = {1, 2, 3, 1, 2, 3};
    CHECK_EQ_INT(shortestSequence(a4, 6, 3), 3);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(shortestSequence(a5, 3, 1), 4);

    puts("2350. Shortest Impossible Sequence of Rolls: OK");
    return 0;
}

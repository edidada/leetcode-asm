#include <stdbool.h>
#include "test_util.h"

int minMoves(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, 1, 3};
    CHECK_EQ_INT(minMoves(a, 3), 3);
    int b[] = {4, 4, 5};
    CHECK_EQ_INT(minMoves(b, 3), 2);
    int c[] = {1};
    CHECK_EQ_INT(minMoves(c, 1), 0);
    int d[] = {1, 2, 3};
    CHECK_EQ_INT(minMoves(d, 3), 3);
    int e[] = {100, 100, 100};
    CHECK_EQ_INT(minMoves(e, 3), 0);

    puts("3736. Minimum Moves to Equal Array Elements III: OK");
    return 0;
}

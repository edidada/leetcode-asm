#include "test_util.h"

long long putMarbles(int *weights, int weightsSize, int k);

int main(void)
{
    int a1[] = {1, 3, 5, 1};
    CHECK_EQ_INT(putMarbles(a1, 4, 2), 4);

    int a2[] = {1, 3};
    CHECK_EQ_INT(putMarbles(a2, 2, 2), 0);

    int a3[] = {1, 4, 2, 5, 3};
    CHECK_EQ_INT(putMarbles(a3, 5, 3), 4);

    puts("2551. Put Marbles in Bags: OK");
    return 0;
}

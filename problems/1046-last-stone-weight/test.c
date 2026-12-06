#include "test_util.h"

int lastStoneWeight(int *stones, int stonesSize);

int main(void)
{
    int a1[] = {2, 7, 4, 1, 8, 1};
    CHECK_EQ_INT(lastStoneWeight(a1, 6), 1);

    int a2[] = {1};
    CHECK_EQ_INT(lastStoneWeight(a2, 1), 1);

    int a3[] = {2, 2};
    CHECK_EQ_INT(lastStoneWeight(a3, 2), 0);

    int a4[] = {1, 2};
    CHECK_EQ_INT(lastStoneWeight(a4, 2), 1);

    puts("1046. Last Stone Weight: OK");
    return 0;
}

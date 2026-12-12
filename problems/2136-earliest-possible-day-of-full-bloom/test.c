#include "test_util.h"

int earliestFullBloom(int *plantTime, int plantTimeSize, int *growTime, int growTimeSize);

int main(void)
{
    int p1[] = {1, 4, 3}, g1[] = {2, 3, 1};
    CHECK_EQ_INT(earliestFullBloom(p1, 3, g1, 3), 9);

    int p2[] = {1, 2, 3, 2}, g2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(earliestFullBloom(p2, 4, g2, 4), 9);

    int p3[] = {1}, g3[] = {1};
    CHECK_EQ_INT(earliestFullBloom(p3, 1, g3, 1), 2);

    int p4[] = {3, 2, 1}, g4[] = {1, 2, 3};
    CHECK_EQ_INT(earliestFullBloom(p4, 3, g4, 3), 7);

    puts("2136. Earliest Possible Day of Full Bloom: OK");
    return 0;
}

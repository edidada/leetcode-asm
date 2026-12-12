#include "test_util.h"

int maxDistToClosest(int *seats, int seatsSize);

int main(void)
{
    int a[] = {1, 0, 0, 0, 1, 0, 1};
    CHECK_EQ_INT(maxDistToClosest(a, 7), 2);
    int b[] = {1, 0, 0, 0};
    CHECK_EQ_INT(maxDistToClosest(b, 4), 3);
    int c[] = {0, 1};
    CHECK_EQ_INT(maxDistToClosest(c, 2), 1);
    int e[] = {0, 0, 1};
    CHECK_EQ_INT(maxDistToClosest(e, 3), 2);
    puts("849. Maximize Distance to Closest Person: OK");
    return 0;
}
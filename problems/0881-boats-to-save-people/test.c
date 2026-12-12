#include "test_util.h"

int numRescueBoats(int *people, int peopleSize, int limit);

int main(void)
{
    int a[] = {1, 2};
    CHECK_EQ_INT(numRescueBoats(a, 2, 3), 1);
    int b[] = {3, 2, 2, 1};
    CHECK_EQ_INT(numRescueBoats(b, 4, 3), 3);
    int c[] = {3, 5, 3, 4};
    CHECK_EQ_INT(numRescueBoats(c, 4, 5), 4);
    puts("881. Boats to Save People: OK");
    return 0;
}
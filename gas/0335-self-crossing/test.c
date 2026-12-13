#include "test_util.h"

int isSelfCrossing(int *distance, int distanceSize);

int main(void)
{
    {
        int a[] = {2, 1, 1, 2};
        CHECK_EQ_INT(isSelfCrossing(a, 4), 1);
    }
    {
        int a[] = {1, 2, 3, 4};
        CHECK_EQ_INT(isSelfCrossing(a, 4), 0);
    }
    {
        int a[] = {1, 1, 1, 1};
        CHECK_EQ_INT(isSelfCrossing(a, 4), 1);
    }
    {
        int a[] = {1, 1, 2, 1, 1};
        CHECK_EQ_INT(isSelfCrossing(a, 5), 1);
    }
    {
        int a[] = {3, 3, 3, 2, 1, 1};
        CHECK_EQ_INT(isSelfCrossing(a, 6), 0);
    }
    puts("335. Self Crossing: OK");
    return 0;
}
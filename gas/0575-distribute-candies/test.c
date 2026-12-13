#include "test_util.h"

int distributeCandies(int *candyType, int candyTypeSize);

int main(void)
{
    {
        int a[] = {1, 1, 2, 2, 3, 3};
        CHECK_EQ_INT(distributeCandies(a, 6), 3);
    }
    {
        int a[] = {1, 1, 2, 3};
        CHECK_EQ_INT(distributeCandies(a, 4), 2);
    }
    {
        int a[] = {6, 6, 6, 6};
        CHECK_EQ_INT(distributeCandies(a, 4), 1);
    }
    {
        int a[] = {1, 2, 3, 4};
        CHECK_EQ_INT(distributeCandies(a, 4), 2);
    }

    puts("575. Distribute Candies: OK");
    return 0;
}
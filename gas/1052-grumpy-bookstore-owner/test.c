#include "test_util.h"

int maxSatisfied(int *customers, int customersSize, int *grumpy, int grumpySize,
                 int minutes);

int main(void)
{
    int c1[8] = {1, 0, 1, 2, 1, 1, 7, 5};
    int g1[8] = {0, 1, 0, 1, 0, 1, 0, 1};
    CHECK_EQ_INT(maxSatisfied(c1, 8, g1, 8, 3), 16);
    int c2[1] = {1};
    int g2[1] = {0};
    CHECK_EQ_INT(maxSatisfied(c2, 1, g2, 1, 1), 1);
    int c3[4] = {4, 10, 10};
    int g3[4] = {1, 1, 0};
    CHECK_EQ_INT(maxSatisfied(c3, 3, g3, 3, 2), 24);
    puts("1052. Grumpy Bookstore Owner: OK");
    return 0;
}
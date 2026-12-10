#include "test_util.h"

int maxSatisfaction(int *satisfaction, int satisfactionSize);

int main(void)
{
    int a[] = {-1, -8, 0, 5, -9};
    CHECK_EQ_INT(maxSatisfaction(a, 5), 14);

    int b[] = {4, 3, 2};
    CHECK_EQ_INT(maxSatisfaction(b, 3), 20);

    int c[] = {-1, -4, -5};
    CHECK_EQ_INT(maxSatisfaction(c, 3), 0);

    int d[] = {-2, 5, -1, 1};
    CHECK_EQ_INT(maxSatisfaction(d, 4), 19);
    puts("1402. Reducing Dishes: OK");
    return 0;
}

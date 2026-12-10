#include "test_util.h"

int totalFruit(int *fruits, int fruitsSize);

int main(void)
{
    int a[] = {1, 2, 1};
    CHECK_EQ_INT(totalFruit(a, 3), 3);
    int b[] = {0, 1, 2, 2};
    CHECK_EQ_INT(totalFruit(b, 4), 3);
    int c[] = {1, 2, 3, 2, 2};
    CHECK_EQ_INT(totalFruit(c, 5), 4);
    int d[] = {3, 3, 3, 1, 2, 1, 1, 2, 3, 3, 4};
    CHECK_EQ_INT(totalFruit(d, 11), 5);
    puts("904. Fruit Into Baskets: OK");
    return 0;
}
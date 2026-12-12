#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numOfUnplacedFruits(int *fruits, int fruitsSize,
                        int *baskets, int basketsSize);

int main(void)
{
    int f1[] = {4, 2, 5};
    int b1[] = {3, 5, 4};
    CHECK_EQ_INT(numOfUnplacedFruits(f1, 3, b1, 3), 1);

    int f2[] = {3, 6, 1, 2};
    int b2[] = {4, 2, 5};
    CHECK_EQ_INT(numOfUnplacedFruits(f2, 4, b2, 3), 1);

    int f3[] = {2, 3, 4};
    int b3[] = {2, 3, 4};
    CHECK_EQ_INT(numOfUnplacedFruits(f3, 3, b3, 3), 0);

    int f4[] = {10, 20};
    int b4[] = {1, 2, 3};
    CHECK_EQ_INT(numOfUnplacedFruits(f4, 2, b4, 3), 2);

    puts("3477. Fruits Into Baskets II: OK");
    return 0;
}

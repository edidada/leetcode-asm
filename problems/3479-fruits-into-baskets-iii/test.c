#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int numOfUnplacedFruits(int *fruits, int fruitsSize, int *baskets,
                        int basketsSize);

int main(void)
{
    int f1[] = {4, 2, 5};
    int b1[] = {3, 5, 4};
    CHECK_EQ_INT(numOfUnplacedFruits(f1, 3, b1, 3), 1);

    int f2[] = {3, 6, 1};
    int b2[] = {6, 4, 7};
    CHECK_EQ_INT(numOfUnplacedFruits(f2, 3, b2, 3), 0);

    int f3[] = {1};
    int b3[] = {1};
    CHECK_EQ_INT(numOfUnplacedFruits(f3, 1, b3, 1), 0);

    int f4[] = {2};
    int b4[] = {1};
    CHECK_EQ_INT(numOfUnplacedFruits(f4, 1, b4, 1), 1);

    int f5[] = {5, 5};
    int b5[] = {5, 5};
    CHECK_EQ_INT(numOfUnplacedFruits(f5, 2, b5, 2), 0);

    int f6[] = {1, 2, 3};
    int b6[] = {3, 2, 1};
    CHECK_EQ_INT(numOfUnplacedFruits(f6, 3, b6, 3), 1);

    int f7[] = {10, 10, 10};
    int b7[] = {10, 10, 10};
    CHECK_EQ_INT(numOfUnplacedFruits(f7, 3, b7, 3), 0);

    puts("3479. Fruits Into Baskets III: OK");
    return 0;
}

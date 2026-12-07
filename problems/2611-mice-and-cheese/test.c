#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int miceAndCheese(int *reward1, int reward1Size, int *reward2, int reward2Size,
                  int k);

int main(void)
{
    int r1a[] = {1, 1, 3, 4};
    int r2a[] = {4, 4, 1, 1};
    CHECK_EQ_INT(miceAndCheese(r1a, 4, r2a, 4, 2), 15);
    CHECK_EQ_INT(miceAndCheese(r1a, 4, r2a, 4, 0), 10);
    CHECK_EQ_INT(miceAndCheese(r1a, 4, r2a, 4, 4), 9);

    int r1b[] = {5};
    int r2b[] = {3};
    CHECK_EQ_INT(miceAndCheese(r1b, 1, r2b, 1, 1), 5);
    CHECK_EQ_INT(miceAndCheese(r1b, 1, r2b, 1, 0), 3);

    int r1c[] = {2, 2, 2};
    int r2c[] = {2, 2, 2};
    CHECK_EQ_INT(miceAndCheese(r1c, 3, r2c, 3, 1), 6);

    puts("2611. Mice and Cheese: OK");
    return 0;
}

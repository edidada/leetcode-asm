#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findTheWinner(int n, int k);

int main(void)
{
    CHECK_EQ_INT(findTheWinner(5, 2), 3);
    CHECK_EQ_INT(findTheWinner(6, 5), 1);
    CHECK_EQ_INT(findTheWinner(1, 1), 1);
    CHECK_EQ_INT(findTheWinner(2, 2), 1);
    CHECK_EQ_INT(findTheWinner(5, 3), 4);
    CHECK_EQ_INT(findTheWinner(10, 1), 10);

    puts("1823. Find the Winner of the Circular Game: OK");
    return 0;
}

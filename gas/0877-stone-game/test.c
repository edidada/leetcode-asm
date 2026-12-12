#include <stdbool.h>
#include "test_util.h"

bool stoneGame(int *piles, int pilesSize);

int main(void)
{
    int a[] = {5, 3, 4, 5};
    CHECK_EQ_INT(stoneGame(a, 4), 1);
    int b[] = {7, 8, 8, 10};
    CHECK_EQ_INT(stoneGame(b, 4), 1);
    puts("877. Stone Game: OK");
    return 0;
}
#include <stdbool.h>
#include "test_util.h"

bool hasGroupsSizeX(int *deck, int deckSize);

int main(void)
{
    int a[] = {1, 2, 3, 4, 4, 3, 2, 1};
    CHECK_EQ_INT(hasGroupsSizeX(a, 8), 1);
    int b[] = {1, 1, 1, 2, 2, 2, 3, 3};
    CHECK_EQ_INT(hasGroupsSizeX(b, 8), 0);
    int c[] = {1};
    CHECK_EQ_INT(hasGroupsSizeX(c, 1), 0);
    int d[] = {1, 1, 2, 2, 2, 2};
    CHECK_EQ_INT(hasGroupsSizeX(d, 6), 1);
    puts("914. X of a Kind in a Deck of Cards: OK");
    return 0;
}
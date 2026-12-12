#include <stdbool.h>
#include "test_util.h"

bool isNStraightHand(int *hand, int handSize, int groupSize);

int main(void)
{
    int a[] = {1, 2, 3, 6, 2, 3, 4, 7, 8};
    CHECK_EQ_INT(isNStraightHand(a, 9, 3), 1);
    int b[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(isNStraightHand(b, 5, 4), 0);
    int c[] = {1, 1, 2, 2, 3, 3};
    CHECK_EQ_INT(isNStraightHand(c, 6, 3), 1);
    int e[] = {1, 1, 2};
    CHECK_EQ_INT(isNStraightHand(e, 3, 3), 0);
    puts("846. Hand of Straights: OK");
    return 0;
}
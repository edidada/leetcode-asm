#include "test_util.h"

int numFriendRequests(int *ages, int agesSize);

int main(void)
{
    int a1[] = {16, 16};
    CHECK_EQ_INT(numFriendRequests(a1, 2), 2);
    int a2[] = {16, 17, 18};
    CHECK_EQ_INT(numFriendRequests(a2, 3), 2);
    int a3[] = {20, 30, 100, 110, 120};
    CHECK_EQ_INT(numFriendRequests(a3, 5), 3);
    puts("825. Friends Of Appropriate Ages: OK");
    return 0;
}
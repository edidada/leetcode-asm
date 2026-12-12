#include "test_util.h"

int minGroupsForValidAssignment(int *balls, int ballsSize);

int main(void)
{
    int a1[] = {3, 2, 3, 2, 3};
    CHECK_EQ_INT(minGroupsForValidAssignment(a1, 5), 2);

    int a2[] = {10, 10, 10, 3, 1, 1};
    CHECK_EQ_INT(minGroupsForValidAssignment(a2, 6), 4);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minGroupsForValidAssignment(a3, 4), 1);

    int a4[] = {2, 2, 3, 3, 3};
    CHECK_EQ_INT(minGroupsForValidAssignment(a4, 5), 2);

    int a5[] = {1};
    CHECK_EQ_INT(minGroupsForValidAssignment(a5, 1), 1);

    puts("2910. Minimum Number of Groups to Create a Valid Assignment: OK");
    return 0;
}

#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maximumGroups(int *grades, int gradesSize);

int main(void)
{
    int a1[] = {10, 6, 12, 7, 3, 5};
    CHECK_EQ_INT(maximumGroups(a1, 6), 3);

    int a2[] = {8, 8};
    CHECK_EQ_INT(maximumGroups(a2, 2), 1);

    int a3[] = {1};
    CHECK_EQ_INT(maximumGroups(a3, 1), 1);

    int a4[] = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10};
    CHECK_EQ_INT(maximumGroups(a4, 10), 4);

    int a5[] = {5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5};
    CHECK_EQ_INT(maximumGroups(a5, 11), 4);

    puts("2358. Maximum Number of Groups Entering a Competition: OK");
    return 0;
}

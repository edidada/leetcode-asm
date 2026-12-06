#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minimumRemoval(int *beans, int beansSize);

int main(void)
{
    int a1[] = {4, 1, 6, 5};
    CHECK_EQ_INT(minimumRemoval(a1, 4), 4);

    int a2[] = {2, 10, 3, 2};
    CHECK_EQ_INT(minimumRemoval(a2, 4), 7);

    int a3[] = {5, 5, 5, 5};
    CHECK_EQ_INT(minimumRemoval(a3, 4), 0);

    int a4[] = {1};
    CHECK_EQ_INT(minimumRemoval(a4, 1), 0);

    int a5[] = {1, 2};
    CHECK_EQ_INT(minimumRemoval(a5, 2), 1);

    int a6[] = {1, 2, 3};
    CHECK_EQ_INT(minimumRemoval(a6, 3), 2);

    int a7[] = {1000000000, 1000000000, 1000000000};
    CHECK_EQ_INT(minimumRemoval(a7, 3), 0);

    puts("2171. Removing Minimum Number of Magic Beans: OK");
    return 0;
}

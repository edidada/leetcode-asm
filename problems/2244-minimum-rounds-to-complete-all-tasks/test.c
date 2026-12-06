#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumRounds(int *tasks, int tasksSize);

int main(void)
{
    int a1[] = {2, 2, 3, 3, 2, 4, 4, 4, 4, 4};
    CHECK_EQ_INT(minimumRounds(a1, 10), 4);

    int a2[] = {2, 3, 3};
    CHECK_EQ_INT(minimumRounds(a2, 3), -1);

    int a3[] = {5, 5, 5, 5, 5, 5, 5};
    CHECK_EQ_INT(minimumRounds(a3, 7), 3);

    int a4[] = {1, 1};
    CHECK_EQ_INT(minimumRounds(a4, 2), 1);

    int a5[] = {7};
    CHECK_EQ_INT(minimumRounds(a5, 1), -1);

    int a6[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minimumRounds(a6, 4), 2);

    puts("2244. Minimum Rounds to Complete All Tasks: OK");
    return 0;
}

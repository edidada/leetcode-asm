#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long taskSchedulerII(int *tasks, int tasksSize, long long space);

int main(void)
{
    int a1[] = {1, 2, 1, 2, 3, 1};
    CHECK_EQ_INT(taskSchedulerII(a1, 6, 3), 9);

    int a2[] = {5, 1, 5, 1, 5};
    CHECK_EQ_INT(taskSchedulerII(a2, 5, 2), 7);

    int a3[] = {1};
    CHECK_EQ_INT(taskSchedulerII(a3, 1, 1), 1);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(taskSchedulerII(a4, 3, 0), 3);

    int a5[] = {1, 1};
    CHECK_EQ_INT(taskSchedulerII(a5, 2, 5), 7);

    puts("2365. Task Scheduler II: OK");
    return 0;
}

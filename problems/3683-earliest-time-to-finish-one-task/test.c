#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int earliestTime(int **tasks, int tasksSize, int *tasksColSize);

int main(void)
{
    int t1a[] = {1, 6};
    int t1b[] = {2, 3};
    int *tasks1[] = {t1a, t1b};
    int cols1[] = {2, 2};
    CHECK_EQ_INT(earliestTime(tasks1, 2, cols1), 5);

    int t2a[] = {100, 100};
    int t2b[] = {100, 100};
    int t2c[] = {100, 100};
    int *tasks2[] = {t2a, t2b, t2c};
    int cols2[] = {2, 2, 2};
    CHECK_EQ_INT(earliestTime(tasks2, 3, cols2), 200);

    int t3a[] = {10, 50};
    int t3b[] = {1, 100};
    int t3c[] = {20, 5};
    int t3d[] = {50, 1};
    int t3e[] = {2, 200};
    int t3f[] = {99, 1};
    int t3g[] = {30, 10};
    int *tasks3[] = {t3a, t3b, t3c, t3d, t3e, t3f, t3g};
    int cols3[] = {2, 2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(earliestTime(tasks3, 7, cols3), 25);

    puts("3683. Earliest Time to Finish One Task: OK");
    return 0;
}

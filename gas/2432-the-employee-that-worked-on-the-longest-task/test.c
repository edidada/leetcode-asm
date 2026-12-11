#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int hardestWorker(int n, int **logs, int logsSize, int *logsColSize);

static void check_case(int n, int **logs, int logs_size, int expected)
{
    int col_size = 2;
    CHECK_EQ_INT(hardestWorker(n, logs, logs_size, &col_size), expected);
}

int main(void)
{
    int l1[] = {0, 3};
    int l2[] = {2, 5};
    int l3[] = {0, 9};
    int l4[] = {1, 15};
    int *logs1[] = {l1, l2, l3, l4};
    check_case(10, logs1, 4, 1);

    int l5[] = {1, 1};
    int l6[] = {3, 7};
    int l7[] = {2, 12};
    int l8[] = {7, 17};
    int *logs2[] = {l5, l6, l7, l8};
    check_case(26, logs2, 4, 3);

    int l9[] = {0, 10};
    int l10[] = {1, 20};
    int *logs3[] = {l9, l10};
    check_case(2, logs3, 2, 0);

    int l11[] = {0, 5};
    int *logs4[] = {l11};
    check_case(1, logs4, 1, 0);

    int l12[] = {2, 10};
    int l13[] = {1, 20};
    int *logs5[] = {l12, l13};
    check_case(3, logs5, 2, 1);

    int l14[] = {4, 4};
    int l15[] = {3, 8};
    int *logs6[] = {l14, l15};
    check_case(5, logs6, 2, 3);

    puts("2432. The Employee That Worked on the Longest Task: OK");
    return 0;
}

#include "test_util.h"

int countDays(int days, int **meetings, int meetingsSize, int *meetingsColSize);

int main(void)
{
    int cs1[] = {2};
    int *m1[] = {(int[]){5, 7}, (int[]){1, 3}, (int[]){9, 10}};
    CHECK_EQ_INT(countDays(10, m1, 3, cs1), 2);

    int *m2[] = {(int[]){1, 6}};
    CHECK_EQ_INT(countDays(6, m2, 1, cs1), 0);

    int *m3[] = {(int[]){2, 4}, (int[]){1, 3}};
    CHECK_EQ_INT(countDays(5, m3, 2, cs1), 1);

    int *m4[] = {(int[]){1, 1}};
    CHECK_EQ_INT(countDays(1, m4, 1, cs1), 0);

    puts("3169. Count Days Without Meetings: OK");
    return 0;
}

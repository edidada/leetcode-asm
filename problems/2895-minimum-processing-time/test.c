#include "test_util.h"

int minProcessingTime(int *processorTime, int processorTimeSize, int *tasks, int tasksSize);

int main(void)
{
    int p1[] = {8, 10};
    int t1[] = {2, 2, 3, 1, 8, 7, 4, 5};
    CHECK_EQ_INT(minProcessingTime(p1, 2, t1, 8), 16);

    int p2[] = {10, 20};
    int t2[] = {2, 3, 4, 5, 6, 7, 8, 9};
    CHECK_EQ_INT(minProcessingTime(p2, 2, t2, 8), 25);

    int p3[] = {1};
    int t3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minProcessingTime(p3, 1, t3, 4), 5);

    int p4[] = {1000000000};
    int t4[] = {1000000000, 1000000000, 1000000000, 1000000000};
    CHECK_EQ_INT(minProcessingTime(p4, 1, t4, 4), 2000000000);

    puts("2895. Minimum Processing Time: OK");
    return 0;
}

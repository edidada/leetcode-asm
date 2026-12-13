#include "leetcode.h"
#include "test_util.h"

int maxProfitAssignment(int *difficulty, int difficultySize, int *profit, int profitSize,
                        int *worker, int workerSize);

int main(void)
{
    int d1[] = {2, 4, 6, 8, 10}, p1[] = {10, 20, 30, 40, 50}, w1[] = {4, 5, 6, 7};
    CHECK_EQ_INT(maxProfitAssignment(d1, 5, p1, 5, w1, 4), 100);

    int d2[] = {85, 47, 57}, p2[] = {24, 66, 99}, w2[] = {40, 25, 25};
    CHECK_EQ_INT(maxProfitAssignment(d2, 3, p2, 3, w2, 3), 0);

    int d3[] = {13, 37, 58}, p3[] = {55, 4, 99}, w3[] = {7, 1, 19, 100};
    CHECK_EQ_INT(maxProfitAssignment(d3, 3, p3, 3, w3, 4), 154);

    puts("826. Most Profit Assigning Work: OK");
    return 0;
}


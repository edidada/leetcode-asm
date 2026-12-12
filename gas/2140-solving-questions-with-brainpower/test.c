#include "test_util.h"

long long mostPoints(int **questions, int questionsSize, int *questionsColSize);

int main(void)
{
    int q1[4][2] = {{3, 2}, {4, 3}, {4, 4}, {2, 5}};
    int *p1[4] = {q1[0], q1[1], q1[2], q1[3]};
    int c = 2;
    CHECK_EQ_INT(mostPoints(p1, 4, &c), 5);

    int q2[1][2] = {{1, 1}};
    int *p2[1] = {q2[0]};
    CHECK_EQ_INT(mostPoints(p2, 1, &c), 1);

    int q3[3][2] = {{1, 1}, {2, 2}, {3, 3}};
    int *p3[3] = {q3[0], q3[1], q3[2]};
    CHECK_EQ_INT(mostPoints(p3, 3, &c), 4);

    puts("2140. Solving Questions With Brainpower: OK");
    return 0;
}

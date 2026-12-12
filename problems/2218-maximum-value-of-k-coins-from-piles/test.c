#include "test_util.h"

int maxValueOfKCoins(int **piles, int pilesSize, int *pilesColSize, int k);

int main(void)
{
    int p1[3][3] = {{1, 100, 3}, {7, 8, 9}};
    int *a1[2] = {p1[0], p1[1]};
    int c1[2] = {3, 3};
    CHECK_EQ_INT(maxValueOfKCoins(a1, 2, c1, 2), 101);

    int p2[3][2] = {{100}, {100}, {100}};
    int *a2[3] = {p2[0], p2[1], p2[2]};
    int c2[3] = {1, 1, 1};
    CHECK_EQ_INT(maxValueOfKCoins(a2, 3, c2, 2), 200);

    int p3[1][3] = {{1, 2, 3}};
    int *a3[1] = {p3[0]};
    int c3[1] = {3};
    CHECK_EQ_INT(maxValueOfKCoins(a3, 1, c3, 3), 6);
    CHECK_EQ_INT(maxValueOfKCoins(a3, 1, c3, 1), 1);

    puts("2218. Maximum Value of K Coins From Piles: OK");
    return 0;
}

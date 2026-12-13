#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int p1[3][2] = {{1, 2}, {2, 3}, {3, 4}};
    int *a1[3] = {p1[0], p1[1], p1[2]};
    int cs = 2;
    CHECK_EQ_INT(findLongestChain(a1, 3, &cs), 2);

    int p2[3][2] = {{1, 2}, {7, 8}, {4, 5}};
    int *a2[3] = {p2[0], p2[1], p2[2]};
    CHECK_EQ_INT(findLongestChain(a2, 3, &cs), 3);

    int p3[4][2] = {{-10, -8}, {-5, 0}, {8, 9}, {6, 10}};
    int *a3[4] = {p3[0], p3[1], p3[2], p3[3]};
    CHECK_EQ_INT(findLongestChain(a3, 4, &cs), 3);

    int p4[1][2] = {{5, 9}};
    int *a4[1] = {p4[0]};
    CHECK_EQ_INT(findLongestChain(a4, 1, &cs), 1);

    puts("646. Maximum Length of Pair Chain: OK");
    return 0;
}
#include <stdbool.h>
#include "test_util.h"

long long minCost(char *s, int *cost, int costSize);

int main(void)
{
    char a[] = "aabaac";
    int ca[] = {1, 2, 3, 4, 1, 10};
    CHECK_EQ_INT(minCost(a, ca, 6), 11);

    char b[] = "abc";
    int cb[] = {10, 5, 8};
    CHECK_EQ_INT(minCost(b, cb, 3), 13);

    char c[] = "zzzzz";
    int cc[] = {67, 67, 67, 67, 67};
    CHECK_EQ_INT(minCost(c, cc, 5), 0);

    char d[] = "ab";
    int cd[] = {1, 100};
    CHECK_EQ_INT(minCost(d, cd, 2), 1);

    puts("3784. Minimum Deletion Cost to Make All Characters Equal: OK");
    return 0;
}
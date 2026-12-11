#include "test_util.h"

int minCost(char *colors, int *neededTime, int neededTimeSize);

int main(void)
{
    char a[] = "abaac";
    int ta[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(minCost(a, ta, 5), 3);
    char b[] = "abc";
    int tb[] = {1, 2, 3};
    CHECK_EQ_INT(minCost(b, tb, 3), 0);
    char c[] = "aabaa";
    int tc[] = {1, 2, 3, 4, 1};
    CHECK_EQ_INT(minCost(c, tc, 5), 2);
    char d[] = "aaabbbabbbb";
    int td[] = {3, 5, 10, 7, 5, 3, 5, 5, 4, 8, 1};
    CHECK_EQ_INT(minCost(d, td, 11), 26);
    puts("1578. Minimum Time to Make Rope Colorful: OK");
    return 0;
}

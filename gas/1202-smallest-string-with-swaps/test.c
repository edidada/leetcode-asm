#include "test_util.h"
#include <string.h>

char *smallestStringWithSwaps(char *s, int **pairs, int pairsSize, int *pairsColSize);

int main(void)
{
    char s1[] = "dcab";
    int p1[2] = {0, 3};
    int p2[2] = {1, 2};
    int *pairs1[2] = {p1, p2};
    int pc1[2] = {2, 2};
    CHECK_STR_EQ(smallestStringWithSwaps(s1, pairs1, 2, pc1), "bacd");

    char s2[] = "dcab";
    int q1[2] = {0, 3};
    int q2[2] = {1, 2};
    int q3[2] = {0, 2};
    int *pairs2[3] = {q1, q2, q3};
    int pc2[3] = {2, 2, 2};
    CHECK_STR_EQ(smallestStringWithSwaps(s2, pairs2, 3, pc2), "abcd");

    char s3[] = "cba";
    int *pairs3[0];
    int pc3[1] = {0};
    CHECK_STR_EQ(smallestStringWithSwaps(s3, pairs3, 0, pc3), "cba");

    char s4[] = "abdc";
    int r1[2] = {0, 1};
    int *pairs4[1] = {r1};
    int pc4[1] = {2};
    CHECK_STR_EQ(smallestStringWithSwaps(s4, pairs4, 1, pc4), "abdc");
    puts("1202. Smallest String With Swaps: OK");
    return 0;
}
#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *bestHand(int *ranks, int ranksSize, char *suits, int suitsSize);

int main(void)
{
    int r1[] = {13, 2, 3, 1, 9};
    char s1[] = "aaaaa";
    CHECK_STR_EQ(bestHand(r1, 5, s1, 5), "Flush");

    int r2[] = {4, 4, 4, 4, 4};
    char s2[] = "abcde";
    CHECK_STR_EQ(bestHand(r2, 5, s2, 5), "Three of a Kind");

    int r3[] = {10, 10, 2, 12, 9};
    char s3[] = "abcde";
    CHECK_STR_EQ(bestHand(r3, 5, s3, 5), "Pair");

    int r4[] = {1, 2, 3, 4, 5};
    char s4[] = "abcde";
    CHECK_STR_EQ(bestHand(r4, 5, s4, 5), "High Card");

    int r5[] = {1, 1, 2, 2, 3};
    char s5[] = "abcde";
    CHECK_STR_EQ(bestHand(r5, 5, s5, 5), "Pair");

    int r6[] = {1, 1, 1, 2, 2};
    char s6[] = "abcde";
    CHECK_STR_EQ(bestHand(r6, 5, s6, 5), "Three of a Kind");

    int r7[] = {2, 1, 3, 1, 9};
    char s7[] = "abcde";
    CHECK_STR_EQ(bestHand(r7, 5, s7, 5), "Pair");

    puts("2347. Best Poker Hand: OK");
    return 0;
}

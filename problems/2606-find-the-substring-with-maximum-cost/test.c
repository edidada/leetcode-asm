#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumCostSubstring(char *s, char *chars, int *vals, int valsSize);

int main(void)
{
    char s1[] = "adaa";
    char c1[] = "d";
    int v1[] = {-1000};
    CHECK_EQ_INT(maximumCostSubstring(s1, c1, v1, 1), 2);

    char s2[] = "abc";
    char c2[] = "abc";
    int v2[] = {-1, -1, -1};
    CHECK_EQ_INT(maximumCostSubstring(s2, c2, v2, 3), 0);

    char s3[] = "ab";
    CHECK_EQ_INT(maximumCostSubstring(s3, "", NULL, 0), 3);

    char s4[] = "z";
    CHECK_EQ_INT(maximumCostSubstring(s4, "", NULL, 0), 26);

    char s5[] = "kqq";
    char c5[] = "kqq";
    int v5[] = {-3, -2, -1};
    CHECK_EQ_INT(maximumCostSubstring(s5, c5, v5, 3), 0);

    puts("2606. Find the Substring With Maximum Cost: OK");
    return 0;
}

#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long shiftDistance(char *s, char *t, int *nextCost, int nextCostSize,
                        int *previousCost, int previousCostSize);

int main(void)
{
    int nc1[26] = {100};
    int pc1[26] = {1, 100};
    char s1[] = "abab";
    char t1[] = "baba";
    CHECK_EQ_INT(shiftDistance(s1, t1, nc1, 26, pc1, 26), 2LL);

    int nc2[26];
    int pc2[26];
    for (int i = 0; i < 26; ++i) {
        nc2[i] = 1;
        pc2[i] = 1;
    }
    char s2[] = "leet";
    char t2[] = "code";
    CHECK_EQ_INT(shiftDistance(s2, t2, nc2, 26, pc2, 26), 31LL);

    char s3[] = "a";
    char t3[] = "a";
    CHECK_EQ_INT(shiftDistance(s3, t3, nc2, 26, pc2, 26), 0LL);

    char s4[] = "a";
    char t4[] = "b";
    CHECK_EQ_INT(shiftDistance(s4, t4, nc2, 26, pc2, 26), 1LL);

    char s5[] = "a";
    char t5[] = "z";
    CHECK_EQ_INT(shiftDistance(s5, t5, nc2, 26, pc2, 26), 1LL);

    char s6[] = "z";
    char t6[] = "a";
    CHECK_EQ_INT(shiftDistance(s6, t6, nc2, 26, pc2, 26), 1LL);

    int nc3[26];
    int pc3[26];
    for (int i = 0; i < 26; ++i) {
        nc3[i] = 2;
        pc3[i] = 3;
    }
    char s7[] = "a";
    char t7[] = "b";
    CHECK_EQ_INT(shiftDistance(s7, t7, nc3, 26, pc3, 26), 2LL);

    puts("3361. Shift Distance Between Two Strings: OK");
    return 0;
}

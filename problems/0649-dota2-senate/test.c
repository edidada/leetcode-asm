#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    char s1[] = "RD";
    CHECK_STR_EQ(predictPartyVictory(s1), "Radiant");
    char s2[] = "RDD";
    CHECK_STR_EQ(predictPartyVictory(s2), "Dire");
    char s3[] = "DDRRR";
    CHECK_STR_EQ(predictPartyVictory(s3), "Dire");
    char s4[] = "RRDDD";
    CHECK_STR_EQ(predictPartyVictory(s4), "Radiant");
    char s5[] = "DRDRR";
    CHECK_STR_EQ(predictPartyVictory(s5), "Dire");
    puts("649. Dota2 Senate: OK");
    return 0;
}
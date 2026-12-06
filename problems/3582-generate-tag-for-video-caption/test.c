#include "test_util.h"

char *generateTag(char *caption);

int main(void)
{
    static char a[64];
    static char b[64];
    static char big[200];

    strcpy(a, "Leetcode daily streak achieved");
    strcpy(b, "can I Go There");
    memset(big, 'h', 150);
    big[150] = 0;

    CHECK_STR_EQ(generateTag(a), "#leetcodeDailyStreakAchieved");
    CHECK_STR_EQ(generateTag(b), "#canIGoThere");

    {
        char *r = generateTag(big);
        CHECK_EQ_INT((int)strlen(r), 100);
        CHECK(r[0] == '#');
        CHECK(r[1] == 'h');
        CHECK(r[99] == 'h');
    }

    puts("3582. Generate Tag for Video Caption: OK");
    return 0;
}

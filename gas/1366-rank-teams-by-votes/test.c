#include "test_util.h"

char *rankTeams(char **votes, int votesSize);

int main(void)
{
    char *v1[] = {"ABC", "ACB", "ABC", "ACB", "ACB"};
    CHECK_STR_EQ(rankTeams(v1, 5), "ACB");

    char *v2[] = {"WXYZ", "XYZW"};
    CHECK_STR_EQ(rankTeams(v2, 2), "XWYZ");

    char *v3[] = {"ZMNAGUEDSJYLBOPHRQICWFXTVK"};
    CHECK_STR_EQ(rankTeams(v3, 1), "ZMNAGUEDSJYLBOPHRQICWFXTVK");

    char *v4[] = {"BCA", "CAB", "CBA", "ABC", "ACB", "BAC"};
    CHECK_STR_EQ(rankTeams(v4, 6), "ABC");
    puts("1366. Rank Teams by Votes: OK");
    return 0;
}
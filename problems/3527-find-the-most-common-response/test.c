#include "test_util.h"

char *findCommonResponse(char ***responses, int responsesSize, int *responsesColSize, int *returnSize);

int main(void)
{
    static char *d1[] = {(char *)"good", (char *)"ok", (char *)"good", (char *)"ok"};
    static char *d2[] = {(char *)"ok", (char *)"bad", (char *)"good", (char *)"ok", (char *)"ok"};
    static char *d3[] = {(char *)"good"};
    static char *d4[] = {(char *)"bad"};
    char **r1[] = {d1, d2, d3, d4};
    int c1[] = {4, 5, 1, 1};
    int rs = 0;

    static char *e1[] = {(char *)"good", (char *)"ok", (char *)"good"};
    static char *e2[] = {(char *)"ok", (char *)"bad"};
    static char *e3[] = {(char *)"bad", (char *)"notsure"};
    static char *e4[] = {(char *)"great", (char *)"good"};
    char **r2[] = {e1, e2, e3, e4};
    int c2[] = {3, 2, 2, 2};

    static char *f1[] = {(char *)"a"};
    char **r3[] = {f1};
    int c3[] = {1};

    CHECK_STR_EQ(findCommonResponse(r1, 4, c1, &rs), "good");
    CHECK_EQ_INT(rs, 1);
    CHECK_STR_EQ(findCommonResponse(r2, 4, c2, &rs), "bad");
    CHECK_STR_EQ(findCommonResponse(r3, 1, c3, &rs), "a");

    puts("3527. Find the Most Common Response: OK");
    return 0;
}

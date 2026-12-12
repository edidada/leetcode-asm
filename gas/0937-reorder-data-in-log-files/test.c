#include "test_util.h"

char **reorderLogFiles(char **logs, int logsSize, int *returnSize);

int main(void)
{
    char *logs[] = {"dig1 8 1 5 1", "let1 art can", "dig2 3 6", "let2 own kit dig", "let3 art zero"};
    int n = 0;
    char **r = reorderLogFiles(logs, 5, &n);
    CHECK_EQ_INT(n, 5);
    CHECK_STR_EQ(r[0], "let1 art can");
    CHECK_STR_EQ(r[1], "let3 art zero");
    CHECK_STR_EQ(r[2], "let2 own kit dig");
    CHECK_STR_EQ(r[3], "dig1 8 1 5 1");
    CHECK_STR_EQ(r[4], "dig2 3 6");

    char *logs2[] = {"a1 9 2 3 1", "g1 act car", "zo4 4 7", "ab1 off key dog", "a8 act zoo"};
    int n2 = 0;
    char **r2 = reorderLogFiles(logs2, 5, &n2);
    CHECK_STR_EQ(r2[0], "g1 act car");
    CHECK_STR_EQ(r2[1], "a8 act zoo");
    CHECK_STR_EQ(r2[2], "ab1 off key dog");
    CHECK_STR_EQ(r2[3], "a1 9 2 3 1");
    CHECK_STR_EQ(r2[4], "zo4 4 7");
    puts("937. Reorder Data in Log Files: OK");
    return 0;
}
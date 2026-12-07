#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool matchReplacement(char *s, char *sub, char ***mappings, int mappingsSize,
                      int *mappingsColSize);

int main(void)
{
    char *m1[] = {(char *)"e", (char *)"3"};
    char *m2[] = {(char *)"t", (char *)"7"};
    char *m3[] = {(char *)"t", (char *)"8"};
    char **mp1[] = {m1, m2, m3};
    CHECK(matchReplacement((char *)"fool3e7bar", (char *)"leet", mp1, 3, NULL));

    char *m4[] = {(char *)"0", (char *)"o"};
    char **mp2[] = {m4};
    CHECK(!matchReplacement((char *)"fooleetbar", (char *)"f00l", mp2, 1, NULL));
    CHECK(!matchReplacement((char *)"abc", (char *)"bd", NULL, 0, NULL));
    CHECK(matchReplacement((char *)"abc", (char *)"bc", NULL, 0, NULL));

    char *m5[] = {(char *)"a", (char *)"b"};
    char **mp3[] = {m5};
    CHECK(matchReplacement((char *)"bb", (char *)"aa", mp3, 1, NULL));

    puts("2301. Match Substring After Replacement: OK");
    return 0;
}

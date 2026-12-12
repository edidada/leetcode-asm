#include <stdbool.h>
#include "test_util.h"

char *reorganizeString(char *s);

static int ok(const char *r, const char *orig)
{
    if (r[0] == '\0') return 0;
    if ((int)strlen(r) != (int)strlen(orig)) return 0;
    for (int i = 1; r[i]; i++) if (r[i] == r[i-1]) return 0;
    int cnt[26] = {0}, c2[26] = {0};
    for (int i = 0; orig[i]; i++) cnt[orig[i]-'a']++;
    for (int i = 0; r[i]; i++) c2[r[i]-'a']++;
    for (int i = 0; i < 26; i++) if (cnt[i] != c2[i]) return 0;
    return 1;
}

int main(void)
{
    char s1[4] = "aab";
    char *r1 = reorganizeString(s1);
    if (!ok(r1, s1)) { printf("FAIL 767 case1: %s\n", r1); return 1; }

    char s2[5] = "aaab";
    CHECK_STR_EQ(reorganizeString(s2), "");

    char s3[9] = "vvvloooo";
    char *r3 = reorganizeString(s3);
    if (!ok(r3, s3)) { printf("FAIL 767 case3: %s\n", r3); return 1; }

    char s4[2] = "a";
    CHECK_STR_EQ(reorganizeString(s4), "a");

    puts("767. Reorganize String: OK");
    return 0;
}
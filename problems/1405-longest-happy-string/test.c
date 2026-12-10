#include <string.h>
#include "test_util.h"

char *longestDiverseString(int a, int b, int c);

static void chk(int a, int b, int c, int want_len)
{
    char *s = longestDiverseString(a, b, c);
    int len = (int)strlen(s);
    CHECK_EQ_INT(len, want_len);
    int cnt[3] = {0, 0, 0};
    for (int i = 0; i < len; i++) {
        CHECK(s[i] >= 'a' && s[i] <= 'c');
        cnt[s[i] - 'a']++;
        if (i >= 2)
            CHECK(!(s[i] == s[i - 1] && s[i] == s[i - 2]));
    }
    CHECK(cnt[0] <= a && cnt[1] <= b && cnt[2] <= c);
}

int main(void)
{
    chk(1, 1, 7, 8);
    chk(2, 2, 1, 5);
    chk(7, 1, 0, 5);
    chk(0, 0, 0, 0);
    chk(0, 1, 0, 1);
    chk(7, 7, 7, 21);
    puts("1405. Longest Happy String: OK");
    return 0;
}

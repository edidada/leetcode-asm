#include "test_util.h"
#include <stdlib.h>

char *strWithout3a3b(int a, int b);

static int valid(const char *s, int a, int b)
{
    int ca = 0, cb = 0;
    for (int i = 0; s[i]; ++i) {
        if (s[i] == 'a')
            ++ca;
        else if (s[i] == 'b')
            ++cb;
        else
            return 0;
        if (i >= 2 && s[i] == s[i - 1] && s[i] == s[i - 2])
            return 0;
    }
    return ca == a && cb == b;
}

int main(void)
{
    for (int a = 0; a <= 12; ++a) {
        for (int b = 0; b <= 12; ++b) {
            if (a > 2 * b + 2 || b > 2 * a + 2)
                continue;
            char *s = strWithout3a3b(a, b);
            CHECK(valid(s, a, b));
            free(s);
        }
    }
    puts("984. String Without AAA or BBB: OK");
    return 0;
}
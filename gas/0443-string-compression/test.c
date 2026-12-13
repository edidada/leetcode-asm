#include <stdbool.h>
#include "test_util.h"

int compress(char *chars, int charsSize);

static void check_bytes(char *got, const char *exp, int n)
{
    for (int i = 0; i < n; i++) {
        CHECK(got[i] == exp[i]);
    }
}

int main(void)
{
    {
        char s[] = {'a','a','b','b','c','c','c'};
        int n = compress(s, 7);
        CHECK_EQ_INT(n, 6);
        check_bytes(s, "a2b2c3", 6);
    }
    {
        char s[] = {'a'};
        CHECK_EQ_INT(compress(s, 1), 1);
        check_bytes(s, "a", 1);
    }
    {
        char s[] = {'a','b','b','b','b','b','b','b','b','b','b','b','b'};
        int n = compress(s, 13);
        CHECK_EQ_INT(n, 4);
        check_bytes(s, "ab12", 4);
    }
    {
        char s[100];
        for (int i = 0; i < 100; i++) s[i] = 'a';
        int n = compress(s, 100);
        CHECK_EQ_INT(n, 4);
        check_bytes(s, "a100", 4);
    }

    puts("443. String Compression: OK");
    return 0;
}
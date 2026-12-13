#include "test_util.h"

int compress(char *chars, int charsSize);

int main(void)
{
    {
        char s[] = {'a','a','b','b','c','c','c'};
        int n = compress(s, 7);
        CHECK_EQ_INT(n, 6);
        char e[] = {'a','2','b','2','c','3'};
        CHECK_INT_ARRAY(s, e, 6);
    }
    {
        char s[] = {'a'};
        CHECK_EQ_INT(compress(s, 1), 1);
        char e[] = {'a'};
        CHECK_INT_ARRAY(s, e, 1);
    }
    {
        char s[] = {'a','b','b','b','b','b','b','b','b','b','b','b','b'};
        int n = compress(s, 13);
        CHECK_EQ_INT(n, 4);
        char e[] = {'a','b','1','2'};
        CHECK_INT_ARRAY(s, e, 4);
    }
    {
        char s[100];
        for (int i = 0; i < 100; i++) s[i] = 'a';
        int n = compress(s, 100);
        CHECK_EQ_INT(n, 4);
        char e[] = {'a','1','0','0'};
        CHECK_INT_ARRAY(s, e, 4);
    }

    puts("443. String Compression: OK");
    return 0;
}
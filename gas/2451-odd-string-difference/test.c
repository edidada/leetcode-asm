#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *oddString(char **words, int wordsSize);

int main(void)
{
    static char *w1[] = {(char *)"adc", (char *)"wzy", (char *)"abc"};
    CHECK_STR_EQ(oddString(w1, 3), "abc");

    static char *w2[] = {(char *)"aaa", (char *)"bob", (char *)"ccc", (char *)"ddd"};
    CHECK_STR_EQ(oddString(w2, 4), "bob");

    static char *w3[] = {(char *)"abc", (char *)"bcd", (char *)"bbb"};
    CHECK_STR_EQ(oddString(w3, 3), "bbb");

    puts("2451. Odd String Difference: OK");
    return 0;
}

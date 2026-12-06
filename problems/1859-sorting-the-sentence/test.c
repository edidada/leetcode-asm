#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *sortSentence(char *s);

int main(void)
{
    char s1[] = "is2 sentence4 This1 a3";
    CHECK_STR_EQ(sortSentence(s1), "This is a sentence");

    char s2[] = "Myself2 Me1 I4 and3";
    CHECK_STR_EQ(sortSentence(s2), "Me Myself and I");

    char s3[] = "a1";
    CHECK_STR_EQ(sortSentence(s3), "a");

    char s4[] = "hello2 world1";
    CHECK_STR_EQ(sortSentence(s4), "world hello");

    puts("1859. Sorting the Sentence: OK");
    return 0;
}

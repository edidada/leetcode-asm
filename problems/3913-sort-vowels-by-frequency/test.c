#include <stdbool.h>
#include "test_util.h"

char *sortVowels(char *s);

int main(void)
{
    char a[] = "leetcode";
    CHECK_STR_EQ(sortVowels(a), "leetcedo");
    char b[] = "aeiaaioooa";
    CHECK_STR_EQ(sortVowels(b), "aaaaoooiie");
    char c[] = "baeiou";
    CHECK_STR_EQ(sortVowels(c), "baeiou");
    char d[] = "zzz";
    CHECK_STR_EQ(sortVowels(d), "zzz");

    puts("3913. Sort Vowels by Frequency: OK");
    return 0;
}
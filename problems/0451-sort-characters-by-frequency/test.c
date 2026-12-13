#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "tree";
    CHECK_STR_EQ(frequencySort(a), "eert");

    char b[] = "cccaaa";
    CHECK_STR_EQ(frequencySort(b), "aaaccc");

    char c[] = "Aabb";
    CHECK_STR_EQ(frequencySort(c), "bbAa");

    char d[] = "a";
    CHECK_STR_EQ(frequencySort(d), "a");

    char e[] = "";
    CHECK_STR_EQ(frequencySort(e), "");

    puts("451. Sort Characters By Frequency: OK");
    return 0;
}
#include "test_util.h"

int countVowelPermutation(int n);

int main(void)
{
    CHECK_EQ_INT(countVowelPermutation(1), 5);
    CHECK_EQ_INT(countVowelPermutation(2), 10);
    CHECK_EQ_INT(countVowelPermutation(5), 68);
    CHECK_EQ_INT(countVowelPermutation(20000), 759959057);
    puts("1220. Count Vowels Permutation: OK");
    return 0;
}
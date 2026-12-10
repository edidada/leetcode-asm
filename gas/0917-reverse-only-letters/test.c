#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "ab-cd";
    CHECK_STR_EQ(reverseOnlyLetters(a), "dc-ba");

    char b[] = "a-bC-dEf-ghIj";
    CHECK_STR_EQ(reverseOnlyLetters(b), "j-Ih-gfE-dCba");

    char c[] = "Test1ng-Leet=code-Q!";
    CHECK_STR_EQ(reverseOnlyLetters(c), "Qedo1ct-eeLg=ntse-T!");

    char d[] = "123";
    CHECK_STR_EQ(reverseOnlyLetters(d), "123");

    char e[] = "a";
    CHECK_STR_EQ(reverseOnlyLetters(e), "a");

    puts("917. Reverse Only Letters: OK");
    return 0;
}

#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "thequickbrownfoxjumpsoverthelazydog";
    CHECK(checkIfPangram(a));

    char b[] = "leetcode";
    CHECK(!checkIfPangram(b));

    char c[] = "abcdefghijklmnopqrstuvwxyz";
    CHECK(checkIfPangram(c));

    char d[] = "a";
    CHECK(!checkIfPangram(d));

    char e[] = "abcdefghijklmnopqrstuvwxyza";
    CHECK(checkIfPangram(e));

    puts("1832. Check if the Sentence Is Pangram: OK");
    return 0;
}

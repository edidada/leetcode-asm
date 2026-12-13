#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(checkInclusion("ab", "eidbaooo"));
    CHECK(!checkInclusion("ab", "eidboaoo"));
    CHECK(checkInclusion("adc", "dcda"));
    CHECK(checkInclusion("a", "a"));
    CHECK(!checkInclusion("abc", "ab"));

    puts("567. Permutation in String: OK");
    return 0;
}
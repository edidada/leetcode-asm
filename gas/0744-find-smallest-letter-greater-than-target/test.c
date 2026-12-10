#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "cfj";
    CHECK_EQ_INT(nextGreatestLetter(a, 3, 'a'), 'c');
    CHECK_EQ_INT(nextGreatestLetter(a, 3, 'c'), 'f');
    CHECK_EQ_INT(nextGreatestLetter(a, 3, 'd'), 'f');
    CHECK_EQ_INT(nextGreatestLetter(a, 3, 'j'), 'c');
    CHECK_EQ_INT(nextGreatestLetter(a, 3, 'z'), 'c');

    char b[] = "ab";
    CHECK_EQ_INT(nextGreatestLetter(b, 2, 'a'), 'b');
    CHECK_EQ_INT(nextGreatestLetter(b, 2, 'b'), 'a');

    puts("744. Find Smallest Letter Greater Than Target: OK");
    return 0;
}

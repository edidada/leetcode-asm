#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(lengthLongestPath(
        "dir\n\tsubdir1\n\t\tfile1.ext\n\t\tsubsubdir1\n\tsubdir2\n\t\tsubsubdir2\n\t\t\tfile2.ext"),
        32);
    CHECK_EQ_INT(lengthLongestPath("a"), 0);
    CHECK_EQ_INT(lengthLongestPath("file.txt"), 8);
    CHECK_EQ_INT(lengthLongestPath("a\n\tb.txt"), 7);
    CHECK_EQ_INT(lengthLongestPath("dir\n\tsubdir1\n\tsubdir2"), 0);

    puts("388. Longest Absolute File Path: OK");
    return 0;
}
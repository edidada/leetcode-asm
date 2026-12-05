#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "leetcode";
    CHECK_EQ_INT(firstUniqChar(a), 0);

    char b[] = "loveleetcode";
    CHECK_EQ_INT(firstUniqChar(b), 2);

    char c[] = "aabb";
    CHECK_EQ_INT(firstUniqChar(c), -1);

    char d[] = "z";
    CHECK_EQ_INT(firstUniqChar(d), 0);

    char e[] = "";
    CHECK_EQ_INT(firstUniqChar(e), -1);

    puts("387. First Unique Character in a String: OK");
    return 0;
}

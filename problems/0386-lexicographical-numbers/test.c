#include "leetcode.h"
#include "test_util.h"

int *lexicalOrder(int n, int *returnSize);

int main(void)
{
    int expected1[] = {1, 10, 11, 12, 13, 2, 3, 4, 5, 6, 7, 8, 9};
    int rs = 0;
    int *r1 = lexicalOrder(13, &rs);
    CHECK_EQ_INT(rs, 13);
    CHECK_INT_ARRAY(r1, expected1, 13);

    int expected2[] = {1, 2, 3};
    int *r2 = lexicalOrder(3, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(r2, expected2, 3);

    int *r3 = lexicalOrder(1, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_INT_ARRAY(r3, expected2, 1);

    puts("386. Lexicographical Numbers: OK");
    return 0;
}

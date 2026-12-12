#include "test_util.h"

int kthGrammar(int n, int k);

int main(void)
{
    CHECK_EQ_INT(kthGrammar(1, 1), 0);
    CHECK_EQ_INT(kthGrammar(2, 1), 0);
    CHECK_EQ_INT(kthGrammar(2, 2), 1);
    CHECK_EQ_INT(kthGrammar(4, 5), 1);
    CHECK_EQ_INT(kthGrammar(30, 43491), 0);
    puts("779. K-th Symbol in Grammar: OK");
    return 0;
}
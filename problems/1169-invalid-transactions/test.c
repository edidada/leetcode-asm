#include <string.h>
#include "test_util.h"

char **invalidTransactions(char **transaction, int n, int *returnSize);

static int has(char **arr, int n, const char *s)
{
    for (int i = 0; i < n; ++i)
        if (strcmp(arr[i], s) == 0)
            return 1;
    return 0;
}

int main(void)
{
    char *t1[3] = {"alice,20,800,mtv", "alice,50,100,beijing", "bob,100,500,shanghai"};
    int n1 = 0;
    char **r1 = invalidTransactions(t1, 3, &n1);
    CHECK_EQ_INT(n1, 2);
    CHECK(has(r1, n1, "alice,20,800,mtv"));
    CHECK(has(r1, n1, "alice,50,100,beijing"));

    char *t2[2] = {"alice,20,800,mtv", "alice,50,1200,mtv"};
    int n2 = 0;
    char **r2 = invalidTransactions(t2, 2, &n2);
    CHECK_EQ_INT(n2, 1);
    CHECK(has(r2, n2, "alice,50,1200,mtv"));

    char *t3[1] = {"alice,20,800,mtv"};
    int n3 = 0;
    char **r3 = invalidTransactions(t3, 1, &n3);
    CHECK_EQ_INT(n3, 0);

    char *t4[2] = {"alice,20,800,mtv", "alice,80,800,mtv"};
    int n4 = 0;
    char **r4 = invalidTransactions(t4, 2, &n4);
    CHECK_EQ_INT(n4, 0);
    (void)r3;
    (void)r4;
    puts("1169. Invalid Transactions: OK");
    return 0;
}
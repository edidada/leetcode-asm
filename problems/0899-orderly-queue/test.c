#include "test_util.h"

char *orderlyQueue(char *s, int k);

int main(void)
{
    char a[] = "cba";
    CHECK_STR_EQ(orderlyQueue(a, 1), "acb");
    char b[] = "baaca";
    CHECK_STR_EQ(orderlyQueue(b, 3), "aaabc");
    char c[] = "aabb";
    CHECK_STR_EQ(orderlyQueue(c, 1), "aabb");
    puts("899. Orderly Queue: OK");
    return 0;
}
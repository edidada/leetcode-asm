#include <stdbool.h>
#include "test_util.h"

int numUniqueEmailAddresses(char **emails, int emailsSize);

int main(void)
{
    char *a[] = {"test.email+alex@leetcode.com",
                 "test.e.mail+bob.cathy@leetcode.com",
                 "testemail+david@lee.tcode.com"};
    CHECK_EQ_INT(numUniqueEmailAddresses(a, 3), 2);
    char *b[] = {"a@leetcode.com", "b@leetcode.com", "c@leetcode.com"};
    CHECK_EQ_INT(numUniqueEmailAddresses(b, 3), 3);
    char *c[] = {"a.b@x.com", "ab@x.com"};
    CHECK_EQ_INT(numUniqueEmailAddresses(c, 2), 1);

    puts("929. Unique Email Addresses: OK");
    return 0;
}
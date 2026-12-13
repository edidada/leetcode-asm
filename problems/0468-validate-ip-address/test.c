#include "test_util.h"

char *validIPAddress(char *queryIP);

int main(void)
{
    {
        char s[] = "172.16.254.1";
        CHECK_STR_EQ(validIPAddress(s), "IPv4");
    }
    {
        char s[] = "172.16.254.01";
        CHECK_STR_EQ(validIPAddress(s), "Neither");
    }
    {
        char s[] = "2001:0db8:85a3:0000:0000:8a2e:0370:7334";
        CHECK_STR_EQ(validIPAddress(s), "IPv6");
    }
    {
        char s[] = "2001:db8:85a3:0:0:8A2E:0370:7334";
        CHECK_STR_EQ(validIPAddress(s), "IPv6");
    }
    {
        char s[] = "256.256.256.256";
        CHECK_STR_EQ(validIPAddress(s), "Neither");
    }
    {
        char s[] = "2001:0db8:85a3:0:0:8A2E:0370:7334:";
        CHECK_STR_EQ(validIPAddress(s), "Neither");
    }
    {
        char s[] = "1e1.4.5.6";
        CHECK_STR_EQ(validIPAddress(s), "Neither");
    }

    puts("468. Validate IP Address: OK");
    return 0;
}
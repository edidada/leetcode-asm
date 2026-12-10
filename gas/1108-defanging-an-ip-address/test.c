#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "1.1.1.1";
    CHECK_STR_EQ(defangIPaddr(a), "1[.]1[.]1[.]1");

    char b[] = "255.100.50.0";
    CHECK_STR_EQ(defangIPaddr(b), "255[.]100[.]50[.]0");

    char c[] = "0.0.0.0";
    CHECK_STR_EQ(defangIPaddr(c), "0[.]0[.]0[.]0");

    puts("1108. Defanging an IP Address: OK");
    return 0;
}

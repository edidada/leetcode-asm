#include <stdbool.h>
#include "test_util.h"

#define MOD 1000000007

int countValidStrings(int n, int k);

int main(void)
{
    CHECK_EQ_INT(countValidStrings(3, 1), 16250);
    CHECK_EQ_INT(countValidStrings(3, 2), 16900);
    CHECK_EQ_INT(countValidStrings(2, 1), 650);
    CHECK_EQ_INT(countValidStrings(4, 2), 422500);
    CHECK_EQ_INT(countValidStrings(5, 3), 10985000);

    /* n = 100000, k = 1：一条链，26 * 25^(n-1) */
    long long expect = 26;
    for (int i = 1; i < 100000; i++) {
        expect = expect * 25 % MOD;
    }
    CHECK_EQ_INT(countValidStrings(100000, 1), expect);

    /* n = 100000, k = 99999：m = 99999，只有一条链的第二个字符要避让 */
    long long expect2 = 25;
    for (int i = 0; i < 99999; i++) {
        expect2 = expect2 * 26 % MOD;
    }
    CHECK_EQ_INT(countValidStrings(100000, 99999), expect2);

    puts("4126. Count Valid K-Distance Strings: OK");
    return 0;
}

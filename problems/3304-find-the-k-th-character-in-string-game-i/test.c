#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char kthCharacter(int k);

int main(void)
{
    CHECK_EQ_INT(kthCharacter(1), 'a');
    CHECK_EQ_INT(kthCharacter(2), 'b');
    CHECK_EQ_INT(kthCharacter(3), 'b');
    CHECK_EQ_INT(kthCharacter(5), 'b');
    CHECK_EQ_INT(kthCharacter(10), 'c');
    CHECK_EQ_INT(kthCharacter(16), 'e');

    puts("3304. Find the K-th Character in String Game I: OK");
    return 0;
}

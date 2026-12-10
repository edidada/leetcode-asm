#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool sumGame(char *num);

int main(void)
{
    CHECK(!sumGame("5023"));
    CHECK(sumGame("25??"));
    CHECK(!sumGame("?3295???"));
    CHECK(sumGame("123?"));
    CHECK(sumGame("1?2?"));
    CHECK(!sumGame("0000"));
    CHECK(sumGame("12"));
    CHECK(sumGame("?0"));

    puts("1927. Sum Game: OK");
    return 0;
}

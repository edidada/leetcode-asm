#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *decodeCiphertext(char *encodedText, int rows);

int main(void)
{
    char a1[] = "ch   ie   pr";
    CHECK_STR_EQ(decodeCiphertext(a1, 3), "cipher");

    char a2[] = "hello";
    CHECK_STR_EQ(decodeCiphertext(a2, 1), "hello");

    char a3[] = "abc ef";
    CHECK_STR_EQ(decodeCiphertext(a3, 2), "aebfc");

    char a4[] = "a";
    CHECK_STR_EQ(decodeCiphertext(a4, 1), "a");

    char a5[] = "ab  cd  ";
    CHECK_STR_EQ(decodeCiphertext(a5, 2), "acbd");

    puts("2075. Decode the Slanted Ciphertext: OK");
    return 0;
}

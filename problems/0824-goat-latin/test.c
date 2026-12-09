#include <stdbool.h>
#include "test_util.h"

char *toGoatLatin(char *sentence);

int main(void)
{
    char a[] = "I speak Goat Latin";
    CHECK_STR_EQ(toGoatLatin(a), "Imaa peaksmaaa oatGmaaaa atinLmaaaaa");
    char b[] = "The quick brown fox jumped over the lazy dog";
    CHECK_STR_EQ(toGoatLatin(b), "heTmaa uickqmaaa rownbmaaaa oxfmaaaaa umpedjmaaaaaa overmaaaaaaa hetmaaaaaaaa azylmaaaaaaaaa ogdmaaaaaaaaaa");

    puts("824. Goat Latin: OK");
    return 0;
}
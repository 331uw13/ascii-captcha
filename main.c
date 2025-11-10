#include <stdio.h>
#include <stdlib.h>

#include "ascii_captcha.h"




int main() {
    if(!ascii_captcha_init()) {
        fprintf(stderr, "Failed to create seed for rand().\n");
        return 1;
    }

    char  answer[6] = { 0 };
    char* buffer = get_random_captcha_buffer(answer, sizeof(answer)-1);


    printf("%s\n", buffer);

    printf("Answer: %s\n", answer);

    free(buffer);
    return 0;
}


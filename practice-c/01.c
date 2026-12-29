#include <stdio.h>

int main() {
    long int x = 10000000000;
    long* ptr = &x;

    printf("Address of x: %p\n", ptr);
    printf("Value of x: %ld\n", *ptr);

    return 0;
}

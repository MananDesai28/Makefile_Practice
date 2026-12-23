#include <stdio.h>
#include "arithmetic_operations.h"

int main(void) {
    float a, b;

    printf("Enter a number: ");
    scanf("%f", &a);

    printf("Enter another number: ");
    scanf("%f", &b);

    printf("Sum: %d\n", addition((int)a, (int)b));
    printf("Difference: %d\n", subtraction((int)a, (int)b));
    printf("Product: %.2f\n", multiplication(a, b));

    return 0;
}

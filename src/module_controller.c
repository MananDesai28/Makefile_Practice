#include <stdio.h>
#include "module_controller.h"
#include "temperature_conversion.h"
#include "arithmetic_operations.h"

void moduleController(void) {
    printf("%s", WELCOME_MSG);
    int ask;
    char ans = 'y';

    while (ans == 'y' || ans == 'Y') {
        printf("\nMENU:\n1) Arithmetic Operations\n2) Temperature Conversion\nWhich Module to be executed (1/2): ");
        scanf("%d", &ask);

        switch (ask) {
            case 1: {
                float a, b;
                printf("Enter two numbers: ");
                scanf("%f %f", &a, &b);
                printf("Sum: %d\n", addition((int)a, (int)b));
                printf("Difference: %d\n", subtraction((int)a, (int)b));
                printf("Multiplication: %.2f\n", multiplication(a, b));
                break;
            }
            case 2: {
                float temp;
                int convChoice;
                printf("\n1. Celsius to Fahrenheit\n2. Fahrenheit to Celsius\nWhich Conversion to Opt: ");
                scanf("%d", &convChoice);

                if (convChoice == 1) {
                    printf("Enter Temperature: ");
                    scanf("%f", &temp);
                    printf("Fahrenheit: %.4f F\n", Celsius_to_Fahrenheit(temp));
                } else if (convChoice == 2) {
                    printf("Enter Temperature: ");
                    scanf("%f", &temp);
                    printf("Celsius: %.4f C\n", Fahrenheit_to_Celsius(temp));
                } else {
                    printf("Please Enter a Valid Conversion Choice\n");
                }
                break;
            }
            default:
                printf("Please Enter a Valid Choice\n");
                break;
        }

        printf("Do you want to Continue (y/n)?: ");
        scanf(" %c", &ans);
    }
}

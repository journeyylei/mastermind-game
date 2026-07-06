#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <string.h>
#include <ctype.h>
#include <stdint.h>
#include <bsd/stdlib.h>

// Mastermind in C

// gcc -g3 -std=c11 -Wall -Werror -o mm mastermind.c -lm -lbsd
//  ./mm

// genrand_res53() returns a pseudo-random real number on [0,1) with 53-bit resolution.

// code mastermind game
int main(int argc, char **argv)
{
    // 6 number generator between 0-9
    uint32_t code[6];

    // int guessCount = 0;

    // generate random numbers between 0-9
    uint32_t upper = 15;
    uint32_t lower = 0;
    uint32_t i;

    // uint32_t isCode;
    // isCode = arc4random_uniform(upper - lower + 1) + lower;
    // printf("\nisCode: %X \n", isCode);

    for (i = 0; i < 6; i++)
    {
        uint32_t num = (arc4random_uniform(upper + 1)) + lower;
        code[i] = num;
    }

    // srand(time(0));
    // for (i = 0; i < 6; i++)
    // {
    //     int num = (rand() % (upper - lower + 1)) + lower;
    //     code[i] = num;
    // }

    // for (int i = 0; i < sizeof(code) ; i++)
    // {
    //     printf("%d", code[i]);
    // }

    // printf("\nCode: ");

    // for (int i = 0; i < 6 ; i++)
    // {
    //     printf("%d", code[i]);
    // }

    printf("\nAnswer Code: "); // for testing and grading purposes

    for (int i = 0; i < 6; i++)
    {
        printf("%X ", code[i]);
    }

    printf("\n\nWelcome to Mastermind!\nYou have 20 attempts to guess the 6 digit code [0-9a-f].");
    printf("\nx = correct value and wrong position , C = correct value and correct position , 0 = incorrect: ");

    printf("\n\n");

    int correct = 0;
    int guesses = 1;

    printf("\n# of attempts: %d\n", guesses);
    printf("Enter your six number guesses with spaces in between each of the six numbers (EX: a 2 e 5 f 6):\n");

    while (guesses <= 20 && correct == 0)
    {
        // get user input for guess ignoring spaces
        uint32_t guess[6];

        // printf("Enter your six number guesses with spaces in between each of the six numbers (EX: 1 2 3 4 5 6): ");

        // for (int i = 0; i < 6; ++i)
        // {
        //     scanf("%X " , &guess[i]);
        // }

        scanf("%X %X %X %X %X %X", &guess[0], &guess[1], &guess[2], &guess[3], &guess[4], &guess[5]);

        // char input[13];
        // fgets(input, 13, stdin);
        // int j = 0;
        // for (int i = 0; i < strlen(input); i++)
        // {
        //     if (input[i] != ' ')
        //     {
        //         guess[j] = input[i] - '0';
        //         j++;
        //     }
        // }

        // print input
        //  printf("\nYour guess: ");
        //  for (int i = 0; i < 6; i++)
        //  {
        //      printf("%X ", guess[i]);
        //  }

        // printf("\n\nHere is the interpretation of if your guessed both the correct number and position (X=wrong , O=right): ");

        // int array [7];
        int k = 0;
        int zero = 0;
        // check if guess is correct

        printf("\n");

        for (int i = 0; i < 6; i++)
        {
            if (code[i] == 0)
                zero++;

            if (guess[i] == code[i])
            {
                printf("C ");
                // array[k] = guess[i];
                k++;
            }

            else if (guess[i] == code[0] || guess[i] == code[1] || guess[i] == code[2] || guess[i] == code[3] || guess[i] == code[4] || guess[i] == code[5])
            {
                printf("X ");
            }

            else if (guess[i] != code[i])
            {
                printf("0 ");
            }
        }

        printf("\n\n");

        // printf("Here is the interpretation of if your guessed the correct number but wrong position (C=correct number, wrong position): ");

        // printf("\n\n");

        // check if guess is correct
        int correct = 0;
        for (int i = 0; i < 6; i++)
        {
            if (guess[i] == code[i])
            {
                correct++;
            }
        }

        if (correct == 6)
        {
            printf("Congrats, You win!\n");
            break;
        }
        else if (guesses == 20)
        {
            printf("Oops, You lose!\n");

            printf("\nHere's the Answer Code: ");

            for (int i = 0; i < 6; i++)
            {
                printf("%X ", code[i]);
            }

            guesses++;
        }
        else if (correct != 6 && guesses < 20)
        {
            // printf("You have %d guesses left\n", 20 - guesses);
            guesses++;
            printf("# of attempts: %d", guesses);
            printf("\nNext guess: ");
        }

        // printf("\n\nNext guess: ");
    }

    printf("\n\n");

    return 0;
}

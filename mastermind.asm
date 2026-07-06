
; Mastermind in ASM


extern printf
extern scanf
extern init_genrand
extern genrand_int32 

;extern numGen
;extern arc4random_uniform

section .data

codeIs db 10,"Answer Code: ", 0
instructions db "Welcome to Mastermind!", 10, "You have 20 attempts to guess the 6 digit code [0-9a-f].", 10, 0
instruct db "Enter your six digit guess with spaces in between (EX: 1 b 3 4 f 6): ", 10,0
guessRec db "guess: %d %d %d %d %d %d", 10,0
guide db "x = correct value and wrong position , C = correct value and correct position , 0 = incorrect: ", 10,0
x db "x ",0
C db "C ",0
zero db "0 ",0
newLine db 10,0
win db 10,10,"Congrats, You Win!", 10,10,0
lose db 10,10,"Oops, You Lose!",10,0
attempts db 10,"# of Attempt(s): %d", 10,0

scanGuess db "%X %X %X %X %X %X",0
;code db "%d",0
codeRev db "%X %X %X %X %X %X",10," ",10,0
;result db "%s",0

;answer: dd 1,2,3,4,5,6 ;answer to the code
count dd 0 ;counts the number of guesses
index dd 0 
allC dd 0 
upper dd 16
lower dd 0

section .bss
randSeed: resd 1 
guess: resd 6 ;stores the guess
answer: resb 6 ;stores the result


section .text

global main

main:
    push ebp      
    mov ebp, esp

    push codeIs
    call printf
    add esp, 4
    
    ; ;prints the array answer to see what the code is
    ; push dword [answer+20]   
    ; push dword [answer+16]    
    ; push dword [answer+12]    
    ; push dword [answer+8]     
    ; push dword [answer+4]      
    ; push dword [answer]      

    ; push codeRev
    ; call printf
    ; add esp, 28


 .genSeed:
    rdrand eax 
    mov dword [randSeed], eax ;stores the seed
    push dword [randSeed]
    call init_genrand  ; initialize the random number generator
    add esp, 4       ; clean up the stack


.genCode:			; generate the answer
    call genrand_int32  
    cdq     

    mov ecx, 16 ;everything below 16 ?
    mov edx, 0   

    idiv ecx 
    mov eax, [index] 

    mov dword [answer+eax*4], edx
    inc dword [index] ;increments the index
    cmp dword [index], 6
    jne .genCode


    ;prints the array answer to see what the code is, mainly for testing and grading purposes
    push dword [answer+20]
    push dword [answer+16]
    push dword [answer+12]
    push dword [answer+8]
    push dword [answer+4]
    push dword [answer]

    push codeRev
    call printf
    add esp, 28

    ;/////

    ; push codeIs
    ; call printf
    ; add esp, 4
    
    ; mov eax, [upper]
    ; push eax
    ; call arc4random_uniform 
    ; add esp, 4
    ; mov dword [answer], eax

    ; push codeIs
    ; call printf
    ; add esp, 4

    ;////

    ; ;prints the array answer to see what the code is   
    ; push dword [answer]      

    ; push codeRev
    ; call printf
    ; add esp, 28

    
    ; mov eax, upper
    ; push eax
    ; call arc4random_uniform
    ; add esp, 4
    ; mov dword [answer+4], eax

    ; mov eax, upper
    ; push eax
    ; call arc4random_uniform
    ; add esp, 4
    ; mov dword [answer+8], eax

    ; mov eax, upper
    ; push eax
    ; call arc4random_uniform
    ; add esp, 4
    ; mov dword [answer+12], eax
    
    ; mov eax, upper
    ; push eax
    ; call arc4random_uniform
    ; add esp, 4
    ; mov dword [answer+16], eax

    ; mov eax, upper
    ; push eax
    ; call arc4random_uniform
    ; add esp, 4
    ; mov dword [answer+20], eax

    ;instructions
    push instructions
    call printf
    add esp, 4

    push guide
    call printf
    add esp, 4
    mov dword [index], 0 ;sets to 0 so that the loop will run


.input:

    mov dword [allC], 0 ;reset to 0
    mov dword [index], 0 

    cmp dword [count], 20
    jge .loses ;if greater than or equal to 20 prints lose message

    inc dword [count] ;keep track of attempts

    ;attempts
    push dword [count]
    push attempts
    call printf
    add esp, 8

    push instruct
    call printf
    add esp, 4

    ;scans the guess 
    push dword guess+20
    push dword guess+16
    push dword guess+12
    push dword guess+8
    push dword guess+4
    push dword guess  
    push scanGuess
    call scanf
    add esp, 28

    ; ;prints the guess
    ; push dword [guess+20]
    ; push dword [guess+16]
    ; push dword [guess+12]
    ; push dword [guess+8]
    ; push dword [guess+4]
    ; push dword [guess]

    ; push guessRec
    ; call printf
    ; add esp, 28


    ; inc dword [count] ;keeps track of attempts

    ; ;attempts
    ; push dword [count]
    ; push attempts
    ; call printf
    ; add esp, 8

.check:
    ;check if guess[index] is anywhere in answer
    mov edi, [index]
    mov esi, [answer+edi*4]
    mov edx, [guess+edi*4]

    cmp esi, edx ;compares the guess to the answer
    je .c ;if equal to then it is correct

    ;check if guess[index] is anywhere in answer
    cmp  edx, dword [answer]
    je .x
    cmp edx, dword [answer+4]
    je .x
    cmp  edx, dword [answer+8]
    je .x
    cmp  edx, dword [answer+12]
    je .x
    cmp  edx, dword [answer+16]
    je .x
    cmp  edx, dword [answer+20]
    je .x


    ;if the guess is not correct then it prints 0
    push zero
    call printf
    add esp, 4
    
    inc dword [index]
    cmp dword [index], 6 ;if the index is not 6
    jne .check
    jge .again
    ;jmp .end



.c:
    ;if the guess is correct then it prints C

    push C
    call printf
    add esp, 4

    inc dword [allC]
    cmp dword [allC], 6
    je .win

    inc dword [index]
    cmp dword [index], 6 ;if the index is not 6
    jne .check
    jge .again

.x:
    ;if the guess is not correct then it prints x
    push x
    call printf
    add esp, 4
    inc dword [index]
    cmp dword [index], 6 ;if index is 6 then it will go to the next guess
    jne .check
    jge .again

.again:
    push newLine
    call printf
    add esp, 4

    ; push newLine
    ; call printf
    ; add esp, 4

    ; ;attempts
    ; push dword [count]
    ; push attempts
    ; call printf
    ; add esp, 8

    jmp .input

    ; ;prints the guess
    ; push dword [guess+20]
    ; push dword [guess+16]
    ; push dword [guess+12]
    ; push dword [guess+8]
    ; push dword [guess+4]
    ; push dword [guess]

    ; push guessRec
    ; call printf
    ; add esp, 28

    


.loses:
    push lose
    call printf
    add esp, 4

    push codeIs
    call printf
    add esp, 4
    

    ;prints the array answer to see what the code is
    push dword [answer+20]   
    push dword [answer+16]    
    push dword [answer+12]    
    push dword [answer+8]     
    push dword [answer+4]      
    push dword [answer]      

    push codeRev
    call printf
    add esp, 28

    jmp .end

.win:
    push win
    call printf
    add esp, 4
    jmp .end

.end:
    mov eax, 0
    mov esp, ebp  ;restore the stack
    pop ebp       

    ret             ;return
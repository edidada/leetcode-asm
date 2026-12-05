; LeetCode 1880. Check if Word Equals Summation of Two Words
; bool isSumEqual(char *firstWord, char *secondWord, char *targetWord)
; 把每个单词按 a=0, b=1, ..., z=25 转成十进制数，判断两数之和是否等于目标数。
;
; System V AMD64 ABI: rdi = firstWord, rsi = secondWord, rdx = targetWord,
;                     返回值 eax = 0/1

default rel

; 将参数字符串转成数值，结果放在 eax，指针前进到字符串末尾。
%macro WORD_VALUE 1
    xor     eax, eax
%%loop:
    mov     cl, byte [%1]
    test    cl, cl
    jz      %%done
    imul    eax, eax, 10
    sub     cl, 'a'
    movzx   ecx, cl
    add     eax, ecx
    inc     %1
    jmp     %%loop
%%done:
%endmacro

section .text
global isSumEqual
isSumEqual:
    WORD_VALUE rdi
    mov     r8d, eax                ; firstWord 的数值
    WORD_VALUE rsi
    add     r8d, eax                ; firstWord + secondWord
    WORD_VALUE rdx
    cmp     r8d, eax
    sete    al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

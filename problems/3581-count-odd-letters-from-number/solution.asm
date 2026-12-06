; LeetCode 3581. Count Odd Letters from Number
; int countOddLetters(int n)
; 把每个数位换成英文单词后拼接，对字母做奇偶翻转，最后统计奇偶为奇的字母个数。
;
; System V AMD64 ABI

default rel

section .bss
align 8
od_ptr:
    resq 10
od_par:
    resd 26

section .text
global countOddLetters
countOddLetters:
    push    rbx
    push    r12
    lea     r8, [rel od_ptr]
    lea     r9, [rel w_zero]
    mov     [r8], r9
    lea     r9, [rel w_one]
    mov     [r8 + 8], r9
    lea     r9, [rel w_two]
    mov     [r8 + 16], r9
    lea     r9, [rel w_three]
    mov     [r8 + 24], r9
    lea     r9, [rel w_four]
    mov     [r8 + 32], r9
    lea     r9, [rel w_five]
    mov     [r8 + 40], r9
    lea     r9, [rel w_six]
    mov     [r8 + 48], r9
    lea     r9, [rel w_seven]
    mov     [r8 + 56], r9
    lea     r9, [rel w_eight]
    mov     [r8 + 64], r9
    lea     r9, [rel w_nine]
    mov     [r8 + 72], r9
    lea     r10, [rel od_par]
    xor     ecx, ecx
.zero:
    cmp     ecx, 26
    jge     .digits
    mov     dword [r10 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.digits:
    mov     eax, edi
    mov     ecx, 10
.split:
    xor     edx, edx
    div     ecx
    mov     r12d, eax
    mov     r11d, edx
    mov     rbx, [r8 + r11 * 8]
.letters:
    movzx   eax, byte [rbx]
    test    al, al
    jz      .next_digit
    sub     eax, 97
    xor     dword [r10 + rax * 4], 1
    inc     rbx
    jmp     .letters
.next_digit:
    test    r12d, r12d
    jz      .count
    mov     eax, r12d
    jmp     .split
.count:
    xor     eax, eax
    xor     ecx, ecx
.sum:
    cmp     ecx, 26
    jge     .done
    add     eax, dword [r10 + rcx * 4]
    inc     ecx
    jmp     .sum
.done:
    pop     r12
    pop     rbx
    ret

section .rodata
w_zero:  db "zero", 0
w_one:   db "one", 0
w_two:   db "two", 0
w_three: db "three", 0
w_four:  db "four", 0
w_five:  db "five", 0
w_six:   db "six", 0
w_seven: db "seven", 0
w_eight: db "eight", 0
w_nine:  db "nine", 0

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 860. Lemonade Change
; bool lemonadeChange(int *bills, int billsSize)
; 贪心找零：优先用 10 美元和 5 美元，其次用三张 5 美元。
;
; System V AMD64 ABI: rdi = bills, esi = billsSize, 返回值 al

default rel

section .text
global lemonadeChange
lemonadeChange:
    xor     eax, eax                ; count of 5
    xor     edx, edx                ; count of 10
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .true
    mov     r8d, dword [rdi + rcx*4]

    cmp     r8d, 5
    jne     .not_five
    inc     eax
    jmp     .next

.not_five:
    cmp     r8d, 10
    jne     .twenty
    test    eax, eax
    jz      .false
    dec     eax
    inc     edx
    jmp     .next

.twenty:
    test    edx, edx
    jz      .three_fives
    test    eax, eax
    jz      .three_fives
    dec     edx
    dec     eax
    jmp     .next

.three_fives:
    cmp     eax, 3
    jl      .false
    sub     eax, 3

.next:
    inc     ecx
    jmp     .loop

.true:
    mov     eax, 1
    ret

.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 3232. Find if Digit Game Can Be Won
; bool canAliceWin(int *nums, int numsSize)
; Alice 选一位数、Bob 选两位数（或反过来）。双方总和不同则 Alice 必胜。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 al

default rel

section .text
global canAliceWin
canAliceWin:
    xor     eax, eax                    ; sum of one-digit numbers
    xor     edx, edx                    ; sum of two-digit numbers
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .compare
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, 10
    jge     .two_digit
    add     eax, r8d
    jmp     .next
.two_digit:
    add     edx, r8d
.next:
    inc     ecx
    jmp     .loop

.compare:
    sub     eax, edx                    ; non-zero means the sums differ
    test    eax, eax
    setne   al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

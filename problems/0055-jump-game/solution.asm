; LeetCode 55. Jump Game
; int canJump(int *nums, int numsSize)
; 贪心：维护能到达的最远下标。
;
; System V AMD64 ABI

default rel

section .text
global canJump
canJump:
    xor     ecx, ecx
    xor     r8d, r8d
.loop:
    cmp     ecx, esi
    jge     .yes
    cmp     ecx, r8d
    jg      .no
    mov     eax, dword [rdi + rcx * 4]
    add     eax, ecx
    cmp     eax, r8d
    jle     .next
    mov     r8d, eax
.next:
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

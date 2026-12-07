; LeetCode 942. DI String Match
; int *diStringMatch(char *s, int *returnSize)
; 维护当前可用的最小值和最大值：遇到 I 取最小值，遇到 D 取最大值，最后一个数字自然落在中间。
;
; System V AMD64 ABI

default rel

section .bss
align 4
dim_res:
    resd 10001

section .text
global diStringMatch
diStringMatch:
    lea     r8, [rel dim_res]
    mov     r9, rsi
    xor     eax, eax
.slen:
    cmp     byte [rdi + rax], 0
    je      .got
    inc     eax
    jmp     .slen
.got:
    mov     edx, eax
    inc     edx
    mov     dword [r9], edx
    mov     esi, eax
    mov     r11d, eax
    xor     ecx, ecx
    xor     r10d, r10d
.loop:
    cmp     ecx, esi
    jge     .tail
    mov     al, byte [rdi + rcx]
    cmp     al, 73
    jne     .put_max
    mov     dword [r8 + rcx * 4], r10d
    inc     r10d
    jmp     .next
.put_max:
    mov     dword [r8 + rcx * 4], r11d
    dec     r11d
.next:
    inc     ecx
    jmp     .loop
.tail:
    mov     dword [r8 + rcx * 4], r10d
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

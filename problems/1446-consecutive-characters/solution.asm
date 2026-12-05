; LeetCode 1446. Consecutive Characters
; int maxPower(char *s)
; 顺序扫描字符串，维护当前连续相同字符的长度和最大值。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global maxPower
maxPower:
    xor     eax, eax                ; best
    xor     r8d, r8d                ; current run length
    xor     ecx, ecx                ; i
    xor     r9d, r9d                ; previous char

.loop:
    movzx   r10d, byte [rdi + rcx]
    test    r10d, r10d
    jz      .done
    cmp     r10d, r9d
    jne     .reset
    inc     r8d
    jmp     .update
.reset:
    mov     r8d, 1

.update:
    mov     r9d, r10d
    cmp     r8d, eax
    jle     .next
    mov     eax, r8d
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

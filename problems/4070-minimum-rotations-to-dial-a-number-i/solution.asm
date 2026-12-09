; LeetCode 4070. Minimum Rotations to Dial a Number I
; int minRotations(char *s)
; 圆盘上从 a 转到 b 的最少步数是 min(|a-b|, 10-|a-b|)，顺序累加即可。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global minRotations
minRotations:
    xor     r8d, r8d                ; 总步数
    xor     r9d, r9d                ; 当前指针数字
    xor     ecx, ecx
.loop:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .done
    sub     eax, 48
    mov     edx, eax
    sub     edx, r9d
    mov     r10d, edx
    neg     r10d
    cmp     edx, 0
    jge     .pos
    mov     edx, r10d
.pos:
    mov     r10d, 10
    sub     r10d, edx
    cmp     edx, r10d
    jle     .add
    mov     edx, r10d
.add:
    add     r8d, edx
    mov     r9d, eax
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 822. Card Flipping Game
; int flipgame(int* fronts, int* backs, int frontsSize)
;
; 正反相同的数字永远不可能成为答案；其余数字中取最小。

%define MAXV 2001

section .bss
align 4
bad: resd MAXV

section .text
global flipgame
flipgame:
    push    rbx
    lea     rbx, [rel bad]
    xor     eax, eax
    mov     ecx, MAXV
.clr:
    mov     dword [rbx + rax*4], 0
    inc     eax
    cmp     eax, ecx
    jb      .clr

    xor     ecx, ecx
.mark:
    cmp     ecx, edx
    jge     .scan
    movsxd  rax, ecx
    mov     r8d, [rdi + rax*4]
    mov     r9d, [rsi + rax*4]
    cmp     r8d, r9d
    jne     .mnext
    movsxd  r8, r8d
    mov     dword [rbx + r8*4], 1
.mnext:
    inc     ecx
    jmp     .mark

.scan:
    mov     r10d, 0x7fffffff
    xor     ecx, ecx
.sl:
    cmp     ecx, edx
    jge     .done
    movsxd  rax, ecx
    mov     r8d, [rdi + rax*4]
    movsxd  r8, r8d
    cmp     dword [rbx + r8*4], 0
    jne     .b1
    cmp     r8d, r10d
    jge     .b1
    mov     r10d, r8d
.b1:
    mov     r8d, [rsi + rax*4]
    movsxd  r8, r8d
    cmp     dword [rbx + r8*4], 0
    jne     .b2
    cmp     r8d, r10d
    jge     .b2
    mov     r10d, r8d
.b2:
    inc     ecx
    jmp     .sl
.done:
    cmp     r10d, 0x7fffffff
    jne     .out
    xor     r10d, r10d
.out:
    mov     eax, r10d
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
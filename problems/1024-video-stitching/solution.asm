; LeetCode 1024. Video Stitching
; int videoStitching(int** clips, int clipsSize, int* clipsColSize, int time)
;
; 贪心跳跃：每轮在所有起点不超过当前覆盖右端的区间里找最远终点，走不动就无解。

section .text
global videoStitching
videoStitching:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, ecx
    xor     r14d, r14d
    xor     r15d, r15d
.l:
    cmp     r14d, r13d
    jge     .d
    mov     r8d, r14d
    xor     ecx, ecx
.sl:
    cmp     ecx, r12d
    jge     .sld
    movsxd  rax, ecx
    mov     rsi, [rbx + rax*8]
    mov     edx, [rsi]
    cmp     edx, r14d
    jg      .sl2
    mov     edx, [rsi + 4]
    cmp     edx, r8d
    jle     .sl2
    mov     r8d, edx
.sl2:
    inc     ecx
    jmp     .sl
.sld:
    cmp     r8d, r14d
    jle     .bad
    mov     r14d, r8d
    inc     r15d
    jmp     .l
.d:
    mov     eax, r15d
    jmp     .out
.bad:
    mov     eax, -1
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
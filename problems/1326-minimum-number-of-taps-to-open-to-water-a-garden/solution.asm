; LeetCode 1326. Minimum Number of Taps to Open to Water a Garden
; int minTaps(int n, int* ranges, int rangesSize)
;
; 区间覆盖 [0, n]：每次在「左端点已被覆盖」的区间中选择右端点最远的那个。

section .text
global minTaps
minTaps:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi                 ; n
    mov     rbx, rsi
    mov     r13d, edx                 ; 个数

    xor     r14d, r14d                ; 已覆盖到的位置
    xor     r15d, r15d                ; 使用的水龙头数
.lp:
    cmp     r14d, r12d
    jge     .done
    mov     r8d, r14d                 ; 本轮最远覆盖
    xor     ecx, ecx
.sc:
    cmp     ecx, r13d
    jge     .chk
    mov     eax, [rbx + rcx*4]
    mov     edx, ecx
    sub     edx, eax                  ; 左端点
    cmp     edx, r14d
    jg      .nx
    mov     edx, ecx
    add     edx, eax                  ; 右端点
    cmp     edx, r8d
    jle     .nx
    mov     r8d, edx
.nx:
    inc     ecx
    jmp     .sc
.chk:
    cmp     r8d, r14d
    jle     .fail
    mov     r14d, r8d
    inc     r15d
    jmp     .lp
.done:
    mov     eax, r15d
    jmp     .out
.fail:
    mov     eax, -1
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
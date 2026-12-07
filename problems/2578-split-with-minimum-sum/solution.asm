; LeetCode 2578. Split With Minimum Sum
; int splitNum(int num)
; 把数字拆成各位，升序排序后交替分配到两个数中（先放较小的一半），
; 这样高位分到更小的数字，两个数之和最小。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global splitNum
splitNum:
    sub     rsp, 32                 ; 数字缓冲区
    mov     eax, edi
    lea     r8, [rsp]
    xor     ecx, ecx
    mov     r9d, 10
.conv:
    xor     edx, edx
    div     r9d
    mov     byte [r8 + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .conv

    ; 插入排序（升序）
    mov     r10d, 1
.outer:
    cmp     r10d, ecx
    jge     .sorted
    movzx   r11d, byte [r8 + r10]
    mov     edx, r10d
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    movzx   eax, byte [r8 + rdx]
    cmp     eax, r11d
    jle     .place
    mov     byte [r8 + rdx + 1], al
    dec     edx
    jmp     .inner
.place:
    movsxd  rax, edx
    mov     byte [r8 + rax + 1], r11b
    inc     r10d
    jmp     .outer
.sorted:
    xor     eax, eax                ; 第一个数
    xor     r9d, r9d                ; 第二个数
    xor     edx, edx
.acc:
    cmp     edx, ecx
    jge     .done
    movzx   r11d, byte [r8 + rdx]
    test    edx, 1
    jnz     .odd
    imul    eax, eax, 10
    add     eax, r11d
    jmp     .next
.odd:
    imul    r9d, r9d, 10
    add     r9d, r11d
.next:
    inc     edx
    jmp     .acc
.done:
    add     eax, r9d
    add     rsp, 32
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 278. First Bad Version
; int firstBadVersion(int n)
; 二分查找第一个坏版本，lo/hi 放在被调用者保存寄存器里。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

extern isBadVersion

section .text
global firstBadVersion
firstBadVersion:
    push    r12
    push    r13
    sub     rsp, 8
    mov     r12d, 1
    mov     r13d, edi
.loop:
    cmp     r12d, r13d
    jge     .done
    mov     r8d, r13d
    sub     r8d, r12d
    shr     r8d, 1
    add     r8d, r12d
    mov     edi, r8d
    call    isBadVersion wrt ..plt
    test    eax, eax
    jz      .good
    mov     r13d, r8d
    jmp     .loop
.good:
    lea     r12d, [r8 + 1]
    jmp     .loop
.done:
    mov     eax, r12d
    add     rsp, 8
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
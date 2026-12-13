; LeetCode 278. First Bad Version
; int firstBadVersion(int n)
; 二分查找第一个坏版本。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

extern isBadVersion

section .text
global firstBadVersion
firstBadVersion:
    mov     ecx, 1
    mov     edx, edi
.loop:
    cmp     ecx, edx
    jge     .done
    mov     r8d, edx
    sub     r8d, ecx
    shr     r8d, 1
    add     r8d, ecx
    push    r8
    mov     edi, r8d
    call    isBadVersion wrt ..plt
    pop     r8
    test    eax, eax
    jz      .good
    mov     edx, r8d
    jmp     .loop
.good:
    lea     ecx, [r8 + 1]
    jmp     .loop
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
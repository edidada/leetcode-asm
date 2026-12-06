; LeetCode 2125. Number of Laser Beams in a Bank
; int numberOfBeams(char **bank, int bankSize)
; 逐行统计 '1' 的个数；每个非空行与上一个非空行的数量相乘后累加。
;
; System V AMD64 ABI: rdi = bank, esi = bankSize

default rel

section .text
global numberOfBeams
numberOfBeams:
    xor     eax, eax                ; total（64 位累加）
    xor     r8d, r8d                ; previous non-empty row count
    xor     ecx, ecx                ; row index
.outer:
    cmp     ecx, esi
    jge     .done
    mov     r9, qword [rdi + rcx*8] ; row string
    xor     edx, edx                ; count of '1'
.inner:
    mov     r10b, byte [r9]
    test    r10b, r10b
    jz      .row_done
    cmp     r10b, '1'
    jne     .skip
    inc     edx
.skip:
    inc     r9
    jmp     .inner
.row_done:
    test    edx, edx
    jz      .next
    mov     r10d, r8d
    imul    r10, rdx                ; prev * count
    add     rax, r10
    mov     r8d, edx
.next:
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

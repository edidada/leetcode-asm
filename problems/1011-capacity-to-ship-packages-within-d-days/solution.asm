; LeetCode 1011. Capacity To Ship Packages Within D Days
; int shipWithinDays(int* weights, int weightsSize, int days)
;
; 答案单调，二分船载重：下界为最大单件，上界为总重。

section .text
global shipWithinDays
shipWithinDays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    xor     r14d, r14d
    xor     r15d, r15d
    xor     ecx, ecx
.sm:
    cmp     ecx, r12d
    jge     .smd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    add     r15d, eax
    cmp     eax, r14d
    jle     .n
    mov     r14d, eax
.n:
    inc     ecx
    jmp     .sm
.smd:
.bl:
    cmp     r14d, r15d
    jge     .bld
    mov     eax, r14d
    add     eax, r15d
    shr     eax, 1
    mov     ebp, eax
    mov     r8d, 1
    xor     r9d, r9d
    xor     ecx, ecx
.fs:
    cmp     ecx, r12d
    jge     .fsd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    add     r9d, eax
    cmp     r9d, ebp
    jle     .fsn
    inc     r8d
    mov     r9d, eax
.fsn:
    inc     ecx
    jmp     .fs
.fsd:
    cmp     r8d, r13d
    jg      .low
    mov     r15d, ebp
    jmp     .bl
.low:
    lea     r14d, [rbp + 1]
    jmp     .bl
.bld:
    mov     eax, r14d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
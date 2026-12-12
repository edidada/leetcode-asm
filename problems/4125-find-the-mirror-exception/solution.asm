; LeetCode 4125. Find the Mirror Exception
; int findMirrorException(int *nums, int numsSize)
; 对每个数求"反转后忽略前导零"的值，若该值不在数组中（含自身），它就是 Mirror Exception。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

section .text
global findMirrorException
findMirrorException:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    xor     ebx, ebx                ; i
.outer:
    cmp     ebx, r13d
    jge     .none
    movsxd  rax, ebx
    mov     r14d, [r12 + rax*4]     ; 当前值

    ; 反转数字（忽略前导零）
    mov     eax, r14d
    xor     r15d, r15d              ; 反转结果
    mov     ecx, 10
.rev:
    test    eax, eax
    jz      .revdone
    xor     edx, edx
    div     ecx
    imul    r15d, r15d, 10
    add     r15d, edx
    jmp     .rev
.revdone:
    ; 在数组中查找 r15d
    xor     r8d, r8d
.find:
    cmp     r8d, r13d
    jge     .missing
    movsxd  rax, r8d
    cmp     [r12 + rax*4], r15d
    je      .nexti
    inc     r8d
    jmp     .find
.missing:
    mov     eax, r14d
    jmp     .ret
.nexti:
    inc     ebx
    jmp     .outer
.none:
    mov     eax, -1
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 915. Partition Array into Disjoint Intervals
; int partitionDisjoint(int* nums, int numsSize)
;
; 维护左边最大值 maxL 与后缀最小值 sufMin，找第一个 maxL <= sufMin 的分界。

%define MAXN 100000

section .bss
align 4
sufmin: resd MAXN

section .text
global partitionDisjoint
partitionDisjoint:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     rbx, rdi
    mov     r12d, esi

    lea     rdi, [rel sufmin]
    mov     eax, r12d
    dec     eax
    movsxd  rax, eax
    mov     ecx, [rbx + rax*4]
    mov     [rdi + rax*4], ecx
    dec     eax
.suf:
    test    eax, eax
    js      .sufd
    movsxd  rax, eax
    mov     edx, [rbx + rax*4]
    movsxd  r13, eax
    inc     r13d
    mov     r14d, [rdi + r13*4]
    cmp     edx, r14d
    jg      .keep
    mov     r14d, edx
.keep:
    mov     [rdi + rax*4], r14d
    dec     eax
    jmp     .suf
.sufd:
    lea     rdi, [rel sufmin]
    mov     r13d, [rbx]
    mov     ecx, 1
.scan:
    cmp     ecx, r12d
    jge     .out
    movsxd  rax, ecx
    mov     r14d, [rdi + rax*4]
    cmp     r13d, r14d
    jle     .done
    mov     edx, [rbx + rax*4]
    cmp     edx, r13d
    jle     .n
    mov     r13d, edx
.n:
    inc     ecx
    jmp     .scan
.done:
.donei:
    mov     eax, ecx
    jmp     .ret
.out:
    mov     eax, r12d
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
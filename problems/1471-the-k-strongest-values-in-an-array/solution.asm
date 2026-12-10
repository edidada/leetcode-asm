; LeetCode 1471. The k Strongest Values in an Array
; int* getStrongest(int* arr, int arrSize, int k, int* returnSize)
;
; 排序后取中位数，双指针从两端按 |x-med| 从大到小取 k 个；差值相同时取较大值。

section .bss
out71: resd 100005

section .text
extern qsort
cmp71:
    mov     eax, [rdi]
    mov     edx, [rsi]
    cmp     eax, edx
    jl      .lt
    jg      .gt
    xor     eax, eax
    ret
.lt:
    mov     eax, -1
    ret
.gt:
    mov     eax, 1
    ret

global getStrongest
getStrongest:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    mov     [rsp], rcx

    mov     rdi, rbx
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp71]
    call    qsort wrt ..plt

    mov     eax, r12d
    dec     eax
    sar     eax, 1
    movsxd  rax, eax
    mov     ebp, [rbx + rax*4]

    lea     r15, [rel out71]
    xor     r8d, r8d
    mov     r9d, r12d
    dec     r9d
    xor     ecx, ecx
.pl:
    cmp     ecx, r13d
    jge     .pld
    movsxd  rax, r8d
    mov     eax, [rbx + rax*4]
    mov     edx, eax
    sub     edx, ebp
    mov     esi, edx
    sar     esi, 31
    xor     edx, esi
    sub     edx, esi
    movsxd  rax, r9d
    mov     eax, [rbx + rax*4]
    mov     edi, eax
    sub     edi, ebp
    mov     esi, edi
    sar     esi, 31
    xor     edi, esi
    sub     edi, esi
    cmp     edx, edi
    jle     .take_right
    movsxd  rax, r8d
    mov     eax, [rbx + rax*4]
    inc     r8d
    jmp     .put
.take_right:
    movsxd  rax, r9d
    mov     eax, [rbx + rax*4]
    dec     r9d
.put:
    movsxd  rdx, ecx
    mov     [r15 + rdx*4], eax
    inc     ecx
    jmp     .pl
.pld:
    mov     rax, [rsp]
    mov     [rax], r13d
    lea     rax, [rel out71]
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

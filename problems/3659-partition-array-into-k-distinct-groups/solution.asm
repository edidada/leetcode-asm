; LeetCode 3659. Partition Array Into K-Distinct Groups
; bool partitionArray(int *nums, int numsSize, int k)
; 能分组的充要条件：n 能被 k 整除，且任意元素的出现次数不超过组数 n / k。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 4
freq:   resd 100002

section .text
global partitionArray
partitionArray:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k

    test    r14d, r14d
    jle     .false

    mov     eax, r13d
    xor     edx, edx
    div     r14d
    test    edx, edx                ; n % k != 0
    jne     .false
    mov     r8d, eax                ; groups

    lea     rbx, [rel freq]
    xor     ecx, ecx
    xor     r9d, r9d                ; 最大频次
.fill:
    cmp     ecx, r13d
    jge     .check
    movsxd  rax, dword [r12 + rcx*4]
    mov     edx, dword [rbx + rax*4]
    inc     edx
    mov     dword [rbx + rax*4], edx
    cmp     edx, r9d
    jle     .next
    mov     r9d, edx
.next:
    inc     ecx
    jmp     .fill

.check:
    cmp     r9d, r8d
    jg      .clean_false

    xor     ecx, ecx
.clean1:
    cmp     ecx, r13d
    jge     .true
    movsxd  rax, dword [r12 + rcx*4]
    mov     dword [rbx + rax*4], 0
    inc     ecx
    jmp     .clean1

.clean_false:
    xor     ecx, ecx
.clean2:
    cmp     ecx, r13d
    jge     .false
    movsxd  rax, dword [r12 + rcx*4]
    mov     dword [rbx + rax*4], 0
    inc     ecx
    jmp     .clean2

.true:
    mov     eax, 1
    jmp     .ret
.false:
    xor     eax, eax
.ret:
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

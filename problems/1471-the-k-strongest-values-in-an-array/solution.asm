; LeetCode 1471. The k Strongest Values in an Array
; int *getStrongest(int *arr, int arrSize, int k, int *returnSize)
; 先排序得到中心 m = arr[(n-1)/2]，再用双指针从两端比较 |a[i]-m| 取更强的元素：
; 距离相等时取数值较大者（即右端）。
;
; System V AMD64 ABI: rdi = arr, esi = n, edx = k, rcx = returnSize

extern qsort

default rel
%define AMAX 100001

section .bss
align 4
ss_out: resd AMAX

section .text
global getStrongest
getStrongest:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; arr
    mov     r13d, esi               ; n
    mov     r14d, edx               ; k
    mov     r15, rcx                ; returnSize

    mov     rdi, r12
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp_int_asc]
    call    qsort wrt ..plt

    mov     eax, r13d
    dec     eax
    shr     eax, 1
    movsxd  rdx, eax
    mov     r8d, [r12 + rdx*4]      ; 中心值

    xor     r9d, r9d                ; 左指针
    mov     r10d, r13d
    dec     r10d                    ; 右指针
    lea     r11, [rel ss_out]
    xor     ebx, ebx                ; t
.t:
    cmp     ebx, r14d
    jge     .done
    movsxd  rax, r10d
    mov     eax, [r12 + rax*4]
    sub     eax, r8d
    mov     ecx, eax
    neg     ecx
    cmp     eax, 0
    cmovl   eax, ecx
    mov     esi, eax                ; 右端距离
    movsxd  rax, r9d
    mov     edx, [r12 + rax*4]
    sub     edx, r8d
    mov     ecx, edx
    neg     ecx
    cmp     edx, 0
    cmovl   edx, ecx                ; 左端距离
    cmp     esi, edx
    jl      .takeleft
    movsxd  rax, ebx
    movsxd  rcx, r10d
    mov     edx, [r12 + rcx*4]
    mov     [r11 + rax*4], edx
    dec     r10d
    jmp     .tnext
.takeleft:
    movsxd  rax, ebx
    movsxd  rcx, r9d
    mov     edx, [r12 + rcx*4]
    mov     [r11 + rax*4], edx
    inc     r9d
.tnext:
    inc     ebx
    jmp     .t
.done:
    mov     [r15], r14d
    lea     rax, [rel ss_out]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

cmp_int_asc:
    mov     eax, [rdi]
    mov     edx, [rsi]
    cmp     eax, edx
    jl      .less
    jg      .greater
    xor     eax, eax
    ret
.less:
    mov     eax, -1
    ret
.greater:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
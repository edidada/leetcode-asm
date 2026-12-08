; LeetCode 3566. Partition Array into Two Equal Product Subsets
; bool checkEqualPartitions(int *nums, int numsSize, int target)
; 每个数必须分到两个集合之一。递归枚举两种放法，并在乘积超过 target 时
; 剪枝。所有数分配完后检查两个乘积是否都等于 target。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target

default rel

section .text
global checkEqualPartitions
checkEqualPartitions:
    movsxd  r9, edx                 ; 64 位 target
    xor     edx, edx                ; idx = 0
    mov     ecx, 1                  ; 第一个集合的乘积
    mov     r8d, 1                  ; 第二个集合的乘积
    jmp     check_dfs

; bool check_dfs(nums, n, idx, p1, p2, target)
; rdi = nums, esi = n, edx = idx, rcx = p1, r8 = p2, r9 = target
check_dfs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     r15, rcx
    mov     rbx, r8
    mov     qword [rsp], r9

    cmp     r14d, r13d
    jne     .recurse

    xor     eax, eax
    cmp     r15, qword [rsp]
    jne     .ret
    cmp     rbx, qword [rsp]
    jne     .ret
    mov     eax, 1
    jmp     .ret

.recurse:
    movsxd  r10, dword [r12 + r14*4]

    mov     rax, r15
    imul    rax, r10
    cmp     rax, qword [rsp]
    jg      .try_second

    mov     rdi, r12
    mov     esi, r13d
    lea     edx, [r14 + 1]
    mov     rcx, rax
    mov     r8, rbx
    mov     r9, qword [rsp]
    call    check_dfs
    test    eax, eax
    jnz     .ret

.try_second:
    movsxd  r10, dword [r12 + r14*4]
    mov     rax, rbx
    imul    rax, r10
    cmp     rax, qword [rsp]
    jg      .fail

    mov     rdi, r12
    mov     esi, r13d
    lea     edx, [r14 + 1]
    mov     rcx, r15
    mov     r8, rax
    mov     r9, qword [rsp]
    call    check_dfs
    test    eax, eax
    jnz     .ret

.fail:
    xor     eax, eax
.ret:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

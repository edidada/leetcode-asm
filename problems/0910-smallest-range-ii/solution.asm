; LeetCode 910. Smallest Range II
; int smallestRangeII(int* nums, int numsSize, int k)
;
; 排序后枚举分界点 i：前 i+1 个 +k，其余 -k，此时极差为 max(最大-k, nums[i]+k) - min(nums[0]+k, nums[i+1]-k)。

extern qsort

section .text
cmp_int:
    mov     eax, [rdi]
    mov     edx, [rsi]
    sub     eax, edx
    ret

global smallestRangeII
smallestRangeII:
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

    mov     rdi, rbx
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp_int]
    call    qsort wrt ..plt

    ; ans = nums[n-1] - nums[0]
    mov     eax, r12d
    dec     eax
    movsxd  rax, eax
    mov     r14d, [rbx + rax*4]
    mov     eax, [rbx]
    sub     r14d, eax
    mov     r15d, r14d         ; 当前最优

    mov     ebp, 0
.split:
    mov     eax, r12d
    dec     eax
    cmp     ebp, eax
    jge     .done
    ; hi1 = nums[n-1] - k
    mov     eax, r12d
    dec     eax
    movsxd  rax, eax
    mov     ecx, [rbx + rax*4]
    sub     ecx, r13d
    ; hi2 = nums[i] + k
    movsxd  rax, ebp
    mov     edx, [rbx + rax*4]
    add     edx, r13d
    mov     eax, ecx
    cmp     edx, eax
    jle     .hi
    mov     eax, edx
.hi:
    ; lo1 = nums[0] + k
    mov     ecx, [rbx]
    add     ecx, r13d
    ; lo2 = nums[i+1] - k
    lea     edx, [rbp + 1]
    movsxd  rdx, edx
    mov     edx, [rbx + rdx*4]
    sub     edx, r13d
    cmp     ecx, edx
    jle     .lo
    mov     ecx, edx
.lo:
    sub     eax, ecx
    cmp     eax, r15d
    jge     .n
    mov     r15d, eax
.n:
    inc     ebp
    jmp     .split
.done:
    mov     eax, r15d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
; LeetCode 1696. Jump Game VI
; int maxResult(int* nums, int numsSize, int k)
;
; dp[i] = nums[i] + max(dp[j]), j ∈ [i-k, i-1]；这里用 O(n·k) 直接扫描。

section .bss
dp96: resq 100005

section .text
global maxResult
maxResult:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp

    mov     rbx, rdi                 ; nums
    mov     r12d, esi                ; n
    movsxd  r13, edx                ; k
    movsxd  rax, dword [rbx]
    lea     r14, [rel dp96]
    mov     [r14], rax               ; dp[0] = nums[0]
    mov     ecx, 1
.i:
    cmp     ecx, r12d
    jge     .id
    ; 窗口左端
    mov     r15d, ecx
    sub     r15d, r13d               ; i-k
    test    r15d, r15d
    jns     .lo
    xor     r15d, r15d
.lo:
    ; 求窗口内最大值
    mov     rbp, -0x7fffffffffffffff
    mov     edx, r15d
.j:
    cmp     edx, ecx
    jge     .jd
    movsxd  rax, edx
    mov     rax, [r14 + rax*8]
    cmp     rax, rbp
    jle     .jn
    mov     rbp, rax
.jn:
    inc     edx
    jmp     .j
.jd:
    movsxd  rax, ecx
    movsxd  rdx, dword [rbx + rax*4]
    add     rbp, rdx
    mov     [r14 + rax*8], rbp
    inc     ecx
    jmp     .i
.id:
    mov     eax, r12d
    dec     eax
    cdqe
    mov     rax, [r14 + rax*8]
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

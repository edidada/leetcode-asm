; LeetCode 1186. Maximum Subarray Sum with One Deletion
; int maximumSum(int* arr, int n)
;
; a = 还没用过删除机会、以当前位置结尾的最大和（普通 Kadane）；
; b = 已经删掉过一个元素、以当前位置结尾的最大和。
; 转移：a' = max(a + x, x)，b' = max(b + x, a)，答案取所有 a、b 的最大值。

section .text
global maximumSum
maximumSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, -1000000000000000
    mov     r14, -1000000000000000
    mov     r15, -1000000000000000
    xor     ebp, ebp
.loop:
    cmp     ebp, r12d
    jge     .done
    movsxd  rax, ebp
    movsxd  rcx, dword [rbx + rax*4]

    ; 新 b
    mov     r8, r14
    add     r8, rcx
    mov     r9, r13
    cmp     r9, r8
    jle     .b2
    mov     r8, r9
.b2:
    ; 新 a
    mov     r10, r13
    add     r10, rcx
    cmp     rcx, r10
    jle     .a2
    mov     r10, rcx
.a2:
    mov     r14, r8
    mov     r13, r10
    cmp     r13, r15
    jle     .n1
    mov     r15, r13
.n1:
    cmp     r14, r15
    jle     .n2
    mov     r15, r14
.n2:
    inc     ebp
    jmp     .loop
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
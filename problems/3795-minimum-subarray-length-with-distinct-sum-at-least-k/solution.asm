; LeetCode 3795. Minimum Subarray Length With Distinct Sum At Least K
; int minLength(int *nums, int numsSize, int k)
; 滑动窗口维护「窗口内不同值之和」，一旦 >= k 就尝试收缩左端并更新最短长度。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .bss
align 4
sw_cnt:     resd 100002

section .text
global minLength
minLength:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    movsxd  r14, edx                ; k
    lea     r15, [rel sw_cnt]
    xor     eax, eax
.clr:
    cmp     eax, 100002
    jge     .go
    mov     dword [r15 + rax*4], 0
    inc     eax
    jmp     .clr

.go:
    xor     r10d, r10d              ; 不同值之和
    xor     ebx, ebx                ; 左端
    mov     r9d, 0x7fffffff         ; 答案
    xor     ecx, ecx                ; 右端
.expand:
    cmp     ecx, r13d
    jge     .fin
    movsxd  rax, dword [r12 + rcx*4]
    inc     dword [r15 + rax*4]
    cmp     dword [r15 + rax*4], 1
    jne     .no_add
    add     r10, rax
.no_add:
    ; 收缩
.shrink:
    cmp     r10, r14
    jl      .next
    mov     eax, ecx
    sub     eax, ebx
    inc     eax
    cmp     eax, r9d
    jge     .drop
    mov     r9d, eax
.drop:
    movsxd  rax, dword [r12 + rbx*4]
    dec     dword [r15 + rax*4]
    cmp     dword [r15 + rax*4], 0
    jne     .drop_done
    sub     r10, rax
.drop_done:
    inc     ebx
    jmp     .shrink
.next:
    inc     ecx
    jmp     .expand
.fin:
    cmp     r9d, 0x7fffffff
    jne     .ret
    mov     eax, -1
    jmp     .out
.ret:
    mov     eax, r9d
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
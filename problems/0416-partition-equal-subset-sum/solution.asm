; LeetCode 416. Partition Equal Subset Sum
; bool canPartition(int *nums, int numsSize)
;
; 总和为奇数直接失败；否则做 0/1 背包，判断能否凑出 sum/2（一维数组倒序更新）。

default rel

section .bss
align 1
dp416: resb 10005

section .text

global canPartition
canPartition:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    xor     ebp, ebp
    xor     ecx, ecx
.sum:
    cmp     ecx, r13d
    jge     .sum_done
    movsxd  rax, ecx
    movsxd  rdx, dword [r12 + rax*4]
    add     rbp, rdx
    inc     ecx
    jmp     .sum
.sum_done:
    test    bpl, 1
    jz      .even
    xor     eax, eax
    jmp     .ret
.even:
    mov     r14, rbp
    shr     r14, 1
    lea     rbx, [rel dp416]
    mov     eax, r14d
    inc     eax
    xor     ecx, ecx
.z:
    cmp     ecx, eax
    jge     .z_done
    mov     byte [rbx + rcx], 0
    inc     ecx
    jmp     .z
.z_done:
    mov     byte [rbx], 1
    xor     r15d, r15d
.item:
    cmp     r15d, r13d
    jge     .item_done
    movsxd  rax, r15d
    movsxd  r8, dword [r12 + rax*4]
    mov     r9, r14
.cap:
    cmp     r9, r8
    jl      .cap_done
    mov     rax, r9
    sub     rax, r8
    cmp     byte [rbx + rax], 0
    je      .cap_next
    mov     byte [rbx + r9], 1
.cap_next:
    dec     r9
    jmp     .cap
.cap_done:
    inc     r15d
    jmp     .item
.item_done:
    movzx   eax, byte [rbx + r14]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
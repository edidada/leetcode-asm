; LeetCode 3265. Count Almost Equal Pairs I
; int countPairs(int *nums, int numsSize)
; 枚举所有数对，把两个数补零到相同长度（10 位）后逐位比较：
; 不同位数为 0，或恰为 2 且两个不同位上的数字交叉相等（交换一次即可相等）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global countPairs
countPairs:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbp, rsp
    sub     rsp, 64                 ; bufA [rbp-64..-49], bufB [rbp-48..-33]

    xor     r10d, r10d              ; ans = 0
    xor     r8d, r8d                ; i = 0

.outer:
    lea     eax, [r8 + 1]
    cmp     eax, esi
    jge     .done
    mov     r11d, eax               ; j = i + 1

.inner:
    cmp     r11d, esi
    jge     .next_i

    ; 清空两个 16 字节数字缓冲区（高位补 0）
    xor     eax, eax
    mov     qword [rbp - 64], rax
    mov     qword [rbp - 56], rax
    mov     qword [rbp - 48], rax
    mov     qword [rbp - 40], rax

    ; nums[i] 的数字写入 bufA（低位在前）
    mov     eax, dword [rdi + r8*4]
    xor     ecx, ecx
    mov     r9d, 10
.ex_a:
    xor     edx, edx
    div     r9d
    mov     byte [rbp - 64 + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .ex_a

    ; nums[j] 的数字写入 bufB
    mov     eax, dword [rdi + r11*4]
    xor     ecx, ecx
.ex_b:
    xor     edx, edx
    div     r9d
    mov     byte [rbp - 48 + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .ex_b

    ; 固定比较 10 位
    xor     r13d, r13d              ; k
    xor     r14d, r14d              ; 不同位数
    xor     r15d, r15d              ; 第一个不同位
.cmp:
    cmp     r13d, 10
    jge     .cmp_done
    mov     al, byte [rbp - 64 + r13]
    mov     dl, byte [rbp - 48 + r13]
    cmp     al, dl
    je      .cmp_next
    inc     r14d
    cmp     r14d, 1
    jne     .second
    mov     r15d, r13d
    jmp     .cmp_next
.second:
    cmp     r14d, 2
    jne     .next_j                 ; 3 位以上不同，一次交换不可能
    mov     al, byte [rbp - 64 + r15]
    cmp     al, byte [rbp - 48 + r13]
    jne     .next_j
    mov     al, byte [rbp - 48 + r15]
    cmp     al, byte [rbp - 64 + r13]
    jne     .next_j
.cmp_next:
    inc     r13d
    jmp     .cmp
.cmp_done:
    test    r14d, r14d
    je      .ok
    cmp     r14d, 2
    jne     .next_j
.ok:
    inc     r10d
.next_j:
    inc     r11d
    jmp     .inner
.next_i:
    inc     r8d
    jmp     .outer
.done:
    mov     eax, r10d
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

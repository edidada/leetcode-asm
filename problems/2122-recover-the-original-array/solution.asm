; LeetCode 2122. Recover the Original Array
; int *recoverArray(int *nums, int numsSize, int *returnSize)
; 排序后枚举 2k = nums[i] - nums[0]（必须为正偶数）。固定 k 后，
; 用队列从小到大贪心配对 x 与 x + 2k，原数组元素为 x + k。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
recover_queue:
    resd 100005
recover_ans:
    resd 100005

section .text
global recoverArray
recoverArray:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; nums
    mov     r13d, esi               ; n
    mov     rbx, rdx                ; returnSize

    ; 插入排序（n <= 1000）
    mov     ecx, 1
.sort_outer:
    cmp     ecx, r13d
    jge     .sorted
    mov     eax, dword [r12 + rcx*4]  ; key
    mov     edx, ecx
    dec     edx                       ; j
.sort_inner:
    test    edx, edx
    js      .insert
    cmp     dword [r12 + rdx*4], eax
    jle     .insert
    mov     esi, dword [r12 + rdx*4]
    mov     dword [r12 + rdx*4 + 4], esi
    dec     edx
    jmp     .sort_inner
.insert:
    inc     edx
    mov     dword [r12 + rdx*4], eax
    inc     ecx
    jmp     .sort_outer
.sorted:

    lea     rbp, [rel recover_queue]
    lea     r14, [rel recover_ans]
    mov     r15d, r13d
    sar     r15d, 1                 ; m = n / 2

    mov     r10d, 1                 ; candidate index
.cand_loop:
    cmp     r10d, r13d
    jge     .fail
    mov     eax, dword [r12 + r10*4]
    sub     eax, dword [r12]        ; diff = 2k
    jle     .cand_next
    test    al, 1
    jnz     .cand_next

    xor     ecx, ecx                ; queue head
    xor     edx, edx                ; queue tail
    xor     esi, esi                ; pair count / answer count
    xor     edi, edi                ; index
.try_loop:
    cmp     edi, r13d
    jge     .try_end
    mov     r8d, dword [r12 + rdi*4]  ; v
    cmp     ecx, edx
    jge     .push
    mov     r9d, dword [rbp + rcx*4]  ; lower
    add     r9d, eax                  ; lower + 2k
    cmp     r9d, r8d
    je      .pair
    jl      .cand_next                ; 最小待配对值已无法匹配
.push:
    mov     dword [rbp + rdx*4], r8d
    inc     edx
    jmp     .try_next
.pair:
    mov     r9d, dword [rbp + rcx*4]
    mov     r11d, eax
    sar     r11d, 1
    add     r9d, r11d                 ; x + k
    mov     dword [r14 + rsi*4], r9d
    inc     esi
    inc     ecx
    jmp     .try_next
.try_next:
    inc     edi
    jmp     .try_loop
.try_end:
    cmp     ecx, edx
    jne     .cand_next
    cmp     esi, r15d
    jne     .cand_next
    mov     dword [rbx], esi
    mov     rax, r14
    jmp     .ret
.cand_next:
    inc     r10d
    jmp     .cand_loop

.fail:
    mov     dword [rbx], 0
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

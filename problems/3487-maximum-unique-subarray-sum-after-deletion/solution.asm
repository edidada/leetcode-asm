; LeetCode 3487. Maximum Unique Subarray Sum After Deletion
; int maxSum(int *nums, int numsSize)
; 删除任意元素后，可保留所有正数并去重，和最大；若没有正数则保留最大元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 1
mu_seen:
    resb 201

section .text
global maxSum
maxSum:
    lea     r8, [rel mu_seen]
    xor     ecx, ecx
.clear_seen:
    cmp     ecx, 201
    jge     .clear_done
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .clear_seen

.clear_done:
    mov     eax, 0x80000000         ; max = INT_MIN
    xor     edx, edx                ; sum = 0
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  r9, ecx
    mov     r10d, dword [rdi + r9*4]
    cmp     r10d, eax
    jle     .no_max
    mov     eax, r10d
.no_max:
    test    r10d, r10d
    jle     .next
    cmp     r10d, 100
    jg      .next
    cmp     byte [r8 + r10], 0
    jne     .next
    mov     byte [r8 + r10], 1
    add     edx, r10d
.next:
    inc     ecx
    jmp     .loop

.done:
    test    edx, edx
    jg      .ret_sum
    ret                             ; eax = 最大元素
.ret_sum:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

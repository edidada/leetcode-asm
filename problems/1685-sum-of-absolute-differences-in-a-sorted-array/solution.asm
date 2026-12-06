; LeetCode 1685. Sum of Absolute Differences in a Sorted Array
; int *getSumAbsoluteDifferences(int *nums, int numsSize, int *returnSize)
; 对每个 i，利用前缀和把绝对值和拆成左右两部分：
;   left  = nums[i] * i - prefix
;   right = (total - prefix - nums[i]) - nums[i] * (n - 1 - i)
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
abs_diff_buf:
    resd 100000

section .text
global getSumAbsoluteDifferences
getSumAbsoluteDifferences:
    push    rbx
    push    r12
    push    r13

    lea     r8, [rel abs_diff_buf]
    mov     dword [rdx], esi        ; returnSize = n

    ; 总和
    xor     r12, r12
    xor     ecx, ecx
.total:
    cmp     ecx, esi
    jge     .total_done
    movsxd  rax, dword [rdi + rcx*4]
    add     r12, rax
    inc     ecx
    jmp     .total

.total_done:
    xor     r9, r9                  ; prefix
    xor     ecx, ecx                ; i

.loop:
    cmp     ecx, esi
    jge     .done

    movsxd  r13, dword [rdi + rcx*4] ; nums[i]

    ; 左侧贡献：nums[i] * i - prefix
    mov     r11, r13
    imul    r11, rcx
    sub     r11, r9

    ; 右侧元素和：total - prefix - nums[i]
    mov     rax, r12
    sub     rax, r9
    sub     rax, r13

    ; 右侧贡献：sumRight - nums[i] * (n - 1 - i)
    mov     ebx, esi
    dec     ebx
    sub     ebx, ecx                ; n - 1 - i
    imul    rbx, r13
    sub     rax, rbx

    add     r11, rax
    mov     dword [r8 + rcx*4], r11d

    add     r9, r13                 ; prefix += nums[i]
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r8
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

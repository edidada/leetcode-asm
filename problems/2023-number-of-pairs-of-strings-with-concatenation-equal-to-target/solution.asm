; LeetCode 2023. Number of Pairs of Strings With Concatenation Equal to Target
; int numOfPairs(char **nums, int numsSize, char *target)
; 枚举所有有序数对 (i, j)，i != j，检查 nums[i] + nums[j] 是否等于 target。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = target

default rel

section .text
global numOfPairs
numOfPairs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n
    mov     r13, rdx                ; target
    xor     r14d, r14d
.target_len:
    cmp     byte [r13 + r14], 0
    je      .target_len_done
    inc     r14d
    jmp     .target_len
.target_len_done:
    xor     r15d, r15d              ; answer
    xor     r8d, r8d                ; i

.outer:
    cmp     r8d, r12d
    jge     .done
    mov     rdi, qword [rbx + r8*8] ; a
    xor     ecx, ecx
.len_a:
    cmp     byte [rdi + rcx], 0
    je      .len_a_done
    inc     ecx
    jmp     .len_a
.len_a_done:
    xor     r9d, r9d                ; j

.inner:
    cmp     r9d, r12d
    jge     .next_i
    cmp     r9d, r8d
    je      .next_j
    mov     rsi, qword [rbx + r9*8] ; b
    xor     r10d, r10d
.len_b:
    cmp     byte [rsi + r10], 0
    je      .len_b_done
    inc     r10d
    jmp     .len_b
.len_b_done:
    mov     eax, ecx
    add     eax, r10d
    cmp     eax, r14d
    jne     .next_j

    xor     r11d, r11d
.cmp_a:
    cmp     r11d, ecx
    jge     .cmp_b_start
    mov     al, byte [rdi + r11]
    cmp     al, byte [r13 + r11]
    jne     .next_j
    inc     r11d
    jmp     .cmp_a

.cmp_b_start:
    lea     rdx, [r13 + rcx]
    xor     r11d, r11d
.cmp_b:
    cmp     r11d, r10d
    jge     .match
    mov     al, byte [rsi + r11]
    cmp     al, byte [rdx + r11]
    jne     .next_j
    inc     r11d
    jmp     .cmp_b
.match:
    inc     r15d

.next_j:
    inc     r9d
    jmp     .inner
.next_i:
    inc     r8d
    jmp     .outer
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

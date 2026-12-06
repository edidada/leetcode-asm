; LeetCode 2226. Maximum Candies Allocated to K Children
; int maximumCandies(int *candies, int candiesSize, long long k)
; 答案具有单调性：若每个孩子能拿 m 颗，则更小的 m 也一定可以。二分 m，
; 用 sum(candies[i] / m) 判断能否满足 k 个孩子。
;
; System V AMD64 ABI: rdi = candies, esi = candiesSize, rdx = k

default rel

section .text
global maximumCandies
maximumCandies:
    push    rbx
    push    rbp
    mov     rbp, rdx                ; k

    ; 单堆最大值
    xor     r8d, r8d
    xor     ecx, ecx
.max:
    cmp     ecx, esi
    jge     .max_done
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r8d
    cmovg   r8d, eax
    inc     ecx
    jmp     .max
.max_done:

    ; 每人 1 颗是否够
    xor     r9d, r9d
    xor     ecx, ecx
.cnt_one:
    cmp     ecx, esi
    jge     .cnt_one_done
    movsxd  rax, dword [rdi + rcx*4]
    add     r9, rax
    inc     ecx
    jmp     .cnt_one
.cnt_one_done:
    cmp     r9, rbp
    jb      .zero

    mov     r10d, 1                 ; lo
    mov     r11d, r8d               ; hi
    xor     ebx, ebx                ; ans = 0

.bs:
    cmp     r10d, r11d
    jg      .bs_done
    mov     ecx, r10d
    add     ecx, r11d
    shr     ecx, 1                  ; mid
    xor     r9d, r9d
    xor     r8d, r8d
.count:
    cmp     r8d, esi
    jge     .count_done
    mov     eax, dword [rdi + r8*4]
    xor     edx, edx
    div     ecx
    add     r9, rax
    inc     r8d
    jmp     .count
.count_done:
    cmp     r9, rbp
    jb      .lower
    mov     ebx, ecx
    lea     r10d, [rcx + 1]
    jmp     .bs
.lower:
    lea     r11d, [rcx - 1]
    jmp     .bs

.bs_done:
    mov     eax, ebx
    pop     rbp
    pop     rbx
    ret

.zero:
    xor     eax, eax
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

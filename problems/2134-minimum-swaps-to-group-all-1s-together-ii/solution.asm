; LeetCode 2134. Minimum Swaps to Group All 1's Together II
; int minSwaps(int *nums, int numsSize)
; 统计 1 的总数 k，在环形数组上用长度为 k 的滑动窗口找最少的 0。

default rel

section .text
global minSwaps
minSwaps:
    xor     ecx, ecx                ; i
    xor     r8d, r8d                ; 1 的总数

.count:
    cmp     ecx, esi
    jge     .count_done
    add     r8d, dword [rdi + rcx*4]
    inc     ecx
    jmp     .count

.count_done:
    test    r8d, r8d
    jz      .zero

    ; 初始窗口 [0, k)
    xor     ecx, ecx
    xor     r9d, r9d                ; 窗口内 0 的个数
.init:
    cmp     ecx, r8d
    jge     .init_done
    mov     eax, dword [rdi + rcx*4]
    xor     eax, 1                  ; 1 -> 0, 0 -> 1
    add     r9d, eax
    inc     ecx
    jmp     .init

.init_done:
    mov     r10d, r9d               ; best
    xor     ecx, ecx                ; 窗口起点 s

.slide:
    inc     ecx
    cmp     ecx, esi
    jge     .done

    ; 移出 nums[s - 1]
    lea     edx, [rcx - 1]
    mov     eax, dword [rdi + rdx*4]
    xor     eax, 1
    sub     r9d, eax

    ; 加入 nums[(s + k - 1) % n]
    lea     edx, [rcx + r8 - 1]
    cmp     edx, esi
    jl      .no_mod
    sub     edx, esi
.no_mod:
    mov     eax, dword [rdi + rdx*4]
    xor     eax, 1
    add     r9d, eax

    cmp     r9d, r10d
    cmovl   r10d, r9d
    jmp     .slide

.done:
    mov     eax, r10d
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

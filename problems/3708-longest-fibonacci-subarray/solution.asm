; LeetCode 3708. Longest Fibonacci Subarray
; int longestSubarray(int *nums, int numsSize)
; 扫描时维护以当前位置结尾的最长斐波那契子数组长度：满足 a[i] = a[i-1] + a[i-2] 就加一，否则重置为 2。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global longestSubarray
longestSubarray:
    cmp     esi, 3
    jge     .go
    mov     eax, esi
    ret
.go:
    mov     r8d, 2                  ; 以当前元素结尾的长度
    mov     r9d, 2                  ; 答案
    mov     ecx, 2
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [rdi + rcx*4]
    movsxd  rdx, dword [rdi + rcx*4 - 4]
    movsxd  r10, dword [rdi + rcx*4 - 8]
    add     rdx, r10
    cmp     rax, rdx
    jne     .reset
    inc     r8d
    jmp     .upd
.reset:
    mov     r8d, 2
.upd:
    cmp     r8d, r9d
    jle     .next
    mov     r9d, r8d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

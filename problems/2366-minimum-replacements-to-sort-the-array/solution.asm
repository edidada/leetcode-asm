; LeetCode 2366. Minimum Replacements to Sort the Array
; long long minimumReplacement(int *nums, int numsSize)
; 从右向左贪心。维护右侧已经处理好的上界 limit（初始为最后一个元素）。
; 若 nums[i] <= limit，无需拆分；否则把它尽量均匀地分成 p = ceil(v / limit) 份，
; 需要 p - 1 次替换，拆分后最左边的份为 v / p，作为新的 limit。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global minimumReplacement
minimumReplacement:
    mov     r11d, esi               ; n
    test    r11d, r11d
    jle     .zero
    movsxd  r8, dword [rdi + r11*4 - 4] ; limit = last element
    xor     r9d, r9d                ; operations
    lea     ecx, [r11 - 2]          ; i = n - 2
.loop:
    cmp     ecx, 0
    jl      .done
    movsxd  rax, dword [rdi + rcx*4] ; value
    cmp     rax, r8
    jle     .no_split
    lea     r10, [rax + r8 - 1]
    mov     rax, r10
    xor     edx, edx
    div     r8                      ; rax = ceil(value / limit) = parts
    mov     r10, rax
    add     r9, r10
    dec     r9                      ; operations += parts - 1
    movsxd  rax, dword [rdi + rcx*4]
    xor     edx, edx
    div     r10                     ; new limit = value / parts
    mov     r8, rax
    jmp     .next
.no_split:
    mov     r8, rax                 ; limit = value
.next:
    dec     ecx
    jmp     .loop
.done:
    mov     rax, r9
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

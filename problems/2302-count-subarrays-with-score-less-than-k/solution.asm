; LeetCode 2302. Count Subarrays With Score Less Than K
; long long countSubarrays(int *nums, int numsSize, long long k)
; 数组元素都是正数，因此固定右端点时，区间和随左端点右移而减小，
; 可以使用滑动窗口。
; 对每个 right，把 nums[right] 加入窗口；当
;   sum * (right - left + 1) >= k
; 时不断移出左端点。之后以 right 结尾的合法子数组数量为
;   right - left + 1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = k，返回值 rax

default rel

section .text
global countSubarrays
countSubarrays:
    xor     r8, r8                      ; window sum
    xor     r9d, r9d                    ; left
    xor     r10, r10                    ; answer
    xor     ecx, ecx                    ; right
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [rdi + rcx*4]
    add     r8, rax

.shrink:
    cmp     r9d, ecx
    jg      .add_count                  ; 空窗口，分数为 0
    lea     eax, [rcx + 1]
    sub     eax, r9d                    ; length
    movsxd  rax, eax
    mov     r11, r8
    imul    r11, rax                    ; score = sum * length
    cmp     r11, rdx
    jl      .add_count
    movsxd  rax, dword [rdi + r9*4]
    sub     r8, rax
    inc     r9d
    jmp     .shrink

.add_count:
    lea     eax, [rcx + 1]
    sub     eax, r9d
    movsxd  rax, eax
    add     r10, rax
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r10
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 3349. Adjacent Increasing Subarrays Detection I
; bool hasIncreasingSubarrays(int *nums, int numsSize, int k)
; 扫描数组维护当前严格递增段的长度 increasing 和上一段长度 prev。
; 若 increasing >= 2k，或相邻两段长度都 >= k，则存在两个相邻的长度 k
; 严格递增子数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

default rel

section .text
global hasIncreasingSubarrays
hasIncreasingSubarrays:
    mov     r11d, edx               ; k
    cmp     esi, 2
    jl      .false
    mov     eax, 1                  ; increasing
    xor     ecx, ecx                ; prev
    mov     edx, 1                  ; i

.loop:
    cmp     edx, esi
    jge     .false
    mov     r8d, dword [rdi + rdx*4 - 4]
    mov     r9d, dword [rdi + rdx*4]
    cmp     r9d, r8d
    jle     .break_run
    inc     eax
    jmp     .check

.break_run:
    mov     ecx, eax                ; prev = 旧段长度
    mov     eax, 1                  ; 新段长度

.check:
    mov     r10d, eax
    shr     r10d, 1
    cmp     r10d, r11d
    jge     .true

    cmp     ecx, r11d
    jl      .next
    cmp     eax, r11d
    jl      .next
    jmp     .true

.next:
    inc     edx
    jmp     .loop

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

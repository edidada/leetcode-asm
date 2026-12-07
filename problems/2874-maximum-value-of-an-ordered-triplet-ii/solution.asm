; LeetCode 2874. Maximum Value of an Ordered Triplet II
; long long maximumTripletValueII(int *nums, int numsSize)
; 维护前缀最大值 max_i 和历史最大差值 max_i - nums[j]，
; 枚举 k 时用 max_diff * nums[k] 更新答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

default rel

section .text
global maximumTripletValueII
maximumTripletValueII:
    movsxd  r8, dword [rdi]         ; 前缀最大值
    xor     r9d, r9d                ; 历史最大差值
    xor     eax, eax                ; 答案
    mov     ecx, 1                  ; j

.loop:
    lea     edx, [rsi - 1]
    cmp     ecx, edx
    jge     .done

    movsxd  r10, dword [rdi + rcx*4]
    mov     r11, r8
    sub     r11, r10                ; max_i - nums[j]
    cmp     r11, r9
    jle     .no_diff
    mov     r9, r11
.no_diff:
    movsxd  r10, dword [rdi + rcx*4 + 4] ; nums[j+1]
    mov     r11, r9
    imul    r11, r10
    cmp     r11, rax
    jle     .no_ans
    mov     rax, r11
.no_ans:
    movsxd  r10, dword [rdi + rcx*4]
    cmp     r10, r8
    jle     .next
    mov     r8, r10
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

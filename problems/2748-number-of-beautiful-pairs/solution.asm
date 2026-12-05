; LeetCode 2748. Number of Beautiful Pairs
; int countBeautifulPairs(int *nums, int numsSize)
; 枚举 i < j，取 nums[i] 的首位数字与 nums[j] 的末位数字，
; 若二者最大公约数为 1 则计数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global countBeautifulPairs
countBeautifulPairs:
    xor     r11d, r11d              ; 答案
    xor     ecx, ecx                ; i

.outer:
    cmp     ecx, esi
    jge     .done

    mov     r8d, dword [rdi + rcx*4]
.first:
    cmp     r8d, 10
    jl      .have_first
    xor     edx, edx
    mov     eax, r8d
    mov     r9d, 10
    div     r9d
    mov     r8d, eax                ; 去掉最低位
    jmp     .first

.have_first:
    mov     r10d, ecx
    inc     r10d                    ; j = i + 1

.inner:
    cmp     r10d, esi
    jge     .next_i

    mov     eax, dword [rdi + r10*4]
    xor     edx, edx
    mov     r9d, 10
    div     r9d                     ; edx = nums[j] 的末位
    mov     eax, r8d                ; a = 首位
    mov     r9d, edx                ; b = 末位

.gcd:
    test    r9d, r9d
    jz      .gcd_done
    xor     edx, edx
    div     r9d                     ; edx = a % b
    mov     eax, r9d
    mov     r9d, edx
    jmp     .gcd

.gcd_done:
    cmp     eax, 1
    jne     .skip
    inc     r11d
.skip:
    inc     r10d
    jmp     .inner

.next_i:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

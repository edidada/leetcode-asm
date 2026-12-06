; LeetCode 1524. Number of Sub-arrays With Odd Sum
; int numOfSubarrays(int *arr, int arrSize)
; 维护前缀和的奇偶性：当前前缀为奇数时，与之前偶数前缀组成奇数和的子数组；
; 反之与之前奇数前缀配对。最后对 1e9+7 取模。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize

default rel

section .text
global numOfSubarrays
numOfSubarrays:
    mov     r8, 1                   ; 偶数前缀个数（含空前缀）
    xor     r9, r9                  ; 奇数前缀个数
    xor     r10d, r10d              ; 当前前缀奇偶性
    xor     rax, rax                ; 答案（64 位）
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .finish
    mov     edx, dword [rdi + rcx*4]
    and     edx, 1
    xor     r10d, edx
    test    r10d, r10d
    jz      .even
    add     rax, r8
    inc     r9
    jmp     .next
.even:
    add     rax, r9
    inc     r8
.next:
    inc     ecx
    jmp     .loop

.finish:
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

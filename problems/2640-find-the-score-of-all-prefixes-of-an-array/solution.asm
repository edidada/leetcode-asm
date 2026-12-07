; LeetCode 2640. Find the Score of All Prefixes of an Array
; long long *findPrefixScore(int *nums, int numsSize, int *returnSize)
; 维护前缀最大值 mx，score[i] = score[i-1] + nums[i] + mx。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 8
fp_res: resq 100001

section .text
global findPrefixScore
findPrefixScore:
    mov     dword [rdx], esi
    lea     rax, [rel fp_res]
    test    esi, esi
    jle     .done

    xor     ecx, ecx
    mov     r8d, dword [rdi]        ; mx
    xor     r9d, r9d                ; 累计得分（64 位）

.loop:
    mov     r10d, dword [rdi + rcx*4]
    cmp     r10d, r8d
    jle     .no_max
    mov     r8d, r10d
.no_max:
    movsxd  r11, r10d
    movsxd  rdx, r8d
    add     r11, rdx
    add     r9, r11
    mov     qword [rax + rcx*8], r9
    inc     ecx
    cmp     ecx, esi
    jl      .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

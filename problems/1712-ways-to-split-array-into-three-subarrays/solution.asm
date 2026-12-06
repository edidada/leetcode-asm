; LeetCode 1712. Ways to Split Array Into Three Subarrays
; int waysToSplit(int *nums, int numsSize)
; 前缀和 + 双指针：对每个第一段结尾 i，维护合法的第二段结尾区间 [l, r)。
; 条件为 prefix[i] <= prefix[j]-prefix[i] 且
; prefix[j]-prefix[i] <= total-prefix[j]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 8
ws_prefix:
    resq 100005

section .text
global waysToSplit
waysToSplit:
    push    rbx
    push    r12
    push    r13

    mov     r12d, esi               ; n
    lea     r8, [rel ws_prefix]
    mov     qword [r8], 0
    xor     r9d, r9d                ; 前缀和
    xor     ecx, ecx
.prefix:
    cmp     ecx, r12d
    jge     .prefix_done
    movsxd  rax, dword [rdi + rcx*4]
    add     r9, rax
    mov     [r8 + rcx*8 + 8], r9
    inc     ecx
    jmp     .prefix

.prefix_done:
    xor     r13d, r13d              ; 答案
    mov     r10d, 1                 ; p：第一段结束位置（前缀下标）
    mov     r11d, 2                 ; l
    mov     ebx, 2                  ; r
.loop:
    mov     eax, r12d
    sub     eax, 2                  ; p <= n-2
    cmp     r10d, eax
    jg      .done

    mov     rsi, [r8 + r10*8]       ; left = prefix[p]

    ; l 至少为 p+1
    lea     ecx, [r10 + 1]
    cmp     r11d, ecx
    jge     .l_ok
    mov     r11d, ecx
.l_ok:
    ; 找到第一个 prefix[l] >= 2*left
    lea     rdx, [rsi + rsi]
.lower:
    mov     eax, r12d
    dec     eax                     ; q <= n-1
    cmp     r11d, eax
    jg      .lower_done
    mov     rcx, [r8 + r11*8]
    cmp     rcx, rdx
    jge     .lower_done
    inc     r11d
    jmp     .lower
.lower_done:

    ; r 至少为 l
    cmp     ebx, r11d
    jge     .r_ok
    mov     ebx, r11d
.r_ok:
    ; 找到第一个 2*prefix[r] > total+left
    mov     rcx, r9
    add     rcx, rsi
.upper:
    mov     eax, r12d
    dec     eax                     ; q <= n-1
    cmp     ebx, eax
    jg      .upper_done
    mov     rax, [r8 + rbx*8]
    lea     rax, [rax + rax]
    cmp     rax, rcx
    jg      .upper_done
    inc     ebx
    jmp     .upper
.upper_done:
    mov     eax, ebx
    sub     eax, r11d
    add     r13, rax

    inc     r10d
    jmp     .loop

.done:
    mov     rax, r13
    mov     rcx, 1000000007
    xor     edx, edx
    div     rcx
    mov     eax, edx

    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

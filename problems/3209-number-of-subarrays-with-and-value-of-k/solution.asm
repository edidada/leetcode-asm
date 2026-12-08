; LeetCode 3209. Number of Subarrays With AND Value of K
; long long countSubarrays(int *nums, int numsSize, int k)
; 对每个右端点，维护以它为结尾的所有子数组的不同 AND 值及出现次数。
; 不同 AND 值最多约 30 个，逐元素与 x 做 AND 后合并相邻相同值即可。

default rel

section .bss
align 8
sa_val:
    resd 64
sa_cnt:
    resd 64
sb_val:
    resd 64
sb_cnt:
    resd 64

section .text
global countSubarrays
countSubarrays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     ebp, esi                ; n
    mov     r12d, edx               ; k
    test    ebp, ebp
    jle     .zero

    lea     rdi, [rel sa_val]
    mov     ecx, 64
    xor     eax, eax
    rep stosd
    lea     rdi, [rel sa_cnt]
    mov     ecx, 64
    xor     eax, eax
    rep stosd
    lea     rdi, [rel sb_val]
    mov     ecx, 64
    xor     eax, eax
    rep stosd
    lea     rdi, [rel sb_cnt]
    mov     ecx, 64
    xor     eax, eax
    rep stosd

    lea     r13, [rel sa_val]
    lea     r14, [rel sa_cnt]
    lea     r8, [rel sb_val]
    lea     r9, [rel sb_cnt]
    xor     esi, esi                ; 答案 (64 位)
    xor     r10d, r10d              ; 前一个列表长度
    xor     r11d, r11d              ; i
.outer:
    cmp     r11d, ebp
    jge     .done
    mov     edx, dword [rbx + r11 * 4]  ; x
    xor     r15d, r15d              ; 当前列表长度 q
    mov     dword [r8], edx
    mov     dword [r9], 1
    inc     r15d
    xor     ecx, ecx                ; j
.inner:
    cmp     ecx, r10d
    jge     .after_build
    mov     eax, dword [r13 + rcx * 4]
    and     eax, edx
    mov     edi, r15d
    dec     edi
    cmp     eax, dword [r8 + rdi * 4]
    jne     .new_value
    mov     edi, dword [r14 + rcx * 4]
    add     dword [r9 + r15 * 4 - 4], edi
    jmp     .next_j
.new_value:
    mov     dword [r8 + r15 * 4], eax
    mov     edi, dword [r14 + rcx * 4]
    mov     dword [r9 + r15 * 4], edi
    inc     r15d
.next_j:
    inc     ecx
    jmp     .inner
.after_build:
    xor     ecx, ecx
.scan:
    cmp     ecx, r15d
    jge     .copy_back
    cmp     dword [r8 + rcx * 4], r12d
    jne     .scan_next
    mov     eax, dword [r9 + rcx * 4]
    add     rsi, rax
.scan_next:
    inc     ecx
    jmp     .scan
.copy_back:
    xor     ecx, ecx
.cp:
    cmp     ecx, r15d
    jge     .next_i
    mov     eax, dword [r8 + rcx * 4]
    mov     dword [r13 + rcx * 4], eax
    mov     eax, dword [r9 + rcx * 4]
    mov     dword [r14 + rcx * 4], eax
    inc     ecx
    jmp     .cp
.next_i:
    mov     r10d, r15d
    inc     r11d
    jmp     .outer
.done:
    mov     rax, rsi
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

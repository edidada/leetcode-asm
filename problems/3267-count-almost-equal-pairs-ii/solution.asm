; LeetCode 3267. Count Almost Equal Pairs II
; int countPairs(int *nums, int numsSize)
; 每个数补前导零到 10 位，按排序后的数字多重集合分组，
; 组内两两比较：不同位数为 0，或恰为 2 且交叉相等。
; 组内比较避免了每次重新拆数字。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .bss
align 16
rp_raw: resb 5000*10                ; 补零后的原始数字（低位在前）
rp_srt: resb 5000*10                ; 对应的升序签名

section .text
global countPairs
countPairs:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    ; 清空静态缓冲区（只清使用的部分）
    mov     r14, rdi
    lea     rdi, [rel rp_raw]
    xor     eax, eax
    mov     ecx, esi
    imul    ecx, ecx, 10
    rep stosb
    lea     rdi, [rel rp_srt]
    xor     eax, eax
    mov     ecx, esi
    imul    ecx, ecx, 10
    rep stosb
    mov     rdi, r14

    ; 预处理：拆分数字并排序成签名
    lea     r10, [rel rp_raw]
    lea     r11, [rel rp_srt]
    xor     r8d, r8d
.pre:
    cmp     r8d, esi
    jge     .pre_done
    mov     r13d, 10
    lea     r9, [r8 + r8*4]
    add     r9, r9                  ; i * 10
    lea     r14, [r10 + r9]         ; raw 目标
    mov     qword [r14], 0
    mov     word [r14 + 8], 0

    mov     eax, dword [rdi + r8*4]
    xor     r12d, r12d
.pre_digits:
    xor     edx, edx
    div     r13d
    mov     byte [r14 + r12], dl
    inc     r12d
    test    eax, eax
    jnz     .pre_digits

    lea     r15, [r11 + r9]         ; srt 目标
    xor     ecx, ecx
.copy:
    cmp     ecx, 10
    jge     .sort
    mov     al, byte [r14 + rcx]
    mov     byte [r15 + rcx], al
    inc     ecx
    jmp     .copy

.sort:
    mov     ecx, 1
.so:
    cmp     ecx, 10
    jge     .pre_next
    mov     al, byte [r15 + rcx]
    mov     edx, ecx
.si:
    test    edx, edx
    jz      .sp
    mov     r13b, byte [r15 + rdx - 1]
    cmp     r13b, al
    jle     .sp
    mov     byte [r15 + rdx], r13b
    dec     edx
    jmp     .si
.sp:
    mov     byte [r15 + rdx], al
    inc     ecx
    jmp     .so
.pre_next:
    inc     r8d
    jmp     .pre
.pre_done:

    lea     rbx, [rel rp_raw]
    lea     r12, [rel rp_srt]
    xor     r10d, r10d              ; ans
    xor     r8d, r8d                ; i
.outer:
    lea     eax, [r8 + 1]
    cmp     eax, esi
    jge     .done
    mov     r11d, eax               ; j
.inner:
    cmp     r11d, esi
    jge     .next_i

    ; 比较签名
    lea     r9, [r8 + r8*4]
    add     r9, r9
    add     r9, r12                 ; &srt[i*10]
    lea     rdi, [r11 + r11*4]
    add     rdi, rdi
    add     rdi, r12                ; &srt[j*10]
    xor     r15d, r15d
.s_cmp:
    cmp     r15d, 10
    jge     .same
    mov     al, byte [r9 + r15]
    mov     dl, byte [rdi + r15]
    cmp     al, dl
    jne     .next_j
    inc     r15d
    jmp     .s_cmp

.same:
    lea     r9, [r8 + r8*4]
    add     r9, r9
    add     r9, rbx                 ; &raw[i*10]
    lea     rdi, [r11 + r11*4]
    add     rdi, rdi
    add     rdi, rbx                ; &raw[j*10]
    xor     ecx, ecx                ; 不同位数
    xor     ebp, ebp                ; 第一个不同位
    xor     r15d, r15d
.m_cmp:
    cmp     r15d, 10
    jge     .m_done
    mov     al, byte [r9 + r15]
    mov     dl, byte [rdi + r15]
    cmp     al, dl
    je      .m_next
    inc     ecx
    cmp     ecx, 1
    jne     .m_second
    mov     ebp, r15d
    jmp     .m_next
.m_second:
    cmp     ecx, 2
    jne     .next_j
    mov     al, byte [r9 + rbp]
    cmp     al, byte [rdi + r15]
    jne     .next_j
    mov     al, byte [rdi + rbp]
    cmp     al, byte [r9 + r15]
    jne     .next_j
.m_next:
    inc     r15d
    jmp     .m_cmp
.m_done:
    test    ecx, ecx
    je      .ok
    cmp     ecx, 2
    jne     .next_j
.ok:
    inc     r10d
.next_j:
    inc     r11d
    jmp     .inner
.next_i:
    inc     r8d
    jmp     .outer
.done:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

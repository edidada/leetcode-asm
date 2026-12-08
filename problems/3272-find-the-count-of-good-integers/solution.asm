; LeetCode 3272. Find the Count of Good Integers
; long long countGoodIntegers(int n, int k)
; 枚举回文串的前半部分构造回文，若能被 k 整除，则其数字多重集合可用；
; 用哈希表对多重集合去重，每个新集合累加「长度为 n、无前导零的不同排列数」。
;
; System V AMD64 ABI: edi = n, esi = k, 返回值 rax

default rel

section .bss
align 16
gd_tmp:    resb 16
gd_digits: resb 16
gd_cnt:    resd 10
gd_h:      resd 1
gd_fact:   resq 11
align 16
gd_hash:   resq 262144

section .text
global countGoodIntegers
countGoodIntegers:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r14d, edi               ; n
    mov     r15d, esi               ; k

    ; 阶乘表 0..10
    lea     r8, [rel gd_fact]
    mov     qword [r8], 1
    mov     ecx, 1
.fact:
    mov     rax, qword [r8 + rcx*8 - 8]
    imul    rax, rcx
    mov     qword [r8 + rcx*8], rax
    inc     ecx
    cmp     ecx, 10
    jle     .fact

    ; 清空哈希表
    lea     rdi, [rel gd_hash]
    xor     eax, eax
    mov     ecx, 262144
    rep stosq

    ; h = (n + 1) / 2, start = 10^(h-1)
    lea     eax, [r14 + 1]
    shr     eax, 1
    mov     dword [rel gd_h], eax
    mov     r12, 1
    mov     ecx, eax
    dec     ecx
    jz      .start_done
.p10:
    imul    r12, r12, 10
    dec     ecx
    jnz     .p10
.start_done:
    mov     r13, r12
    imul    r13, r13, 10            ; end
    xor     ebx, ebx                ; answer

.loop:
    cmp     r12, r13
    jge     .done

    ; 半部分拆成数字（低位在前）
    mov     rax, r12
    lea     rdi, [rel gd_tmp]
    xor     ecx, ecx
.extract:
    xor     edx, edx
    mov     r8d, 10
    div     r8
    mov     byte [rdi + rcx], dl
    inc     ecx
    test    rax, rax
    jnz     .extract

    ; 构造回文
    lea     rdi, [rel gd_digits]
    lea     rsi, [rel gd_tmp]
    mov     r9d, dword [rel gd_h]
    xor     ecx, ecx
.mir1:
    cmp     ecx, r9d
    jge     .mir2
    mov     edx, r9d
    sub     edx, ecx
    dec     edx
    mov     al, byte [rsi + rdx]
    mov     byte [rdi + rcx], al
    inc     ecx
    jmp     .mir1
.mir2:
    mov     ecx, r9d
.mir2l:
    cmp     ecx, r14d
    jge     .value
    mov     edx, r14d
    sub     edx, ecx
    dec     edx
    mov     al, byte [rdi + rdx]
    mov     byte [rdi + rcx], al
    inc     ecx
    jmp     .mir2l

.value:
    xor     rax, rax
    xor     ecx, ecx
.fold:
    cmp     ecx, r14d
    jge     .mod
    imul    rax, rax, 10
    movzx   edx, byte [rdi + rcx]
    add     rax, rdx
    inc     ecx
    jmp     .fold
.mod:
    xor     edx, edx
    mov     r8d, r15d
    div     r8
    test    rdx, rdx
    jnz     .next

    ; 统计数字出现次数
    lea     rdi, [rel gd_cnt]
    xor     eax, eax
    mov     ecx, 10
.clr:
    mov     dword [rdi + rcx*4 - 4], eax
    dec     ecx
    jnz     .clr
    lea     rsi, [rel gd_digits]
    xor     ecx, ecx
.cnt:
    cmp     ecx, r14d
    jge     .sig
    movzx   edx, byte [rsi + rcx]
    inc     dword [rdi + rdx*4]
    inc     ecx
    jmp     .cnt

    ; 打包签名：每个计数占 4 bit
.sig:
    xor     r10, r10
    xor     r9d, r9d
.sigl:
    cmp     r9d, 10
    jge     .insert
    mov     eax, dword [rdi + r9*4]
    mov     ecx, r9d
    shl     ecx, 2
    mov     rdx, rax
    shl     rdx, cl
    or      r10, rdx
    inc     r9d
    jmp     .sigl

.insert:
    mov     rax, r10
    mov     rdx, 0x9E3779B97F4A7C15
    imul    rax, rdx
    shr     rax, 46
    lea     rdi, [rel gd_hash]
.probe:
    mov     rdx, qword [rdi + rax*8]
    test    rdx, rdx
    jz      .new
    cmp     rdx, r10
    je      .next
    inc     rax
    and     rax, 262143
    jmp     .probe

.new:
    mov     qword [rdi + rax*8], r10

    ; 排列数 = n! / prod(cnt!)
    lea     rdi, [rel gd_cnt]
    lea     rsi, [rel gd_fact]
    mov     r8, qword [rsi + r14*8]
    xor     r9d, r9d
.pdiv:
    cmp     r9d, 10
    jge     .plead
    mov     ecx, dword [rdi + r9*4]
    mov     r11, qword [rsi + rcx*8]
    mov     rax, r8
    xor     edx, edx
    div     r11
    mov     r8, rax
    inc     r9d
    jmp     .pdiv

.plead:
    mov     ecx, dword [rdi]
    test    ecx, ecx
    jz      .add
    ; 前导零排列数 = (n-1)! / ((cnt0-1)! * prod_{d>0} cnt[d]!)
    lea     eax, [r14 - 1]
    mov     r9, qword [rsi + rax*8]
    dec     ecx
    mov     r11, qword [rsi + rcx*8]
    mov     rax, r9
    xor     edx, edx
    div     r11
    mov     r9, rax
    mov     ecx, 1
.ldiv:
    cmp     ecx, 10
    jge     .sub
    mov     eax, dword [rdi + rcx*4]
    mov     r11, qword [rsi + rax*8]
    mov     rax, r9
    xor     edx, edx
    div     r11
    mov     r9, rax
    inc     ecx
    jmp     .ldiv
.sub:
    sub     r8, r9
.add:
    add     rbx, r8

.next:
    inc     r12
    jmp     .loop

.done:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

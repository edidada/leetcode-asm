; LeetCode 3517. Smallest Palindromic Rearrangement I
; char *smallestPalindrome(char *s)
; 统计字符频次。若奇数频次字符超过 1 个则无法构成回文，返回空串；
; 否则把每个字符的一半按升序放入前半部分，补上中心字符，再镜像后半部分。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
align 4
sp_cnt:
    resd 26
align 1
sp_buf:
    resb 100005

section .text
global smallestPalindrome
smallestPalindrome:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    lea     r13, [rel sp_buf]
    lea     r14, [rel sp_cnt]

    ; 清空缓冲区与计数数组
    xor     ecx, ecx
.clr_buf:
    mov     byte [r13 + rcx], 0
    inc     ecx
    cmp     ecx, 100005
    jl      .clr_buf
    xor     ecx, ecx
.clr_cnt:
    cmp     ecx, 26
    jge     .clr_done
    mov     dword [r14 + rcx*4], 0
    inc     ecx
    jmp     .clr_cnt
.clr_done:

    ; 长度与频次
    xor     r15d, r15d
.len:
    movzx   eax, byte [r12 + r15]
    test    eax, eax
    jz      .len_done
    sub     eax, 'a'
    add     dword [r14 + rax*4], 1
    inc     r15d
    jmp     .len
.len_done:

    ; 奇数频次字符个数
    xor     ebx, ebx
    xor     ecx, ecx
.chk:
    cmp     ecx, 26
    jge     .chk_done
    mov     eax, [r14 + rcx*4]
    test    eax, 1
    jz      .chk_next
    inc     ebx
.chk_next:
    inc     ecx
    jmp     .chk
.chk_done:
    cmp     ebx, 1
    jle     .build
    mov     byte [r13], 0
    mov     rax, r13
    jmp     .ret

.build:
    mov     r8d, r15d
    shr     r8d, 1                  ; 前半长度

    xor     ecx, ecx                ; 字符
    xor     r9d, r9d                ; 位置
.half:
    cmp     ecx, 26
    jge     .half_done
    mov     eax, [r14 + rcx*4]
    shr     eax, 1
.hrep:
    test    eax, eax
    jz      .hnext
    lea     edx, [rcx + 'a']
    mov     [r13 + r9], dl
    inc     r9d
    dec     eax
    jmp     .hrep
.hnext:
    inc     ecx
    jmp     .half
.half_done:

    ; 中心字符
    xor     ecx, ecx
.center:
    cmp     ecx, 26
    jge     .mirror_start
    mov     eax, [r14 + rcx*4]
    test    eax, 1
    jz      .cnext
    lea     edx, [rcx + 'a']
    mov     [r13 + r8], dl
.cnext:
    inc     ecx
    jmp     .center

.mirror_start:
    xor     ecx, ecx
.mirror:
    cmp     ecx, r8d
    jge     .term
    mov     al, [r13 + rcx]
    mov     edx, r15d
    dec     edx
    sub     edx, ecx
    movsxd  rdx, edx
    mov     [r13 + rdx], al
    inc     ecx
    jmp     .mirror
.term:
    movsxd  rax, r15d
    mov     byte [r13 + rax], 0
    mov     rax, r13

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

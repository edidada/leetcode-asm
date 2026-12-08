; LeetCode 3186. Maximum Total Damage With Spell Casting
; long long maximumTotalDamage(int *power, int powerSize)
; 排序后把相同伤害值合并成一组，再做 DP。
; 若选择当前组伤害 x，则所有伤害为 x-2..x+2 的组都不能选，
; 因此转移时只取伤害 <= x-3 的组的最大 dp。

default rel

section .bss
align 8
md_arr:
    resd 100000
md_vals:
    resd 100000
md_dp:
    resq 100000

section .text
global maximumTotalDamage
maximumTotalDamage:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    test    r13d, r13d
    jle     .zero

    ; 清空静态缓冲区
    lea     rdi, [rel md_arr]
    mov     ecx, 100000
    xor     eax, eax
    rep stosd
    lea     rdi, [rel md_vals]
    mov     ecx, 100000
    xor     eax, eax
    rep stosd
    lea     rdi, [rel md_dp]
    mov     ecx, 200000
    xor     eax, eax
    rep stosd

    ; 复制输入并排序
    lea     rbx, [rel md_arr]
    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .sort
    mov     eax, dword [r12 + rcx * 4]
    mov     dword [rbx + rcx * 4], eax
    inc     ecx
    jmp     .copy
.sort:
    mov     rdi, rbx
    mov     esi, r13d
    call    hs_sort

    lea     r14, [rel md_vals]
    lea     r15, [rel md_dp]
    xor     r8d, r8d                ; i
    xor     r9d, r9d                ; 组号 g
    xor     r10d, r10d              ; 已加入可选集合的组指针
    xor     r11d, r11d              ; eligible = 最大 dp
    xor     ebp, ebp                ; prev_dp

.group_loop:
    cmp     r8d, r13d
    jge     .done
    mov     esi, dword [rbx + r8 * 4]   ; 当前组伤害值 v
    xor     eax, eax                    ; 当前组伤害总和
.inner:
    cmp     r8d, r13d
    jge     .group_end
    mov     edx, dword [rbx + r8 * 4]
    cmp     edx, esi
    jne     .group_end
    add     rax, rdx
    inc     r8d
    jmp     .inner
.group_end:
    mov     dword [r14 + r9 * 4], esi
.advance:
    cmp     r10d, r9d
    jge     .advance_done
    mov     ecx, dword [r14 + r10 * 4]
    mov     edx, esi
    sub     edx, 2
    cmp     ecx, edx
    jge     .advance_done
    mov     rdx, qword [r15 + r10 * 8]
    cmp     rdx, r11
    cmovg   r11, rdx
    inc     r10d
    jmp     .advance
.advance_done:
    lea     rdx, [rax + r11]
    cmp     rdx, rbp
    cmovl   rdx, rbp
    mov     qword [r15 + r9 * 8], rdx
    mov     rbp, rdx
    inc     r9d
    jmp     .group_loop

.done:
    mov     rax, rbp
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

; 堆排序：升序排列 int 数组
; rdi = base, esi = n
hs_sort:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, r12d
    shr     r13d, 1
.build:
    test    r13d, r13d
    jz      .extract_init
    dec     r13d
    mov     rdi, rbx
    mov     esi, r12d
    mov     edx, r13d
    call    hs_sift
    jmp     .build
.extract_init:
    mov     r13d, r12d
    dec     r13d
.extract:
    cmp     r13d, 0
    jle     .hdone
    mov     eax, dword [rbx]
    mov     ecx, dword [rbx + r13 * 4]
    mov     dword [rbx], ecx
    mov     dword [rbx + r13 * 4], eax
    mov     rdi, rbx
    mov     esi, r13d
    xor     edx, edx
    call    hs_sift
    dec     r13d
    jmp     .extract
.hdone:
    pop     r13
    pop     r12
    pop     rbx
    ret

hs_sift:
    mov     r8d, edx
.sloop:
    mov     r9d, r8d
    add     r9d, r9d
    inc     r9d
    cmp     r9d, esi
    jge     .sret
    mov     r10d, r9d
    mov     r11d, r9d
    inc     r11d
    cmp     r11d, esi
    jge     .cmp
    mov     eax, dword [rdi + r11 * 4]
    cmp     eax, dword [rdi + r9 * 4]
    jle     .cmp
    mov     r10d, r11d
.cmp:
    mov     eax, dword [rdi + r10 * 4]
    cmp     eax, dword [rdi + r8 * 4]
    jle     .sret
    mov     ecx, dword [rdi + r8 * 4]
    mov     dword [rdi + r8 * 4], eax
    mov     dword [rdi + r10 * 4], ecx
    mov     r8d, r10d
    jmp     .sloop
.sret:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

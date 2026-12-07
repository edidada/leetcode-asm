; LeetCode 2491. Divide Players Into Teams of Equal Skill
; long long dividePlayers(int *skill, int skillSize)
; 将技能值排序，首尾配对。若每对和都等于 skill[0] + skill[n-1]，
; 则答案为各对乘积之和；否则返回 -1。
;
; System V AMD64 ABI: rdi = skill, esi = skillSize, 返回值 rax

default rel

section .bss
align 4
dp_scratch:
    resd 100005

section .text
global dividePlayers
dividePlayers:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; skill
    mov     r13d, esi               ; n
    test    r13b, 1
    jnz     .bad

    ; 归并排序
    mov     rdi, r12
    lea     rsi, [rel dp_scratch]
    mov     edx, r13d
    call    .dsort
    mov     r12, rax                ; 有序数组

    mov     eax, r13d
    dec     eax
    mov     ebx, dword [r12]
    add     ebx, dword [r12 + rax*4]    ; target pair sum
    xor     r14d, r14d              ; i
    xor     r15d, r15d              ; total product

.pair:
    mov     eax, r13d
    dec     eax
    sub     eax, r14d               ; j = n - 1 - i
    cmp     r14d, eax
    jge     .ok
    movsxd  rcx, dword [r12 + r14*4]
    movsxd  rdx, dword [r12 + rax*4]
    mov     esi, ecx
    add     esi, edx
    cmp     esi, ebx
    jne     .bad
    imul    rcx, rdx
    add     r15, rcx
    inc     r14d
    jmp     .pair

.ok:
    mov     rax, r15
    jmp     .out
.bad:
    mov     rax, -1
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 自底向上归并排序
; 输入：rdi = 数组, rsi = 临时数组, edx = 长度
; 输出：rax = 指向有序数组
.dsort:
    push    rbx
    push    rbp
    mov     r8, rdi
    mov     r9, rsi
    mov     r10d, edx
    mov     r11d, 1
.ds_outer:
    cmp     r11d, r10d
    jge     .ds_finish
    xor     edx, edx
.ds_run:
    cmp     edx, r10d
    jge     .ds_pass
    lea     ebx, [rdx + r11]
    cmp     ebx, r10d
    jle     .ds_mid
    mov     ebx, r10d
.ds_mid:
    lea     ebp, [rdx + r11*2]
    cmp     ebp, r10d
    jle     .ds_end
    mov     ebp, r10d
.ds_end:
    mov     esi, edx
    mov     edi, ebx
.ds_merge:
    cmp     esi, ebx
    jge     .ds_right
    cmp     edi, ebp
    jge     .ds_left
    mov     eax, dword [r8 + rsi*4]
    mov     ecx, dword [r8 + rdi*4]
    cmp     eax, ecx
    jg      .ds_take_r
    mov     dword [r9 + rdx*4], eax
    inc     esi
    inc     edx
    jmp     .ds_merge
.ds_take_r:
    mov     dword [r9 + rdx*4], ecx
    inc     edi
    inc     edx
    jmp     .ds_merge
.ds_left:
    cmp     esi, ebx
    jge     .ds_run_end
    mov     eax, dword [r8 + rsi*4]
    mov     dword [r9 + rdx*4], eax
    inc     esi
    inc     edx
    jmp     .ds_left
.ds_right:
    cmp     edi, ebp
    jge     .ds_run_end
    mov     eax, dword [r8 + rdi*4]
    mov     dword [r9 + rdx*4], eax
    inc     edi
    inc     edx
    jmp     .ds_right
.ds_run_end:
    mov     edx, ebp
    jmp     .ds_run
.ds_pass:
    mov     rax, r8
    mov     r8, r9
    mov     r9, rax
    add     r11d, r11d
    jmp     .ds_outer
.ds_finish:
    mov     rax, r8
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

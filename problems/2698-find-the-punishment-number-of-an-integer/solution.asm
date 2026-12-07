; LeetCode 2698. Find the Punishment Number of an Integer
; int punishmentNumber(int n)
; 对每个 i，把 i*i 的十进制串切分成若干段，判断是否存在切分使各段和为 i。
; 回溯枚举切分点，数字为正可提前剪枝。
;
; System V AMD64 ABI: edi = n，返回值 eax

default rel

section .bss
align 1
pn_buf: resb 16

section .text
global punishmentNumber
punishmentNumber:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14

    mov     r12d, edi               ; n
    xor     r13d, r13d              ; 答案
    mov     ebx, 1

.loop:
    cmp     ebx, r12d
    jg      .done

    mov     eax, ebx
    imul    eax, eax                ; i*i
    mov     r14d, eax

    ; 转十进制并反转
    lea     rdi, [rel pn_buf]
    xor     ecx, ecx
    mov     eax, r14d
    mov     r8d, 10
.digits:
    xor     edx, edx
    div     r8d
    add     edx, '0'
    mov     byte [rdi + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .digits

    xor     edx, edx
    mov     esi, ecx
    dec     esi
.reverse:
    cmp     edx, esi
    jge     .reverse_done
    mov     al, byte [rdi + rdx]
    mov     r9b, byte [rdi + rsi]
    mov     byte [rdi + rdx], r9b
    mov     byte [rdi + rsi], al
    inc     edx
    dec     esi
    jmp     .reverse

.reverse_done:
    mov     edx, ecx                ; len
    xor     esi, esi                ; pos = 0
    mov     ecx, ebx                ; target = i
    xor     r8d, r8d                ; cur = 0
    call    pn_dfs
    test    eax, eax
    jz      .next
    add     r13d, r14d

.next:
    inc     ebx
    jmp     .loop

.done:
    mov     eax, r13d
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; int pn_dfs(const char *s, int pos, int len, long long target, long long cur)
; rdi = s, esi = pos, edx = len, rcx = target, r8 = cur
pn_dfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     ebp, esi
    mov     r12d, edx
    mov     r13, rcx
    mov     r14, r8

    cmp     ebp, r12d
    jl      .recurse

    xor     eax, eax
    cmp     r14, r13
    sete    al
    jmp     .ret

.recurse:
    mov     qword [rsp], 0          ; 当前段数值
    lea     r15d, [rbp + 1]         ; 段终点（开区间）
.loop:
    cmp     r15d, r12d
    jg      .fail

    mov     rax, qword [rsp]
    imul    rax, rax, 10
    movzx   edx, byte [rbx + r15 - 1]
    sub     edx, '0'
    add     rax, rdx
    mov     qword [rsp], rax

    add     rax, r14                ; cur + 本段
    cmp     rax, r13
    jg      .fail                   ; 继续加长只会更大

    mov     rdi, rbx
    mov     esi, r15d
    mov     edx, r12d
    mov     rcx, r13
    mov     r8, rax
    call    pn_dfs
    test    eax, eax
    jnz     .success

    inc     r15d
    jmp     .loop

.success:
    mov     eax, 1
    jmp     .ret
.fail:
    xor     eax, eax
.ret:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

; LeetCode 3043. Find the Length of the Longest Common Prefix
; int longestCommonPrefix(int *arr1, int arr1Size,
;                         int *arr2, int arr2Size)
; 把 arr1 中所有数字的所有十进制前缀插入哈希集合，
; 再枚举 arr2 的每个前缀查询，取最大匹配长度。
;
; System V AMD64 ABI: rdi = arr1, esi = arr1Size,
; rdx = arr2, ecx = arr2Size, 返回值 eax

default rel

TSIZE equ 1048576
HMASK equ TSIZE - 1
HC    equ 0x1E35A7BD

section .bss
align 4
lcp_table:
    resd    TSIZE

section .text
global longestCommonPrefix
longestCommonPrefix:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi                ; arr1
    mov     r13d, esi               ; arr1Size
    mov     r14, rdx                ; arr2
    mov     r15d, ecx               ; arr2Size

    lea     rdi, [rel lcp_table]
    xor     eax, eax
    mov     ecx, TSIZE
    rep     stosd                   ; 清空哈希表
    lea     rbx, [rel lcp_table]

    xor     ebp, ebp
.ins_loop:
    cmp     ebp, r13d
    jge     .query
    mov     edi, dword [r12 + rbp*4]
    mov     rsi, rbx
    call    lcp_insert
    inc     ebp
    jmp     .ins_loop

.query:
    xor     r13d, r13d              ; best
    xor     ebp, ebp
.q_loop:
    cmp     ebp, r15d
    jge     .finish
    mov     edi, dword [r14 + rbp*4]
    mov     rsi, rbx
    call    lcp_check
    cmp     eax, r13d
    jle     .q_next
    mov     r13d, eax
.q_next:
    inc     ebp
    jmp     .q_loop

.finish:
    mov     eax, r13d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; 插入 value 的所有十进制前缀：edi = value, rsi = 哈希表
lcp_insert:
    push    rbx
    push    rbp
    sub     rsp, 16

    mov     eax, edi
    xor     ecx, ecx
    mov     ebx, 10
.digits:
    xor     edx, edx
    div     ebx
    mov     byte [rsp + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .digits

    xor     ebp, ebp                ; 当前前缀
    mov     edx, ecx
    dec     edx
.process:
    movzx   eax, byte [rsp + rdx]
    imul    ebp, ebp, 10
    add     ebp, eax

    mov     eax, ebp
    imul    eax, eax, HC
    shr     eax, 12
.probe:
    cmp     dword [rsi + rax*4], 0
    je      .store
    cmp     dword [rsi + rax*4], ebp
    je      .next_digit
    inc     eax
    and     eax, HMASK
    jmp     .probe
.store:
    mov     dword [rsi + rax*4], ebp
.next_digit:
    dec     edx
    jns     .process

    add     rsp, 16
    pop     rbp
    pop     rbx
    ret

; 查询 value 的所有前缀：edi = value, rsi = 哈希表 -> eax = 最长匹配位数
lcp_check:
    push    rbx
    push    rbp
    sub     rsp, 16

    mov     eax, edi
    xor     ecx, ecx
    mov     ebx, 10
.digits:
    xor     edx, edx
    div     ebx
    mov     byte [rsp + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .digits

    xor     ebp, ebp                ; 当前前缀
    mov     r8d, ecx
    dec     r8d
    xor     r9d, r9d                ; best
.process:
    movzx   eax, byte [rsp + r8]
    imul    ebp, ebp, 10
    add     ebp, eax

    mov     r10d, ecx
    sub     r10d, r8d               ; 当前前缀位数
    mov     eax, ebp
    imul    eax, eax, HC
    shr     eax, 12
.probe:
    mov     r11d, dword [rsi + rax*4]
    test    r11d, r11d
    jz      .next_digit
    cmp     r11d, ebp
    je      .hit
    inc     eax
    and     eax, HMASK
    jmp     .probe
.hit:
    cmp     r10d, r9d
    jle     .next_digit
    mov     r9d, r10d
.next_digit:
    dec     r8d
    jns     .process

    mov     eax, r9d
    add     rsp, 16
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

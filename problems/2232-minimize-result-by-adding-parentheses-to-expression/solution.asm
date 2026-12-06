; LeetCode 2232. Minimize Result by Adding Parentheses to Expression
; char *minimizeResult(char *expression)
; 枚举左括号位置 i（0 <= i < plus）和右括号位置 j（plus < j < len）：
;   结果 = 左半数字 × (a + b) × 右半数字
; 空串按 1 处理。取最小的组合，再拼成 "左(a+b)右" 写进静态缓冲区。
;
; System V AMD64 ABI: rdi = expression

default rel

section .bss
align 1
mp_out: resb 64

section .text
global minimizeResult
minimizeResult:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16                 ; [rsp] = i, [rsp+4] = j, [rsp+8] = best_j

    mov     rbx, rdi                ; expression
    lea     r12, [rel mp_out]

    ; 求长度与 '+' 的位置
    xor     r13d, r13d              ; len
    xor     r14d, r14d              ; plus
.find:
    mov     al, byte [rbx + r13]
    test    al, al
    jz      .found
    cmp     al, '+'
    jne     .find_next
    mov     r14d, r13d
.find_next:
    inc     r13d
    jmp     .find
.found:
    mov     r15, 0x7fffffffffffffff ; 最小结果
    mov     dword [rsp], 0          ; i = 0

.i_loop:
    mov     eax, dword [rsp]
    cmp     eax, r14d
    jge     .i_done

    mov     ecx, r14d
    inc     ecx
    mov     dword [rsp + 4], ecx    ; j = plus + 1

.j_loop:
    mov     ecx, dword [rsp + 4]
    cmp     ecx, r13d
    jge     .j_done

    ; left = 数字 [0, i)，空串为 1
    mov     r10d, dword [rsp]
    mov     rax, 1
    test    r10d, r10d
    jz      .left_done
    xor     eax, eax
    xor     edi, edi
.left_l:
    cmp     edi, r10d
    jge     .left_done
    movzx   r8d, byte [rbx + rdi]
    sub     r8d, '0'
    lea     rax, [rax + rax*4]
    lea     rax, [r8 + rax*2]
    inc     edi
    jmp     .left_l
.left_done:
    mov     r11, rax                ; 保存 left

    ; a = 数字 [i, plus)
    xor     ecx, ecx
    mov     edi, dword [rsp]
.a_l:
    cmp     edi, r14d
    jge     .a_done
    movzx   r8d, byte [rbx + rdi]
    sub     r8d, '0'
    lea     rcx, [rcx + rcx*4]
    lea     rcx, [r8 + rcx*2]
    inc     edi
    jmp     .a_l
.a_done:

    ; b = 数字 (plus, j]
    xor     edx, edx
    mov     edi, r14d
    inc     edi
.b_l:
    cmp     edi, dword [rsp + 4]
    jg      .b_done
    movzx   r8d, byte [rbx + rdi]
    sub     r8d, '0'
    lea     rdx, [rdx + rdx*4]
    lea     rdx, [r8 + rdx*2]
    inc     edi
    jmp     .b_l
.b_done:

    ; right = 数字 (j, len)，空串为 1
    mov     rsi, 1
    mov     edi, dword [rsp + 4]
    inc     edi
    cmp     edi, r13d
    jge     .r_done
    xor     esi, esi
.r_l:
    cmp     edi, r13d
    jge     .r_done
    movzx   r8d, byte [rbx + rdi]
    sub     r8d, '0'
    lea     rsi, [rsi + rsi*4]
    lea     rsi, [r8 + rsi*2]
    inc     edi
    jmp     .r_l
.r_done:

    ; value = left * (a + b) * right
    add     rcx, rdx
    imul    rcx, r11
    imul    rcx, rsi
    cmp     rcx, r15
    jae     .next_j
    mov     r15, rcx
    mov     ebp, dword [rsp]        ; best i
    mov     eax, dword [rsp + 4]
    mov     dword [rsp + 8], eax    ; best j

.next_j:
    inc     dword [rsp + 4]
    jmp     .j_loop
.j_done:
    inc     dword [rsp]
    jmp     .i_loop

.i_done:
    ; 拼接：左半 + '(' + (i..plus) + '+' + (plus+1..j) + ')' + 右半
    xor     edx, edx                ; 输出下标
    xor     esi, esi                ; 源下标
.copy_left:
    cmp     esi, ebp
    jge     .copy_left_done
    mov     al, byte [rbx + rsi]
    mov     byte [r12 + rdx], al
    inc     esi
    inc     edx
    jmp     .copy_left
.copy_left_done:
    mov     byte [r12 + rdx], '('
    inc     edx
.copy_mid:
    cmp     esi, r14d
    jge     .copy_mid_done
    mov     al, byte [rbx + rsi]
    mov     byte [r12 + rdx], al
    inc     esi
    inc     edx
    jmp     .copy_mid
.copy_mid_done:
    mov     al, byte [rbx + r14]
    mov     byte [r12 + rdx], al    ; '+'
    inc     edx
    mov     esi, r14d
    inc     esi
.copy_right_in:
    cmp     esi, dword [rsp + 8]
    jg      .copy_right_in_done
    mov     al, byte [rbx + rsi]
    mov     byte [r12 + rdx], al
    inc     esi
    inc     edx
    jmp     .copy_right_in
.copy_right_in_done:
    mov     byte [r12 + rdx], ')'
    inc     edx
.copy_tail:
    cmp     esi, r13d
    jge     .copy_tail_done
    mov     al, byte [rbx + rsi]
    mov     byte [r12 + rdx], al
    inc     esi
    inc     edx
    jmp     .copy_tail
.copy_tail_done:
    mov     byte [r12 + rdx], 0

    mov     rax, r12
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

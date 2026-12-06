; LeetCode 1871. Jump Game VII
; bool canReach(char *s, int minJump, int maxJump)
; 滑动窗口维护区间 [i - maxJump, i - minJump] 内可达位置的数量。
; 每个位置 i 只有在 s[i] == '0' 且窗口计数大于 0 时可达。
;
; System V AMD64 ABI: rdi = s, esi = minJump, edx = maxJump, 返回值 eax

default rel

section .bss
jg_reach:
    resb 100001

section .text
global canReach
canReach:
    lea     r11, [rel jg_reach]

    xor     r8d, r8d                ; 字符串长度
.len:
    cmp     byte [rdi + r8], 0
    je      .have_len
    inc     r8d
    jmp     .len
.have_len:
    cmp     r8d, 1
    jle     .true

    mov     byte [r11], 1           ; reach[0] = true
    xor     r9d, r9d                ; 窗口内可达位置数
    mov     r10d, 1                 ; i

.loop:
    cmp     r10d, r8d
    jge     .done

    mov     eax, r10d
    sub     eax, esi                ; 加入 i - minJump
    js      .no_add
    movzx   ecx, byte [r11 + rax]
    add     r9d, ecx
.no_add:
    mov     eax, r10d
    sub     eax, edx
    dec     eax                     ; 移除 i - maxJump - 1
    js      .no_remove
    movzx   ecx, byte [r11 + rax]
    sub     r9d, ecx
.no_remove:
    cmp     byte [rdi + r10], '0'
    jne     .blocked
    test    r9d, r9d
    jle     .blocked
    mov     byte [r11 + r10], 1
    jmp     .next
.blocked:
    mov     byte [r11 + r10], 0
.next:
    inc     r10d
    jmp     .loop

.done:
    lea     eax, [r8 - 1]
    movzx   eax, byte [r11 + rax]
    ret

.true:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

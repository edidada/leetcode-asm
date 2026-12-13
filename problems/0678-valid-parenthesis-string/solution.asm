; LeetCode 678. Valid Parenthesis String
default rel
section .text
global checkValidString

; bool checkValidString(char *s)
; 维护未匹配左括号数量区间 [lo, hi]：'(' 两端 +1，')' 两端 -1，'*' 可取三种角色故 lo-1/hi+1。
; hi 变负说明右括号过多，直接失败；末尾 lo == 0 才算合法。
checkValidString:
    xor r8d, r8d
    xor r9d, r9d
    mov rcx, rdi
.loop:
    movzx eax, byte [rcx]
    test al, al
    jz .end
    cmp al, '('
    je .op
    cmp al, ')'
    je .cp
    dec r8d
    test r8d, r8d
    jns .star2
    xor r8d, r8d
.star2:
    inc r9d
    jmp .next
.op:
    inc r8d
    inc r9d
    jmp .next
.cp:
    dec r8d
    test r8d, r8d
    jns .cp2
    xor r8d, r8d
.cp2:
    dec r9d
    test r9d, r9d
    js .bad
.next:
    inc rcx
    jmp .loop
.end:
    xor eax, eax
    test r8d, r8d
    jnz .ret
    mov eax, 1
.ret:
    ret
.bad:
    xor eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
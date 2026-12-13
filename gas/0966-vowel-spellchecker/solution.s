.intel_syntax noprefix
# LeetCode 966. Vowel Spellchecker

.bss
.balign 8
emp966: .zero 1
.text
.globl spellchecker
.extern malloc

# 小写化：al -> al
low966:
cmp al, 'A'
jb L_low966__r
cmp al, 'Z'
ja L_low966__r
add al, 32
L_low966__r:
ret

# 元音归一：al -> al（先小写，aeiou -> '*'）
vw966:
call low966
cmp al, 'a'
je L_vw966__st
cmp al, 'e'
je L_vw966__st
cmp al, 'i'
je L_vw966__st
cmp al, 'o'
je L_vw966__st
cmp al, 'u'
jne L_vw966__r
L_vw966__st:
mov al, '*'
L_vw966__r:
ret

# int eqci966(const char *a, const char *b)
eqci966:
L_eqci966__l:
movzx eax, byte ptr [rdi]
movzx ecx, byte ptr [rsi]
call low966
mov dl, al
mov al, cl
call low966
cmp dl, al
jne L_eqci966__no
test dl, dl
jz L_eqci966__yes
inc rdi
inc rsi
jmp L_eqci966__l
L_eqci966__yes:
mov eax, 1
ret
L_eqci966__no:
xor eax, eax
ret

# int eqvw966(const char *a, const char *b)
eqvw966:
L_eqvw966__l:
movzx eax, byte ptr [rdi]
movzx ecx, byte ptr [rsi]
call vw966
mov dl, al
mov al, cl
call vw966
cmp dl, al
jne L_eqvw966__no
test dl, dl
jz L_eqvw966__yes
inc rdi
inc rsi
jmp L_eqvw966__l
L_eqvw966__yes:
mov eax, 1
ret
L_eqvw966__no:
xor eax, eax
ret

# char **spellchecker(char **wordlist, int wordlistSize, char **queries,
# int queriesSize, int *returnSize)
spellchecker:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov [rsp], rdi  # wordlist
mov [rsp+8], esi  # wl
mov [rsp+16], rdx  # queries
mov [rsp+24], ecx  # qn
mov [rsp+32], r8  # returnSize
movsxd rdi, ecx
shl rdi, 3
call malloc@PLT
mov r12, rax  # out
mov eax, [rsp+24]
mov rdx, [rsp+32]
mov [rdx], eax
xor r13d, r13d  # i
L_spellchecker__qloop:
cmp r13d, [rsp+24]
jge L_spellchecker__done
mov r14, [rsp+16]
mov r14, [r14 + r13*8]  # query
# 1) 精确
xor ebx, ebx
L_spellchecker__e1:
cmp ebx, [rsp+8]
jge L_spellchecker__e2start
mov r15, [rsp]
mov r15, [r15 + rbx*8]
mov rdi, r14
mov rsi, r15
L_spellchecker__s1:
movzx eax, byte ptr [rdi]
cmp al, [rsi]
jne L_spellchecker__e1n
test al, al
jz L_spellchecker__hit
inc rdi
inc rsi
jmp L_spellchecker__s1
L_spellchecker__e1n:
inc ebx
jmp L_spellchecker__e1
L_spellchecker__e2start:
xor ebx, ebx
L_spellchecker__e2:
cmp ebx, [rsp+8]
jge L_spellchecker__e3start
mov r15, [rsp]
mov r15, [r15 + rbx*8]
mov rdi, r14
mov rsi, r15
call eqci966
test eax, eax
jnz L_spellchecker__hit
inc ebx
jmp L_spellchecker__e2
L_spellchecker__e3start:
xor ebx, ebx
L_spellchecker__e3:
cmp ebx, [rsp+8]
jge L_spellchecker__miss
mov r15, [rsp]
mov r15, [r15 + rbx*8]
mov rdi, r14
mov rsi, r15
call eqvw966
test eax, eax
jnz L_spellchecker__hit
inc ebx
jmp L_spellchecker__e3
L_spellchecker__miss:
lea r15, [rip+emp966]
mov byte ptr [r15], 0
L_spellchecker__hit:
mov [r12 + r13*8], r15
inc r13d
jmp L_spellchecker__qloop
L_spellchecker__done:
mov rax, r12
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits


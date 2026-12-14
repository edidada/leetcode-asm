.intel_syntax noprefix
# LeetCode 906. Super Palindromes

.bss
.balign 8
gL906: .zero 8
.balign 8
gR906: .zero 8
.text
.globl superpalindromesInRange
.extern strtoull

# mkpal906(edi = prefix) -> rax = 偶数位回文, rdx = 奇数位回文
mkpal906:
sub rsp, 32
# 统计位数 d
xor ecx, ecx
mov eax, edi
L_mkpal906__cnt:
test eax, eax
jz L_mkpal906__cntd
xor edx, edx
mov r9d, 10
div r9d
inc ecx
jmp L_mkpal906__cnt
L_mkpal906__cntd:
mov r8d, ecx  # d
# 把前缀各位按高位在前的顺序存入 [rsp+0..d-1]
xor ecx, ecx
mov eax, edi
L_mkpal906__fill:
cmp ecx, r8d
jge L_mkpal906__filld
xor edx, edx
mov r9d, 10
div r9d
mov r10d, r8d
sub r10d, ecx
dec r10d
mov [rsp+r10], dl
inc ecx
jmp L_mkpal906__fill
L_mkpal906__filld:
# 偶数位：前缀 + 逆序（含全部 d 位）
xor eax, eax
xor ecx, ecx
L_mkpal906__e1:
cmp ecx, r8d
jge L_mkpal906__e2
imul rax, rax, 10
movzx r10d, byte ptr [rsp+rcx]
add rax, r10
inc ecx
jmp L_mkpal906__e1
L_mkpal906__e2:
mov ecx, r8d
dec ecx
L_mkpal906__e3:
cmp ecx, 0
jl L_mkpal906__e4
imul rax, rax, 10
movzx r10d, byte ptr [rsp+rcx]
add rax, r10
dec ecx
jmp L_mkpal906__e3
L_mkpal906__e4:
mov r11, rax  # 偶数位存 r11
# 奇数位：前缀 + 逆序（去掉末位，d-1 位）
xor eax, eax
xor ecx, ecx
L_mkpal906__o1:
cmp ecx, r8d
jge L_mkpal906__o2
imul rax, rax, 10
movzx r10d, byte ptr [rsp+rcx]
add rax, r10
inc ecx
jmp L_mkpal906__o1
L_mkpal906__o2:
mov ecx, r8d
sub ecx, 2
L_mkpal906__o3:
cmp ecx, 0
jl L_mkpal906__o4
imul rax, rax, 10
movzx r10d, byte ptr [rsp+rcx]
add rax, r10
dec ecx
jmp L_mkpal906__o3
L_mkpal906__o4:
mov rdx, rax
mov rax, r11
add rsp, 32
ret

# isPal906(rdi = x) -> eax 1/0
isPal906:
xor r11d, r11d
mov r9, rdi
L_isPal906__l:
test r9, r9
jz L_isPal906__d
mov rax, r9
xor edx, edx
mov rcx, 10
div rcx
imul r11, r11, 10
add r11, rdx
mov r9, rax
jmp L_isPal906__l
L_isPal906__d:
mov r8, rdi
xor eax, eax
cmp r11, r8
sete al
movzx eax, al
ret

# chk906(rdi = root) -> eax 1/0
chk906:
sub rsp, 8
cmp rdi, 1000000000
ja L_chk906__no
mov rax, rdi
imul rax, rax
cmp rax, [rip+gL906]
jb L_chk906__no
cmp rax, [rip+gR906]
ja L_chk906__no
mov rdi, rax
call isPal906
jmp L_chk906__ret
L_chk906__no:
xor eax, eax
L_chk906__ret:
add rsp, 8
ret

# superpalindromesInRange(rdi = left, rsi = right) -> eax
superpalindromesInRange:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rsi
xor esi, esi
mov edx, 10
call strtoull@PLT
mov [rip+gL906], rax
mov rdi, r12
xor esi, esi
mov edx, 10
call strtoull@PLT
mov [rip+gR906], rax
xor r15d, r15d
mov ebp, 1
L_superpalindromesInRange__loop:
cmp ebp, 100000
jge L_superpalindromesInRange__done
mov edi, ebp
call mkpal906
mov rbx, rdx
mov rdi, rax
call chk906
add r15d, eax
mov rdi, rbx
call chk906
add r15d, eax
inc ebp
jmp L_superpalindromesInRange__loop
L_superpalindromesInRange__done:
mov eax, r15d
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits


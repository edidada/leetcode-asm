.intel_syntax noprefix
# LeetCode 564. Find the Closest Palindrome

.bss
.balign 8
x564: .zero 8
.balign 8
best564: .zero 8
.balign 8
bd564: .zero 8
.balign 8
pre564: .zero 32
.balign 8
tmp564: .zero 32
.balign 8
cand564: .zero 48
.text
.globl nearestPalindromic
.extern malloc

# mir564(rdi=前缀, esi=前缀长, edx=总长, rcx=输出)
mir564:
mov r8, rcx
xor r9d, r9d
L_mir564__cp:
cmp r9d, esi
jge L_mir564__cpd
movzx eax, byte ptr [rdi+r9]
mov [r8+r9], al
inc r9d
jmp L_mir564__cp
L_mir564__cpd:
mov r10d, edx
sub r10d, esi
xor r11d, r11d
L_mir564__tl:
cmp r11d, r10d
jge L_mir564__tld
mov eax, r10d
dec eax
sub eax, r11d
movzx ecx, byte ptr [rdi+rax]
mov eax, esi
add eax, r11d
cdqe
mov [r8+rax], cl
inc r11d
jmp L_mir564__tl
L_mir564__tld:
mov eax, edx
cdqe
mov byte ptr [r8+rax], 0
ret

# dec564(rdi=src, esi=长, rdx=out) -> eax=新长，0 表示长度变化（无效）
dec564:
xor ecx, ecx
L_dec564__cp:
cmp ecx, esi
jge L_dec564__cpd
movzx eax, byte ptr [rdi+rcx]
mov [rdx+rcx], al
inc ecx
jmp L_dec564__cp
L_dec564__cpd:
mov ecx, esi
L_dec564__dec1:
dec ecx
js L_dec564__bad
cmp byte ptr [rdx+rcx], '0'
je L_dec564__set9
dec byte ptr [rdx+rcx]
jmp L_dec564__ok
L_dec564__set9:
mov byte ptr [rdx+rcx], '9'
jmp L_dec564__dec1
L_dec564__ok:
cmp esi, 1
je L_dec564__rok
cmp byte ptr [rdx], '0'
je L_dec564__bad
L_dec564__rok:
mov eax, esi
ret
L_dec564__bad:
xor eax, eax
ret

# inc564(rdi=src, esi=长, rdx=out) -> eax=新长，0 表示长度变化（无效）
inc564:
xor ecx, ecx
L_inc564__cp:
cmp ecx, esi
jge L_inc564__cpd
movzx eax, byte ptr [rdi+rcx]
mov [rdx+rcx], al
inc ecx
jmp L_inc564__cp
L_inc564__cpd:
mov ecx, esi
L_inc564__inc1:
dec ecx
js L_inc564__bad
cmp byte ptr [rdx+rcx], '9'
je L_inc564__set0
inc byte ptr [rdx+rcx]
jmp L_inc564__ok
L_inc564__set0:
mov byte ptr [rdx+rcx], '0'
jmp L_inc564__inc1
L_inc564__ok:
mov eax, esi
ret
L_inc564__bad:
xor eax, eax
ret

# u64toa564(rdi=buf, rax=值) -> rax=长度
u64toa564:
mov r8, rdi
test rax, rax
jnz L_u64toa564__nz
mov byte ptr [r8], '0'
mov byte ptr [r8+1], 0
mov eax, 1
ret
L_u64toa564__nz:
xor r9d, r9d
mov ecx, 10
L_u64toa564__dl:
xor edx, edx
div rcx
add edx, '0'
mov [r8+r9], dl
inc r9d
test rax, rax
jnz L_u64toa564__dl
xor ecx, ecx
mov edx, r9d
dec edx
L_u64toa564__rv:
cmp ecx, edx
jge L_u64toa564__rvd
mov al, [r8+rcx]
mov r10b, [r8+rdx]
mov [r8+rcx], r10b
mov [r8+rdx], al
inc ecx
dec edx
jmp L_u64toa564__rv
L_u64toa564__rvd:
mov eax, r9d
mov byte ptr [r8+rax], 0
ret

# try564(rdi=候选串)
try564:
xor eax, eax
xor ecx, ecx
L_try564__pl:
movzx edx, byte ptr [rdi+rcx]
test dl, dl
jz L_try564__pd
imul rax, rax, 10
sub edx, '0'
add rax, rdx
inc ecx
jmp L_try564__pl
L_try564__pd:
mov rdx, [rip+x564]
cmp rax, rdx
je L_try564__out
mov rcx, rax
sub rcx, rdx
jns L_try564__pos
neg rcx
L_try564__pos:
mov rdx, [rip+bd564]
cmp rcx, rdx
jb L_try564__better
ja L_try564__out
cmp rax, [rip+best564]
jge L_try564__out
L_try564__better:
mov [rip+best564], rax
mov [rip+bd564], rcx
L_try564__out:
ret

# nearestPalindromic(rdi = n 字符串) -> rax = 结果串
nearestPalindromic:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 8
mov rbx, rdi
xor eax, eax
xor ecx, ecx
L_nearestPalindromic__pl:
movzx edx, byte ptr [rbx+rcx]
test dl, dl
jz L_nearestPalindromic__pd
imul rax, rax, 10
sub edx, '0'
add rax, rdx
inc ecx
jmp L_nearestPalindromic__pl
L_nearestPalindromic__pd:
mov [rip+x564], rax
mov r12d, ecx
mov qword ptr [rip+best564], -1
mov rax, 0x7FFFFFFFFFFFFFFF
mov [rip+bd564], rax
mov eax, r12d
inc eax
shr eax, 1
mov r13d, eax
lea r14, [rip+pre564]
xor ecx, ecx
L_nearestPalindromic__cp:
cmp ecx, r13d
jge L_nearestPalindromic__cpd
movzx eax, byte ptr [rbx+rcx]
mov [r14+rcx], al
inc ecx
jmp L_nearestPalindromic__cp
L_nearestPalindromic__cpd:
mov byte ptr [r14+rcx], 0
# A: 直接镜像前缀
mov rdi, r14
mov esi, r13d
mov edx, r12d
lea rcx, [rip+cand564]
call mir564
lea rdi, [rip+cand564]
call try564
# B: 前缀减一
mov rdi, r14
mov esi, r13d
lea rdx, [rip+tmp564]
call dec564
test eax, eax
jz L_nearestPalindromic__noB
lea rdi, [rip+tmp564]
mov esi, eax
mov edx, r12d
lea rcx, [rip+cand564]
call mir564
lea rdi, [rip+cand564]
call try564
L_nearestPalindromic__noB:
# C: 前缀加一
mov rdi, r14
mov esi, r13d
lea rdx, [rip+tmp564]
call inc564
test eax, eax
jz L_nearestPalindromic__noC
lea rdi, [rip+tmp564]
mov esi, eax
mov edx, r12d
lea rcx, [rip+cand564]
call mir564
lea rdi, [rip+cand564]
call try564
L_nearestPalindromic__noC:
# D: 1 + (len-1 个 0) + 1
lea rdi, [rip+cand564]
mov byte ptr [rdi], '1'
mov ecx, 1
L_nearestPalindromic__dz:
mov eax, r12d
cmp ecx, eax
jge L_nearestPalindromic__dzd
mov byte ptr [rdi+rcx], '0'
inc ecx
jmp L_nearestPalindromic__dz
L_nearestPalindromic__dzd:
mov eax, r12d
mov byte ptr [rdi+rax], '1'
mov byte ptr [rdi+rax+1], 0
call try564
# E: len-1 个 9
cmp r12d, 1
jle L_nearestPalindromic__noE
lea rdi, [rip+cand564]
xor ecx, ecx
L_nearestPalindromic__ez:
mov eax, r12d
dec eax
cmp ecx, eax
jge L_nearestPalindromic__ezd
mov byte ptr [rdi+rcx], '9'
inc ecx
jmp L_nearestPalindromic__ez
L_nearestPalindromic__ezd:
mov eax, r12d
dec eax
mov byte ptr [rdi+rax], 0
call try564
L_nearestPalindromic__noE:
mov rax, [rip+best564]
lea rdi, [rip+cand564]
call u64toa564
mov r15, rax
lea rdi, [r15+1]
call malloc@PLT
mov r14, rax
mov rdi, rax
lea rsi, [rip+cand564]
mov rcx, r15
inc rcx
rep movsb
mov rax, r14
add rsp, 8
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

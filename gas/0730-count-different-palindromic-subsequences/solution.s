.intel_syntax noprefix
# LeetCode 730. Count Different Palindromic Subsequences

.bss
.balign 8
nxt730: .zero 16016
.balign 8
prv730: .zero 16016
.balign 8
dp730: .zero 4008004
.text
.globl countPalindromicSubsequences
.extern strlen

# countPalindromicSubsequences(rdi = s) -> eax
countPalindromicSubsequences:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 24
mov r12, rdi
call strlen@PLT
mov r13d, eax
lea r9, [rip+nxt730]
lea r10, [rip+prv730]
lea r11, [rip+dp730]
mov ecx, r13d
shl ecx, 2
xor edx, edx
L_countPalindromicSubsequences__sent:
cmp edx, 4
jge L_countPalindromicSubsequences__nxtbuild
mov eax, ecx
add eax, edx
movsxd rax, eax
mov [r9+rax*4], r13d
inc edx
jmp L_countPalindromicSubsequences__sent
L_countPalindromicSubsequences__nxtbuild:
lea r14d, [r13d-1]
L_countPalindromicSubsequences__nb:
cmp r14d, 0
jl L_countPalindromicSubsequences__prvbuild
mov eax, r14d
shl eax, 2
movsxd rax, eax
mov ecx, r14d
inc ecx
shl ecx, 2
movsxd rcx, ecx
mov edx, [r9+rcx*4]
mov [r9+rax*4], edx
mov edx, [r9+rcx*4+4]
mov [r9+rax*4+4], edx
mov edx, [r9+rcx*4+8]
mov [r9+rax*4+8], edx
mov edx, [r9+rcx*4+12]
mov [r9+rax*4+12], edx
movsxd rcx, r14d
movzx edx, byte ptr [r12+rcx]
sub edx, 97
mov ecx, r14d
shl ecx, 2
add ecx, edx
movsxd rcx, ecx
mov [r9+rcx*4], r14d
dec r14d
jmp L_countPalindromicSubsequences__nb
L_countPalindromicSubsequences__prvbuild:
mov dword ptr [r10], -1
mov dword ptr [r10+4], -1
mov dword ptr [r10+8], -1
mov dword ptr [r10+12], -1
movzx edx, byte ptr [r12]
sub edx, 97
movsxd rdx, edx
mov dword ptr [r10+rdx*4], 0
mov r14d, 1
L_countPalindromicSubsequences__pb:
cmp r14d, r13d
jge L_countPalindromicSubsequences__dpinit
mov eax, r14d
shl eax, 2
movsxd rax, eax
mov ecx, r14d
dec ecx
shl ecx, 2
movsxd rcx, ecx
mov edx, [r10+rcx*4]
mov [r10+rax*4], edx
mov edx, [r10+rcx*4+4]
mov [r10+rax*4+4], edx
mov edx, [r10+rcx*4+8]
mov [r10+rax*4+8], edx
mov edx, [r10+rcx*4+12]
mov [r10+rax*4+12], edx
movsxd rcx, r14d
movzx edx, byte ptr [r12+rcx]
sub edx, 97
mov ecx, r14d
shl ecx, 2
add ecx, edx
movsxd rcx, ecx
mov [r10+rcx*4], r14d
inc r14d
jmp L_countPalindromicSubsequences__pb
L_countPalindromicSubsequences__dpinit:
lea r14d, [r13d-1]
L_countPalindromicSubsequences__di:
cmp r14d, 0
jl L_countPalindromicSubsequences__done
mov ebx, r14d
L_countPalindromicSubsequences__dj:
cmp ebx, r13d
jge L_countPalindromicSubsequences__dinext
mov dword ptr [rsp+8], 0
xor r15d, r15d
L_countPalindromicSubsequences__dc:
cmp r15d, 4
jge L_countPalindromicSubsequences__dcend
mov ecx, r14d
shl ecx, 2
add ecx, r15d
movsxd rcx, ecx
mov eax, [r9+rcx*4]
cmp eax, ebx
jg L_countPalindromicSubsequences__dcnext
mov ecx, ebx
shl ecx, 2
add ecx, r15d
movsxd rcx, ecx
mov edx, [r10+rcx*4]
cmp eax, edx
jne L_countPalindromicSubsequences__dlong
inc dword ptr [rsp+8]
jmp L_countPalindromicSubsequences__dcnext
L_countPalindromicSubsequences__dlong:
add dword ptr [rsp+8], 2
mov ecx, eax
inc ecx
mov esi, edx
dec esi
cmp ecx, esi
jg L_countPalindromicSubsequences__dcnext
imul ecx, ecx, 1000
add ecx, esi
movsxd rcx, ecx
mov eax, [r11+rcx*4]
add [rsp+8], eax
L_countPalindromicSubsequences__dcnext:
inc r15d
jmp L_countPalindromicSubsequences__dc
L_countPalindromicSubsequences__dcend:
mov eax, r14d
imul eax, eax, 1000
add eax, ebx
movsxd rcx, eax
mov eax, [rsp+8]
mov esi, 1000000007
xor edx, edx
div esi
mov [r11+rcx*4], edx
inc ebx
jmp L_countPalindromicSubsequences__dj
L_countPalindromicSubsequences__dinext:
dec r14d
jmp L_countPalindromicSubsequences__di
L_countPalindromicSubsequences__done:
mov eax, r13d
dec eax
movsxd rcx, eax
mov eax, [r11+rcx*4]
add rsp, 24
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits


.intel_syntax noprefix
# LeetCode 811. Subdomain Visit Count

.bss
.balign 8
name811: .zero 38400
.balign 8
cnt811: .zero 1600
.balign 8
n811: .zero 4
.section .rodata
fmt811:
  .ascii "%d %s"
  .byte 0
.text
.globl subdomainVisits
.extern malloc
.extern sprintf

# char **subdomainVisits(char **cpdomains, int cpdomainsSize, int *returnSize)
subdomainVisits:
push rbx
push rbp
push r12
push r13
push r14
push r15
sub rsp, 40
mov r12, rdi  # cpdomains
mov r13d, esi  # size
mov r14, rdx  # returnSize
mov dword ptr [rip+n811], 0
xor r15d, r15d
L_subdomainVisits__loop:
cmp r15d, r13d
jge L_subdomainVisits__done
mov rbx, [r12 + r15*8]
xor esi, esi
L_subdomainVisits__pc:
movzx eax, byte ptr [rbx]
cmp al, '0'
jb L_subdomainVisits__pcd
cmp al, '9'
ja L_subdomainVisits__pcd
imul esi, esi, 10
sub eax, '0'
add esi, eax
inc rbx
jmp L_subdomainVisits__pc
L_subdomainVisits__pcd:
inc rbx  # 跳过空格，rbx = 域名起点
mov ebp, esi  # 计数
L_subdomainVisits__sfx:
mov rdi, rbx
mov esi, ebp
call reg811
L_subdomainVisits__scan:
movzx eax, byte ptr [rbx]
test al, al
jz L_subdomainVisits__nexti
cmp al, '.'
je L_subdomainVisits__dot
inc rbx
jmp L_subdomainVisits__scan
L_subdomainVisits__dot:
inc rbx
jmp L_subdomainVisits__sfx
L_subdomainVisits__nexti:
inc r15d
jmp L_subdomainVisits__loop
L_subdomainVisits__done:
mov edi, [rip+n811]
shl rdi, 3
call malloc@PLT
mov [rsp+8], rax  # out
xor r15d, r15d
L_subdomainVisits__ol:
cmp r15d, [rip+n811]
jge L_subdomainVisits__odone
mov edi, 32
call malloc@PLT
mov rcx, [rsp+8]
mov [rcx + r15*8], rax
mov rdi, rax
lea rsi, [rip+fmt811]
lea rbp, [rip+cnt811]
mov edx, [rbp + r15*4]
imul rcx, r15, 96
lea r8, [rip+name811]
add rcx, r8
xor eax, eax
call sprintf@PLT
inc r15d
jmp L_subdomainVisits__ol
L_subdomainVisits__odone:
mov eax, [rip+n811]
mov [r14], eax
mov rax, [rsp+8]
add rsp, 40
pop r15
pop r14
pop r13
pop r12
pop rbp
pop rbx
ret

# reg811(name, count)：线性表里累加或登记
reg811:
push rbx
push rbp
push r12
push r13
sub rsp, 8
mov rbx, rdi
mov r12d, esi
xor r13d, r13d
L_reg811__sl:
cmp r13d, [rip+n811]
jge L_reg811__add
imul rax, r13, 96
lea rdx, [rip+name811]
add rdx, rax
xor ecx, ecx
L_reg811__cmp:
mov al, [rbx+rcx]
cmp al, [rdx+rcx]
jne L_reg811__nosame
test al, al
jz L_reg811__hit
inc ecx
jmp L_reg811__cmp
L_reg811__hit:
lea rdx, [rip+cnt811]
add dword ptr [rdx + r13*4], r12d
jmp L_reg811__done
L_reg811__nosame:
inc r13d
jmp L_reg811__sl
L_reg811__add:
mov eax, [rip+n811]
imul rax, rax, 96
lea rdx, [rip+name811]
add rdx, rax
xor ecx, ecx
L_reg811__cp:
mov al, [rbx+rcx]
mov [rdx+rcx], al
test al, al
jz L_reg811__cpd
inc ecx
jmp L_reg811__cp
L_reg811__cpd:
mov eax, [rip+n811]
lea rdx, [rip+cnt811]
mov [rdx+rax*4], r12d
inc dword ptr [rip+n811]
L_reg811__done:
add rsp, 8
pop r13
pop r12
pop rbp
pop rbx
ret

.section .note.GNU-stack,"",@progbits

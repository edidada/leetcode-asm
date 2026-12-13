# 551. Student Attendance Record I

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：一次扫描，`A` 计数超过 1 或 `L` 连续达到 3 立即判 false，其余字符把连续 `L` 清零。
- 复杂度：时间 O(n)，空间 O(1)。

## 测试

- "PPALLP" → true；"PPALLL" → false；"AA" → false；"LLL" → false；"ALLAPPL" → true。
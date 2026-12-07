# 223. Rectangle Area

[LeetCode](https://leetcode.com/problems/rectangle-area/)

## 思路

两矩形面积之和减去交叠面积；交叠宽为 min(ax2,bx2)-max(ax1,bx1)，高同理，非正表示不相交。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。

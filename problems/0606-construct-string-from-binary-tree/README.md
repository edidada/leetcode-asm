# 606. Construct String from Binary Tree

[LeetCode](https://leetcode.com/problems/construct-string-from-binary-tree/)

## 思路

前序遍历生成字符串：先写节点值，再在存在子树时写 `(` 左子树 `)`；若左子树为空而右子树存在，仍要写 `()` 占位，最后写右子树。数值用十进制逆序取位后反转追加到静态缓冲区。

## 复杂度

- 时间：O(n)
- 空间：O(n) 输出缓冲 + O(h) 递归栈

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。

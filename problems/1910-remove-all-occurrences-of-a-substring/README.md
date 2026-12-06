# 1910. Remove All Occurrences of a Substring

[LeetCode](https://leetcode.com/problems/remove-all-occurrences-of-a-substring/)

## 思路

把字符串复制到静态缓冲区，然后重复以下过程：

1. 从缓冲区开头查找 `part` 的最左侧出现位置；
2. 找到后，把该位置之后的内容（包括结尾的 `'\0'`）整体左移，覆盖掉 `part`；
3. 回到开头重新查找。

由于删除可能让前后字符拼接出新的 `part`，每次删除后都必须重新从头扫描。
找不到时返回缓冲区。

## 复杂度

- 时间：O(n² · |part|) 最坏情况
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。

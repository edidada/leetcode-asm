# 1733. Minimum Number of People to Teach

[LeetCode](https://leetcode.com/problems/minimum-number-of-people-to-teach/)

## 思路

1. 用位集记录每个人会说的语言；
2. 遍历所有朋友关系，若两人没有共同语言，就把两人都标记为“需要帮助的人”；
3. 对每一种语言，统计需要帮助的人中有多少人不会它；
4. 取所有语言中的最小值。

注意题目中的朋友关系下标从 1 开始，访问人员数组前要减 1。

## 复杂度

- 时间：O((L + F) · n / 64)，这里 `L` 为语言列表总长度，`n` 为语言数
- 空间：O(n · P / 64)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。

# 557. Reverse Words in a String III

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：整体反转后，单词顺序被打乱但单词内部也被反转；再按空格切分逐词反转一次，即得「单词顺序不变、单词内反转」。全程原地。
- 复杂度：时间 O(n)，空间 O(1)。

## 测试

- 官方样例 "Let's take LeetCode contest" → "s'teL ekat edoCteeL tsetnoc"；"God Ding" → "doG gniD"；"a" → "a"。
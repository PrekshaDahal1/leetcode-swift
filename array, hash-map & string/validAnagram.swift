// Valid Anagram (LeetCode 242) - leetcode.com/problems/valid-anagram
// Approach: count each letter of both strings in dictionaries, then compare the two dictionaries.
// Time: O(n), Space: O(1), since there are only 26 lowercase letters.

class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        var dictForS: [Character: Int] = [:]
        var dictForT: [Character: Int] = [:]
        for letter in s {
            dictForS[letter, default: 0] += 1
        }
        for letter in t {
            dictForT[letter, default: 0] += 1
        }
        return dictForS == dictForT
    }
}

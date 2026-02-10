import Testing
@testable import subscripts

@Suite("Creation")
struct CreationTests {
    @Test("Creation empty Str")
    func emptyStr() {
        let s = Str()
        #expect(s.content == "")
    }
    @Test("Creation Str with string")
    func string() {
        let s = Str("Hello, World!")
        #expect(s.content == "Hello, World!")
    }
}

@Suite("Length property test")
struct LengthPropertyTests {
    @Test func normalCase() {
        let s = Str("Hello!")
        #expect(s.length == 6)
    }
    @Test func emptyStr() {
        let s = Str()
        #expect(s.length == 0)
    }
    @Test func updationCase() {
        var s = Str("Hello")
        #expect(s.length == 5)
        s[0, s.length] = "Hi, World!"
        #expect(s.length == 10)
    }
}

@Suite("Retrieve character by non-negative index")
struct RetrieveCharacterByNonNegativeIndexTests {
    @Test func normalStr() {
        let s = Str("Hello, World!")
        #expect(s[0] == "H")
        #expect(s[5] == ",")
        #expect(s[6] == " ")
        #expect(s[7] == "W")
        #expect(s[12] == "!")
        #expect(s[13] == nil)
        #expect(s[14] == nil)
        #expect(s[100] == nil)
    }
    @Test func emptyStr() {
        let s = Str()
        #expect(s[0] == nil)
        #expect(s[5] == nil)
        #expect(s[10] == nil)
        #expect(s[100] == nil)
    }
}

@Suite("Retrieve character by negative index")
struct RetrieveCharacterByNegativeIndexTests {
    @Test func normalStr() {
        let s = Str("hello")
        #expect(s[-1] == "o")
        #expect(s[-2] == "l")
        #expect(s[-3] == "l")
        #expect(s[-4] == "e")
        #expect(s[-5] == "h")
        #expect(s[-6] == nil)
    }
    @Test func emptyStr() {
        let s = Str()
        #expect(s[-1] == nil)
        #expect(s[-10] == nil)
        #expect(s[-100] == nil)
    }
}

@Suite("Set character by positive index")
struct SetCharacterByPositiveIndexTests {
    @Test func normalStr() {
        var s = Str("Hello")
        #expect(s.content == "Hello")
        s[0] = "a"
        #expect(s.content == "aello")
        #expect(s[0] == "a")
        s[2] = "1"
        #expect(s.content == "ae1lo")
        #expect(s[2] == "1")
        s[4] = "!"
        #expect(s.content == "ae1l!")
        #expect(s[4] == "!")
        s[5] = "A"
        #expect(s.content == "ae1l!")
        #expect(s[5] == nil)
    }
    @Test func emptyStr() {
        var s = Str()
        #expect(s.content == "")
        s[0] = "a"
        #expect(s.content == "")
        #expect(s[0] == nil)
        s[2] = "1"
        #expect(s.content == "")
        #expect(s[2] == nil)
    }
}

@Suite("Set character by negative index")
struct SetCharacterByNegativeIndexTests {
    @Test func normalStr() {
        var s = Str("Hello")
        #expect(s.content == "Hello")
        s[-5] = "a"
        #expect(s.content == "aello")
        #expect(s[-5] == "a")
        s[-3] = "1"
        #expect(s.content == "ae1lo")
        #expect(s[-3] == "1")
        s[-1] = "!"
        #expect(s.content == "ae1l!")
        #expect(s[-1] == "!")
        s[-6] = "A"
        #expect(s.content == "ae1l!")
        #expect(s[-6] == nil)
    }
    @Test func emptyStr() {
        var s = Str()
        #expect(s.content == "")
        s[-1] = "a"
        #expect(s.content == "")
        #expect(s[-1] == nil)
        s[-2] = "1"
        #expect(s.content == "")
        #expect(s[-2] == nil)
    }
}

@Suite("Retrieve substring by positive indexes")
struct RetrieveSubstringByPositiveIndexes {
    @Test func normalStr() {
        let s = Str("Hello, world!")
        #expect(s[0,2] == "He")
        #expect(s[0,5] == "Hello")
        #expect(s[7,12] == "world")
        #expect(s[0,13] == s.content)
    }
    @Test func emptyStr() {
        let s = Str()
        #expect(s[0,2] == nil)
        #expect(s[0,5] == nil)
        #expect(s[7,12] == nil)
        #expect(s[0,13] == nil)
    }
}

@Suite("Retrieve substring by negative indexes")
struct RetrieveSubstringByNegativeIndexes {
    @Test func normalStr() {
        let s = Str("Hello, world!")
        #expect(s[-13,-11] == "He")
        #expect(s[-13,-8] == "Hello")
        #expect(s[-6,-1] == "world")
        #expect(s[-13,-1] == "Hello, world")
        #expect(s[-13,0] == s.content)
    }
    @Test func emptyStr() {
        let s = Str()
        #expect(s[-13,-11] == nil)
        #expect(s[-13,-8] == nil)
        #expect(s[-6,-1] == nil)
        #expect(s[-13,-1] == nil)
        #expect(s[-13,0] == nil)
    }
}

@Suite("Set substring by positive indexes")
struct SetSubstringByPositiveIndexes {
    @Test func normalCase() {
        var s = Str("Hello, world!")
        s[7, 12] = "Swift"
        #expect(s.content == "Hello, Swift!")
        s[0, 5] = "Hi"
        #expect(s.content == "Hi, Swift!")
        s[4, 10] = "everyone"
        #expect(s.content == "Hi, everyone")
        s[0, s.length] = "Hello!"
        #expect(s.content == "Hello!")
    }
    @Test func emptyStr() {
        var s = Str()
        s[7, 12] = "Swift"
        #expect(s.content == "")
        s[0, 5] = "Hi"
        #expect(s.content == "")
        s[4, 10] = "everyone"
        #expect(s.content == "")
        s[0, s.length] = "Hello!"
        #expect(s.content == "")
    }
}

@Suite("Set substring by negative indexes")
struct SetSubstringByNegativeIndexes {
    @Test func normalCase() {
        var s = Str("Hello, world!")
        s[-6, -1] = "Swift"
        #expect(s.content == "Hello, Swift!")
        s[-13, -8] = "Hi"
        #expect(s.content == "Hi, Swift!")
        s[-6, 0] = "everyone"
        #expect(s.content == "Hi, everyone")
        s[-s.length, 0] = "aaa"
        #expect(s.content == "aaa")
    }
    @Test func emptyStr() {
        var s = Str()
        s[-6, -1] = "Swift"
        #expect(s.content == "")
        s[-13, -8] = "Hi"
        #expect(s.content == "")
        s[-6, 0] = "everyone"
        #expect(s.content == "")
        s[-s.length, 0] = "aaa"
        #expect(s.content == "")
    }
}

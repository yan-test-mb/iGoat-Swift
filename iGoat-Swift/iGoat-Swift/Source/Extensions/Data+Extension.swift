// Copyright (c) 2026 Cass
import Foundation

extension Data{
    /// Encrypts or decrypts this data with AES-128 and PKCS7 padding.
    /// - Parameters:
    ///   - operation: `kCCEncrypt` or `kCCDecrypt`.
    ///   - keyData: The AES key.
    ///   - ivData: The initialization vector.
    /// - Returns: The processed data (the unmodified output buffer if the operation fails).
    func aes(operation: Int = kCCEncrypt, keyData: Data,
                     ivData: Data = "abcdefghijklmnop".data(using:String.Encoding.utf8)!
                     ) -> Data {
        let dataLength = self.count
        let cryptLength  = size_t(dataLength + kCCBlockSizeAES128)
        var cryptData = Data(count:cryptLength)
        
        let keyLength = size_t(kCCKeySizeAES128)
        let options = CCOptions(kCCOptionPKCS7Padding)
        
        var numBytesEncrypted :size_t = 0
        
        let cryptStatus = cryptData.withUnsafeMutableBytes {cryptBytes in
            self.withUnsafeBytes {dataBytes in
                ivData.withUnsafeBytes {ivBytes in
                    keyData.withUnsafeBytes {keyBytes in
                        CCCrypt(CCOperation(operation),
                                CCAlgorithm(kCCAlgorithmAES),
                                options,
                                keyBytes, keyLength,
                                ivBytes,
                                dataBytes, dataLength,
                                cryptBytes, cryptLength,
                                &numBytesEncrypted)
                    }
                }
            }
        }
        
        if UInt32(cryptStatus) == UInt32(kCCSuccess) {
            cryptData.removeSubrange(numBytesEncrypted..<cryptData.count)
            
        } else {
            print("Error: \(cryptStatus)")
        }
        return cryptData;
    }
}

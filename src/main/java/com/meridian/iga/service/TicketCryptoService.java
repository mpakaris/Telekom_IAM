package com.meridian.iga.service;

import org.springframework.stereotype.Service;
import javax.crypto.Cipher;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Base64;

@Service
public class TicketCryptoService {

    private static final int GCM_TAG_BITS = 128;
    private static final int IV_BYTES     = 12;

    public String decrypt(String encryptedPayload, String passphrase) {
        try {
            byte[] key     = sha256(passphrase);
            byte[] decoded = Base64.getDecoder().decode(encryptedPayload);
            byte[] iv      = Arrays.copyOfRange(decoded, 0, IV_BYTES);
            byte[] ct      = Arrays.copyOfRange(decoded, IV_BYTES, decoded.length);

            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(Cipher.DECRYPT_MODE,
                        new SecretKeySpec(key, "AES"),
                        new GCMParameterSpec(GCM_TAG_BITS, iv));

            return new String(cipher.doFinal(ct), StandardCharsets.UTF_8);
        } catch (Exception e) {
            return null;
        }
    }

    private byte[] sha256(String input) throws Exception {
        return MessageDigest.getInstance("SHA-256")
                            .digest(input.getBytes(StandardCharsets.UTF_8));
    }
}

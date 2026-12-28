package com.store.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/**
 * 加固定盐的 MD5 密码工具类。
 * 说明：固定盐可抵御常见彩虹表直接命中，但安全性仍低于 BCrypt/Argon2，
 * 已知风险与后续改进见 docs/安全自查表.md。
 */
public final class MD5Util {

    /** 应用级固定盐（生产环境建议改为每用户随机盐 + BCrypt） */
    private static final String SALT = "StoreAccountSystem@2026#salt";

    private MD5Util() {
    }

    public static String md5(String text) {
        if (text == null) {
            return null;
        }
        try {
            MessageDigest digest = MessageDigest.getInstance("MD5");
            byte[] bytes = digest.digest((SALT + text).getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder(32);
            for (byte b : bytes) {
                String hex = Integer.toHexString(b & 0xFF);
                if (hex.length() == 1) {
                    sb.append('0');
                }
                sb.append(hex);
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("MD5 算法不可用", e);
        }
    }

    public static boolean matches(String rawPassword, String encrypted) {
        return md5(rawPassword) != null && md5(rawPassword).equalsIgnoreCase(encrypted);
    }
}

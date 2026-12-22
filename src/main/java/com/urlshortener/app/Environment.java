package com.urlshortener.app;

import io.github.cdimascio.dotenv.Dotenv;

public final class Environment {
    private static final Dotenv dotenv = Dotenv
            .configure()
            .ignoreIfMissing()
            .load();

    private Environment() {}

    public static String getVariable(String key) {
        return dotenv.get(key);
    }
}


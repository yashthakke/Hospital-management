package com.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import com.cloudinary.Cloudinary; // import the SDK class
import com.cloudinary.utils.ObjectUtils;

@Configuration
public class CloudinaryConfig {  

    @Bean
    public Cloudinary cloudinary() {
        return new Cloudinary(ObjectUtils.asMap(
                "cloud_name", "dtkwyifey",
                "api_key", "659468737754963",
                "api_secret", "7k-y3Ifgwn7Xov_iZwRTMsbG8O4",
                "secure", true
        ));
    }

}

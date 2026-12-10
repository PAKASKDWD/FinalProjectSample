package com.spring.app.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebPathConfig implements WebMvcConfigurer {
	// URL 경로와 외부경로를 매핑시켜주는 설정 클래스 생성하기
	
	@Value("${file.productimages-dir}")
	private String productimagesDir;    // 제품 업로드시 제품 이미지 파일의 경로를 잡아주는 것이다. 
	
	
	@Override
	public void addResourceHandlers(ResourceHandlerRegistry registry) {
		
		registry.addResourceHandler("/productimages/**")
                .addResourceLocations("file:"+productimagesDir+"/");
		// Spring boot 에게 웹브라우저로 부터 "/productimages/** 로 요청이 오면 실제 파일시스템의 photoupload 폴더를 찾아라" 라고 설정해주는 것이다.
	    // !!! 중요한 것은 꼭 접두어인 file: 과 접미어인 / 를 반드시 넣어주어야 한다.!!!
	}
	
}

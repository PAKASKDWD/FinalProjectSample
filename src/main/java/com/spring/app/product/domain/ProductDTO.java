package com.spring.app.product.domain;

import lombok.Data;

@Data
public class ProductDTO {

	private Integer prodno;
	private String  prodname;
	private String  description;
	private String  orgfilename;  // 관리자가 올린 진짜 파일명(LG냉장고.png)  
	private String  filename;     // UUID (Universally Unique Identifier)를 사용하여 시스템에 저장될 파일명(2026020709291535243254235235234.png) 
	
}

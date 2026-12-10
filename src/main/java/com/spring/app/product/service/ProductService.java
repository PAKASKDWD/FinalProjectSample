package com.spring.app.product.service;

import java.util.List;

import com.spring.app.product.domain.ProductDTO;

public interface ProductService {

	// tbl_products 테이블에 데이터 입력하기
	int productRegister(ProductDTO productDto);

	// tbl_products 테이블에서 모든 데이터 가져오기 
	List<ProductDTO> productList();
		
}

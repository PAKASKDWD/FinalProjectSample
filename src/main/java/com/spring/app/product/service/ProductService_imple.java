package com.spring.app.product.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.spring.app.product.domain.ProductDTO;
import com.spring.app.product.model.ProductDAO;

import lombok.RequiredArgsConstructor;

@Service 
@RequiredArgsConstructor // @RequiredArgsConstructor 는 Lombok 라이브러리에서 제공하는 애너테이션으로, final 필드 또는 @NonNull이 붙은 필드에 대해 이 필드만 포함하는 생성자를 자동으로 생성해준다.
public class ProductService_imple implements ProductService {

	private final ProductDAO pdao;
	
	
	// tbl_products 테이블에 데이터 입력하기
	@Override
	public int productRegister(ProductDTO productDto) {
		int n = pdao.productRegister(productDto);
		return n;
	}

	
	// tbl_products 테이블에서 모든 데이터 가져오기
	@Override
	public List<ProductDTO> productList() {
		return pdao.productList();
	}

}

package com.spring.app.product.model;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.spring.app.product.domain.ProductDTO;

// === DAO 인터페이스에 @Mapper 를 단다.
// === SqlSessionTemplate 을 사용하지 않는 Mapper Interface 예제(myBatis 3.0 이상 부터 사용가능함) === //
@Mapper // @Mapper 어노테이션을 붙여서 DAO 역할의 Mapper 인터페이스 파일을 만든다. 
        // ProductDAO 인터페이스를 구현한 DAO 클래스를 생성하면 오류가 뜨므로 절대로 DAO 클래스를 생성하면 안된다.!!! 
        // @Mapper 어노테이션을 사용하면 빈으로 등록되며 Service단에서 @Autowired 하여 사용할 수 있게 된다.
public interface ProductDAO {

	/*
	  @Mapper 를 사용하기 위해서는
	    com.spring.app.config.Datasource_myspringboot_user_Configuration 클래스에서 
	       @MapperScan(basePackages={"com.spring.app.product.model"}, sqlSessionFactoryRef="sqlSessionFactory") 
	        을 해주어야 한다. 
	
   */
	// tbl_products 테이블에 데이터 입력하기
	int productRegister(ProductDTO productDto);

	// tbl_products 테이블에서 모든 데이터 가져오기
	List<ProductDTO> productList();
	
}






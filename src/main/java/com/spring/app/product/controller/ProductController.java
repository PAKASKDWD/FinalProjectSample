package com.spring.app.product.controller;

import java.io.File;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import com.spring.app.common.FileManager;
import com.spring.app.product.domain.ProductDTO;
import com.spring.app.product.service.ProductService;

import lombok.RequiredArgsConstructor;

@Controller
@RequiredArgsConstructor // @RequiredArgsConstructor 는 Lombok 라이브러리에서 제공하는 애너테이션으로, final 필드 또는 @NonNull이 붙은 필드에 대해 이 필드만 포함하는 생성자를 자동으로 생성해준다.
@RequestMapping(value = "/product/")
public class ProductController {
	
	private final ProductService pservice;
	
	// === 파일업로드 및 파일다운로드를 해주는 FileManager 클래스 의존객체 주입하기(DI : Dependency Injection) ===  
	private final FileManager fileManager;

	
	@Value("${file.productimages-dir}") // import 시 org.springframework.beans.factory.annotation.Value 로 해야 한다.
	private String productimagesDir;    // 파일 업로드시 필요한 경로를 잡아주는 것이다. 값은 application.yml 파일에 설정해둔 값을 사용한다는 뜻이다.
		

	@GetMapping("register")
	public String register() {
		
		return "product/register";
	    //  src/main/resources/templates/product/register.html 페이지를 만들어야 한다.
		
	}
	

	@PostMapping("register")
	@ResponseBody
	public Map<String, Integer> register(ProductDTO productDTO,
			                             @RequestParam(name="attachfile") MultipartFile multipartFile) {
		
		if(!multipartFile.isEmpty()) {
			// attachfile(제품이미지 파일)이 비어 있지 않으면(즉, 제품이미지 파일이 있는 경우라면)
			
			// 1. 파일이 업로드 되어질 경로를 먼저 확인해본다.
		//	System.out.println("~~~ 확인용 첨부파일이 upload 되어질 경로 ==> " + new File(productimagesDir).getAbsolutePath() ); // boarduploadDir 은 맨 위에 필드로 설정한 것임.
			// ~~~ 확인용 첨부파일이 upload 되어질 경로 ==> C:\KDT\workspace_springboot\FinalProjectSample\file_productimages  
			
			/*
			   2. 파일첨부를 위한 변수의 설정 및 값을 초기화 한 후 파일 올리기 
			*/
			try {
				byte[] bytes = multipartFile.getBytes();
				// 첨부파일의 내용물을 읽어오는 것 
				
				String originalFilename = multipartFile.getOriginalFilename();
				// multipartFile.getOriginalFilename() 이 첨부파일명의 파일명(예: 쉐보레.png) 이다.
				
			//	System.out.println("~~~ 확인용 originalFilename => " + originalFilename);
				// ~~~ 확인용 originalFilename => 쉐보레전면.jpg
				
				// 첨부되어진 파일을 업로드 하는 것이다.
				String newFileName = fileManager.doFileUpload(bytes, originalFilename, productimagesDir); 
			//	System.out.println("~~~ 확인용 newFileName => " + newFileName);
				// ~~~ 확인용 newFileName => 20261210155927_03301fc76a5a443899cbf024584bf1de.jpg  
				
				
				// === ProductDTO productDTO 에 originalFilename 값과 newFileName 값을 넣어주기 === 
				productDTO.setOrgfilename(originalFilename);
				productDTO.setFilename(newFileName);
				
			} catch (Exception e) {
				e.printStackTrace();
			}
			
		}
		
		Map<String, Integer> map = new HashMap<>();
		
		int n = pservice.productRegister(productDTO);
		
		map.put("result", n);
		
		return map;
	}
	
	
	
	@GetMapping("list")
	public String list(Model model) {
		
		List<ProductDTO> productDtoList = pservice.productList();
		
		model.addAttribute("productDtoList", productDtoList);
		
		return "product/list";
	    //  src/main/resources/templates/product/list.html 페이지를 만들어야 한다.
		
	}
	
	
	
}

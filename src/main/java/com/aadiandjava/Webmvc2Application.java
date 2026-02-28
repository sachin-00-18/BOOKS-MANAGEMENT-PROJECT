package com.aadiandjava;

import java.util.List;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

import com.aadiandjava.entity.Book;
import com.aadiandjava.repo.BookRepository;

@SpringBootApplication
public class Webmvc2Application {

	public static void main(String[] args) {
		SpringApplication.run(Webmvc2Application.class, args);
	}

//	@Autowired
//	BookRepository bookRepository;
//	
//	@Override
//	public void run(String... args) throws Exception {
//		
//		
//		Book b1=new Book();
//		b1.setName("JAVA");
//		b1.setPrice(5555.5);
//		b1.setQty(1);
//		
//		Book b2=new Book();
//		b2.setName("PYTHON");
//		b2.setPrice(6666.5);
//		b2.setQty(2);
//		
//		Book b3=new Book();
//		b3.setName("SPRING");
//		b3.setPrice(9999.5);
//		b3.setQty(3);
//		
//		bookRepository.saveAll(List.of(b1,b2,b3));
//	}

}

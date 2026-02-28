package com.aadiandjava.controller;

import com.aadiandjava.entity.Book;

import com.aadiandjava.repo.BookRepository;

import org.springframework.ui.Model;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@org.springframework.stereotype.Controller
public class Controller {

//    private final BookRepository bookRepository;
//
//    Controller(BookRepository bookRepository) {
//        this.bookRepository = bookRepository;
//    }
	
	@Autowired
    BookRepository bookRepository;
    
	@GetMapping("/searchbook")
	public String getForm()
	{
		return "form";
	}
	
	
	@GetMapping("/search")
	public String searchBook(@RequestParam("bookId") int bookId,org.springframework.ui.Model model)
	{
	 Optional<Book> op=	bookRepository.findById(bookId);
	
	 if(op.isPresent())
	 {
		 Book book=op.get();
		 model.addAttribute("book", book);
		 
	 }
	 else {
		 model.addAttribute("msg", "Book Not Found");
	 }
	 
	 System.err.println(bookId);
		return "form";
	}
	
	@PostMapping("/addbook")
	public String addbook(Book book,Model model)
	{
		
		bookRepository.save(book);
		
		model.addAttribute("msg", "Book added Success");
		
		List<Book> books = bookRepository.findAll();
		
		model.addAttribute("books", books);
		
		return "allbooks";
	}
	
	@GetMapping("/allbooks")
	public String getAllBooks(Model model)
	{
		List<Book> books = bookRepository.findAll();
		
		model.addAttribute("books", books);
		
		return "allbooks";
		
		
	}
	
	@GetMapping("/edit")
	public String editBook(@RequestParam int id, Model model)
	{
		Optional<Book> byId = bookRepository.findById(id);
		if(byId.isPresent())
		{
			Book book = byId.get();
			model.addAttribute("book", book);

		}
		return "edit-book";
	}
	
	@PostMapping("/editBook")
	public String editBookById(Book book,Model model)
	{
		bookRepository.save(book);
		List<Book> books = bookRepository.findAll();
		model.addAttribute("books", books);
		return"allbooks";
		
		
	}
	
	
//	@GetMapping("/searchbookbyid")
//	public String searchById(@RequestParam("id") int id,Model model)
//	{
//		bookRepository.findById(id);
//		
//		List<Book> books = bookRepository.findAll();
//		
//		model.addAttribute("books", books);
//		
//		return "allbooks";
//	}
	
//	@GetMapping("/searchbookbyid")
//	public String searchBookById(@RequestParam int id, Model model) {
//	    Optional<Book> book = bookRepository.findById(id);
//
//	    if (book.isPresent()) {
//	        model.addAttribute("book", book.get());
//	    } else {
//	        model.addAttribute("msg", "Book not found!");
//	    }
//
//	    return "allbooks";
//	}
	
	@GetMapping("/searchbookbyid")
	public String searchBookById(@RequestParam int id, Model model) {

	    Optional<Book> book = bookRepository.findById(id);

	    if (book.isPresent()) {
	        model.addAttribute("books", List.of(book.get()));
	    } else {
	        model.addAttribute("books", List.of());
	        model.addAttribute("msg", "Book not found!");
	    }

	    return "allbooks";
	}
	
	@GetMapping("/delete")
	public String deleteById(@RequestParam int id,Model model)
	{
		bookRepository.deleteById(id);
		
		List<Book> books = bookRepository.findAll();
		
		model.addAttribute("books", books);
		
		return "allbooks";
		
	}

}

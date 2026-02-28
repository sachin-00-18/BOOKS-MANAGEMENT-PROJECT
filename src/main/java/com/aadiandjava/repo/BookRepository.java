package com.aadiandjava.repo;

import org.springframework.data.jpa.repository.JpaRepository;

import com.aadiandjava.entity.Book;

public interface BookRepository extends JpaRepository<Book, Integer>{

}
